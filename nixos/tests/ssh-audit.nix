{ pkgs, ... }:
let
  sshKeys = import (pkgs.path + "/nixos/tests/ssh-keys.nix") pkgs;
  sshUsername = "any-user";
  serverName = "server";
  clientName = "client";
in
{
  name = "ssh";

  nodes = {
    "${serverName}" = {
      networking.firewall.enable = false; # Avoid "nf_conntrack: table full, dropping packet"
      services.openssh.enable = true;
      users.users."${sshUsername}" = {
        isNormalUser = true;
        openssh.authorizedKeys.keys = [
          sshKeys.snakeOilPublicKey
        ];
      };
    };
    "${clientName}".programs.ssh.enable = true;
  };

  testScript = ''
    from datetime import timedelta

    start_all()

    ${serverName}.wait_for_open_port(22)

    # Should pass SSH server audit
    ${serverName}.succeed("${pkgs.ssh-audit}/bin/ssh-audit 127.0.0.1")

    # Wait for client to be able to connect to the server
    ${clientName}.systemctl("start network-online.target")
    ${clientName}.wait_for_unit("network-online.target")

    # Set up trusted private key
    ${clientName}.succeed("install --mode=600 ${sshKeys.snakeOilPrivateKey} privkey.snakeoil")

    # Fail fast and disable interactivity
    ssh_options = "-o BatchMode=yes -o ConnectTimeout=1 -o StrictHostKeyChecking=no"

    # Should deny root user
    ${clientName}.fail(f"ssh {ssh_options} root@${serverName} true")

    # Should deny non-root user password login
    ${clientName}.fail(f"ssh {ssh_options} -o PasswordAuthentication=yes ${sshUsername}@${serverName} true")

    # Should allow non-root user certificate login
    ${clientName}.succeed(f"ssh {ssh_options} -i privkey.snakeoil ${sshUsername}@${serverName} true")

    # Should pass SSH client audit
    service_name = "ssh-audit.service"
    ${serverName}.succeed(f"systemd-run --unit={service_name} ${pkgs.ssh-audit}/bin/ssh-audit --client-audit")
    ${clientName}.sleep(timedelta(seconds=30)) # We can't use wait_for_open_port because ssh-audit exits as soon as anything talks to it
    ${clientName}.execute(
        f"ssh {ssh_options} -i privkey.snakeoil ${sshUsername}@${serverName} true",
        check_return=False,
        timeout=timedelta(seconds=10),
    )
    ${serverName}.succeed(f"exit $(systemctl show --property=ExecMainStatus --value {service_name})")
  '';

  meta = {
    inherit (pkgs.ssh-audit.meta) maintainers;
  };
}
