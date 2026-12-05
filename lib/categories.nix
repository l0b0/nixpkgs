# Categories for use in pkgs.<name>.meta.categories.
# Based on [Debian package tags](https://packages.debian.org/about/debtags):
#
# - The top-level attrset contains what is called "facets", which group
#   categories.
# - Each facet has a `name` (mandatory plain text string) and `description`
#   (mandatory CommonMark Markdown string). The rest of the attrset
#   entries are categories.
# - Each category only has a `name` (mandatory plain text string) and
#   `description` (optional CommonMark Markdown string).
#
# [License](https://www.debian.org/license):
# This material can be redistributed and/or modified under the terms of the
# MIT (Expat) License or, at your option, of the GNU General Public License;
# either version 2 of the License, or (at your option) any later version
# (the latest version is usually available at
# https://www.gnu.org/licenses/gpl.html).
let
  facets = {
    accessibility = {
      name = "Accessibility Support";
      description = ''
        Accessibility support provided by the package.
      '';
    };

    admin = {
      name = "System Administration";
      description = ''
        Which system administration activities the package may perform.
      '';
    };

    biology = {
      name = "Biology";
      description = ''
        How the package is related to the field of biology.
      '';
    };

    culture = {
      name = "Culture";
      description = ''
        The culture for which the package provides special support.
      '';
    };

    devel = {
      name = "Software Development";
      description = ''
        How the package is related to the field of software development.
      '';
    };

    field = {
      name = "Field";
      description = ''
        Which branch of knowledge is the package related to.
      '';
    };

    game = {
      name = "Games and Amusement";
      description = ''
        Kind of games provided by the package.
      '';
    };

    hardware = {
      name = "Hardware Enablement";
      description = ''
        How the package is related to hardware enablement.
      '';
    };

    implementedIn = {
      name = "Implemented in";
      description = ''
        What language the software is implemented in.
      '';
    };

    interface = {
      name = "User Interface";
      description = ''
        What kind of user interface the package provides.
      '';
    };

    iso15924 = {
      name = "Writing script";
      description = ''
        Codes for representating writing systems.
      '';
    };

    junior = {
      name = "Junior Applications";
      description = ''
        Applications recommended for younger users.
      '';
    };

    madeOf = {
      name = "Made Of";
      description = ''
        The languages or data formats used to make the package.
      '';
    };

    mail = {
      name = "Electronic Mail";
      description = ''
        How the package is related to eletronic mail transmission.
      '';
    };

    network = {
      name = "Networking";
      description = ''
        Role performed concerning computer networks.
      '';
    };

    office = {
      name = "Office and business";
      description = ''
        Applications related to office and business activities.
      '';
    };

    protocol = {
      name = "Network Protocol";
      description = ''
        Which network protocols the package can understand.
      '';
    };

    role = {
      name = "Role";
      description = ''
        Role performed by the package.
      '';
    };

    science = {
      name = "Science";
      description = ''
        How the package is related to the field of science.
      '';
    };

    scope = {
      name = "Scope";
      description = ''
        Characterization by scale of coverage.
      '';
    };

    security = {
      name = "Security";
      description = ''
        How the package is related to system security.
      '';
    };

    sound = {
      name = "Sound and Music";
      description = ''
        How the package is related to the field of sound and music.
      '';
    };

    suite = {
      name = "Application Suite";
      description = ''
        Groups together related packages.
      '';
    };

    uitoolkit = {
      name = "Interface Toolkit";
      description = ''
        Which interface toolkit the package provides.
      '';
    };

    use = {
      name = "Purpose";
      description = ''
        The general purpose of the software.
      '';
    };

    web = {
      name = "World Wide Web";
      description = ''
        What kind of tools for the World Wide Web the package provides.
      '';
    };

    worksWith = {
      name = "Works with";
      description = ''
        What kind of data (or even processes, or people) the package can work with.
      '';
    };

    worksWithFormat = {
      name = "Supports Format";
      description = ''
        Which data formats are supported by the package.
      '';
    };

    x11 = {
      name = "X Window System";
      description = ''
        How the package is related to the X Window System.
      '';
    };
  };
in
{
  accessibility = facets.accessibility // {
    input = {
      name = "Input Systems";
      facet = facets.accessibility;
      description = ''
        Applies to input methods for non-latin languages as well as special input systems.
      '';
    };
    ocr = {
      name = "Text Recognition (OCR)";
      facet = facets.accessibility;
      description = ''
        The translation of text images into machine-editable text by means of Optical Character Recognition (OCR).
      '';
    };
    screenMagnify = {
      name = "Screen Magnification";
      facet = facets.accessibility;
      description = ''
        Displays enlarged screen content.
      '';
    };
    screenReader = {
      name = "Screen Reading";
      facet = facets.accessibility;
      description = ''
        Converts text into speech.
      '';
    };
    speech = {
      name = "Speech Synthesis";
      facet = facets.accessibility;
      description = ''
        The artificial production of human speech.
      '';
    };
    speechRecognition = {
      name = "Speech Recognition";
      facet = facets.accessibility;
      description = ''
        Converts speech into text.
      '';
    };
  };

  admin = facets.admin // {
    accounting = {
      name = "Accounting";
      facet = facets.admin;
    };
    automation = {
      name = "Automation and Scheduling";
      facet = facets.admin;
      description = ''
        Automating the execution of software in the system.
      '';
    };
    backup = {
      name = "Backup and Restoration";
      facet = facets.admin;
    };
    benchmarking = {
      name = "Benchmarking";
      facet = facets.admin;
    };
    boot = {
      name = "System Boot";
      facet = facets.admin;
    };
    cluster = {
      name = "Clustering";
      facet = facets.admin;
    };
    configuring = {
      name = "Configuration Tool";
      facet = facets.admin;
    };
    fileDistribution = {
      name = "File Distribution";
      facet = facets.admin;
    };
    filesystem = {
      name = "Filesystem Tool";
      facet = facets.admin;
      description = ''
        Creation, maintenance, and use of filesystems.
      '';
    };
    forensics = {
      name = "Forensics and Recovery";
      facet = facets.admin;
      description = ''
        Recovering lost or damaged data.
      '';
    };
    hardware = {
      name = "Hardware Support";
      facet = facets.admin;
    };
    install = {
      name = "System Installation";
      facet = facets.admin;
    };
    issuetracker = {
      name = "Issue Tracker";
      facet = facets.admin;
    };
    kernel = {
      name = "Kernel or Modules";
      facet = facets.admin;
    };
    logging = {
      name = "Logging";
      facet = facets.admin;
    };
    login = {
      name = "Login";
      facet = facets.admin;
      description = ''
        Logging into the system.
      '';
    };
    monitoring = {
      name = "Monitoring";
      facet = facets.admin;
    };
    packageManagement = {
      name = "Package Management";
      facet = facets.admin;
    };
    powerManagement = {
      name = "Power Management";
      facet = facets.admin;
    };
    recovery = {
      name = "Data Recovery";
      facet = facets.admin;
    };
    userManagement = {
      name = "User Management";
      facet = facets.admin;
    };
    virtualization = {
      name = "Virtualization";
      facet = facets.admin;
      description = ''
        This is not hardware emulation, but rather those facilities that allow to create many isolated compartments inside the same system.
      '';
    };
  };

  biology = facets.biology // {
    emboss = {
      name = "EMBOSS";
      facet = facets.biology;
      description = ''
        Packages related to the European Molecular Biology Open Software Suite.
      '';
    };
    formatAln = {
      name = "Clustal/ALN";
      facet = facets.biology;
      description = ''
        Used in multiple alignment of biological sequences.
      '';
    };
    formatNexus = {
      name = "Nexus";
      facet = facets.biology;
      description = ''
        Popular format for phylogenetic trees.
      '';
    };
    nuceleicAcids = {
      name = "Nucleic Acids";
      facet = facets.biology;
      description = ''
        Software that works with sequences of nucleic acids: DNA, RNA but also non-natural nucleic acids such as PNA or LNA.
      '';
    };
    peptidic = {
      name = "Proteins";
      facet = facets.biology;
      description = ''
        Software that works with sequences of aminoacids: peptides and proteins.
      '';
    };
  };

  culture = facets.culture // {
    afrikaans = {
      name = "Afrikaans";
      facet = facets.culture;
    };
    arabic = {
      name = "Arabic";
      facet = facets.culture;
    };
    basque = {
      name = "Basque";
      facet = facets.culture;
    };
    bengali = {
      name = "Bengali";
      facet = facets.culture;
    };
    bokmaal = {
      name = "Norwegian Bokmaal";
      facet = facets.culture;
    };
    bosnian = {
      name = "Bosnian";
      facet = facets.culture;
    };
    brazilian = {
      name = "Brazilian";
      facet = facets.culture;
    };
    british = {
      name = "British";
      facet = facets.culture;
    };
    bulgarian = {
      name = "Bulgarian";
      facet = facets.culture;
    };
    catalan = {
      name = "Catalan";
      facet = facets.culture;
    };
    chinese = {
      name = "Chinese";
      facet = facets.culture;
    };
    croatian = {
      name = "Croatian";
      facet = facets.culture;
    };
    czech = {
      name = "Czech";
      facet = facets.culture;
    };
    danish = {
      name = "Danish";
      facet = facets.culture;
    };
    dutch = {
      name = "Dutch";
      facet = facets.culture;
    };
    esperanto = {
      name = "Esperanto";
      facet = facets.culture;
    };
    estonian = {
      name = "Estonian";
      facet = facets.culture;
    };
    faroese = {
      name = "Faroese";
      facet = facets.culture;
    };
    farsi = {
      name = "Farsi";
      facet = facets.culture;
    };
    finnish = {
      name = "Finnish";
      facet = facets.culture;
    };
    french = {
      name = "French";
      facet = facets.culture;
    };
    german = {
      name = "German";
      facet = facets.culture;
    };
    greek = {
      name = "Greek";
      facet = facets.culture;
    };
    hebrew = {
      name = "Hebrew";
      facet = facets.culture;
    };
    hindi = {
      name = "Hindi";
      facet = facets.culture;
    };
    hungarian = {
      name = "Hungarian";
      facet = facets.culture;
    };
    icelandic = {
      name = "Icelandic";
      facet = facets.culture;
    };
    irish = {
      name = "Irish (Gaeilge)";
      facet = facets.culture;
    };
    italian = {
      name = "Italian";
      facet = facets.culture;
    };
    japanese = {
      name = "Japanese";
      facet = facets.culture;
    };
    korean = {
      name = "Korean";
      facet = facets.culture;
    };
    latvian = {
      name = "Latvian";
      facet = facets.culture;
    };
    mongolian = {
      name = "Mongolian";
      facet = facets.culture;
    };
    norwegian = {
      name = "Norwegian";
      facet = facets.culture;
    };
    nynorsk = {
      name = "Norwegian Nynorsk";
      facet = facets.culture;
    };
    polish = {
      name = "Polish";
      facet = facets.culture;
    };
    portuguese = {
      name = "Portuguese";
      facet = facets.culture;
    };
    punjabi = {
      name = "Punjabi";
      facet = facets.culture;
    };
    romanian = {
      name = "Romanian";
      facet = facets.culture;
    };
    russian = {
      name = "Russian";
      facet = facets.culture;
    };
    serbian = {
      name = "Serbian";
      facet = facets.culture;
    };
    slovak = {
      name = "Slovak";
      facet = facets.culture;
    };
    spanish = {
      name = "Spanish";
      facet = facets.culture;
    };
    swedish = {
      name = "Swedish";
      facet = facets.culture;
    };
    taiwanese = {
      name = "Taiwanese";
      facet = facets.culture;
    };
    tajik = {
      name = "Tajik";
      facet = facets.culture;
    };
    tamil = {
      name = "Tamil";
      facet = facets.culture;
    };
    thai = {
      name = "Thai";
      facet = facets.culture;
    };
    turkish = {
      name = "Turkish";
      facet = facets.culture;
    };
    ukrainian = {
      name = "Ukrainian";
      facet = facets.culture;
    };
    uzbek = {
      name = "Uzbek";
      facet = facets.culture;
    };
    welsh = {
      name = "Welsh";
      facet = facets.culture;
    };
  };

  devel = facets.devel // {
    bugtracker = {
      name = "Bug Tracking";
      facet = facets.devel;
    };
    buildtools = {
      name = "Build Tool";
      facet = facets.devel;
    };
    codeGenerator = {
      name = "Code Generation";
      facet = facets.devel;
      description = ''
        Parser, lexer and other code generators.
      '';
    };
    compiler = {
      name = "Compiler";
      facet = facets.devel;
    };
    debian = {
      name = "Debian";
      facet = facets.devel;
      description = ''
        Tools, documentation, etc. of use primarily to Debian developers.
      '';
    };
    debugger = {
      name = "Debugging";
      facet = facets.devel;
    };
    docsystem = {
      name = "Literate Programming";
      facet = facets.devel;
      description = ''
        Tools and auto-documenters.
      '';
    };
    documentation = {
      name = "Documentation";
      facet = facets.devel;
    };
    ecmaCli = {
      name = "ECMA CLI";
      facet = facets.devel;
      description = ''
        Tools and libraries for development with implementations of the ECMA CLI (Common Language Infrastructure), like Mono or DotGNU Portable.NET.
      '';
    };
    editor = {
      name = "Source Editor";
      facet = facets.devel;
    };
    examples = {
      name = "Examples";
      facet = facets.devel;
    };
    i18n = {
      name = "Internationalization";
      facet = facets.devel;
    };
    ide = {
      name = "IDE";
      facet = facets.devel;
      description = ''
        Integrated Development Environment.
      '';
    };
    interpreter = {
      name = "Interpreter";
      facet = facets.devel;
    };
    langAda = {
      name = "Ada Development";
      facet = facets.devel;
    };
    langC = {
      name = "C Development";
      facet = facets.devel;
    };
    langCSharp = {
      name = "C# Development";
      facet = facets.devel;
    };
    langCPlusPlus = {
      name = "C++ Development";
      facet = facets.devel;
    };
    langEcmascript = {
      name = "Ecmascript/JavaScript Development";
      facet = facets.devel;
    };
    langFortran = {
      name = "Fortran Development";
      facet = facets.devel;
    };
    langHaskell = {
      name = "Haskell Development";
      facet = facets.devel;
    };
    langJava = {
      name = "Java Development";
      facet = facets.devel;
    };
    langLisp = {
      name = "Lisp Development";
      facet = facets.devel;
    };
    langLua = {
      name = "Lua Development";
      facet = facets.devel;
    };
    langMl = {
      name = "ML Development";
      facet = facets.devel;
    };
    langObjc = {
      name = "Objective-C Development";
      facet = facets.devel;
    };
    langOcaml = {
      name = "OCaml Development";
      facet = facets.devel;
    };
    langOctave = {
      name = "GNU Octave Development";
      facet = facets.devel;
    };
    langPascal = {
      name = "Pascal Development";
      facet = facets.devel;
    };
    langPerl = {
      name = "Perl Development";
      facet = facets.devel;
    };
    langPhp = {
      name = "PHP Development";
      facet = facets.devel;
    };
    langPike = {
      name = "Pike Development";
      facet = facets.devel;
    };
    langPosixShell = {
      name = "POSIX shell";
      facet = facets.devel;
    };
    langProlog = {
      name = "Prolog Development";
      facet = facets.devel;
    };
    langPython = {
      name = "Python Development";
      facet = facets.devel;
    };
    langR = {
      name = "GNU R Development";
      facet = facets.devel;
    };
    langRuby = {
      name = "Ruby Development";
      facet = facets.devel;
    };
    langScheme = {
      name = "Scheme Development";
      facet = facets.devel;
    };
    langSql = {
      name = "SQL";
      facet = facets.devel;
    };
    langTcl = {
      name = "Tcl Development";
      facet = facets.devel;
    };
    library = {
      name = "Libraries";
      facet = facets.devel;
    };
    machinecode = {
      name = "Machine Code";
      facet = facets.devel;
      description = ''
        Assemblers and other machine-code development tools.
      '';
    };
    modelling = {
      name = "Modelling";
      facet = facets.devel;
      description = ''
        Programs and libraries that support creation of software models with modelling languages like UML or OCL.
      '';
    };
    packaging = {
      name = "Packaging";
      facet = facets.devel;
      description = ''
        Tools for packaging software.
      '';
    };
    prettyprint = {
      name = "Prettyprint";
      facet = facets.devel;
      description = ''
        Code pretty-printing and indentation/reformatting.
      '';
    };
    profiler = {
      name = "Profiling";
      facet = facets.devel;
      description = ''
        Profiling and optimization tools.
      '';
    };
    rcs = {
      name = "Revision Control";
      facet = facets.devel;
      description = ''
        RCS (Revision Control System) and SCM (Software Configuration Manager).
      '';
    };
    rpc = {
      name = "RPC";
      facet = facets.devel;
      description = ''
        Remote Procedure Call, Network transparent programming.
      '';
    };
    runtime = {
      name = "Runtime Support";
      facet = facets.devel;
      description = ''
        Runtime environments of various languages and systems.
      '';
    };
    testingQa = {
      name = "Testing and QA";
      facet = facets.devel;
      description = ''
        Tools for software testing and quality assurance.
      '';
    };
    uiBuilder = {
      name = "User Interface";
      facet = facets.devel;
      description = ''
        Tools for designing user interfaces.
      '';
    };
    web = {
      name = "Web";
      facet = facets.devel;
      description = ''
        Web-centric frameworks, CGI libraries and other web-specific development tools.
      '';
    };
  };

  field = facets.field // {
    arts = {
      name = "Arts";
      facet = facets.field;
    };
    astronomy = {
      name = "Astronomy";
      facet = facets.field;
    };
    aviation = {
      name = "Aviation";
      facet = facets.field;
    };
    biologyBioinformatics = {
      name = "Bioinformatics";
      facet = facets.field;
      description = ''
        Sequence analysis software.
      '';
    };
    biologyMolecular = {
      name = "Molecular Biology";
      facet = facets.field;
      description = ''
        Software useful to molecular cloning and related wet biology.
      '';
    };
    biologyStructural = {
      name = "Structural Biology";
      facet = facets.field;
      description = ''
        Software useful to model tridimensional structures.
      '';
    };
    chemistry = {
      name = "Chemistry";
      facet = facets.field;
    };
    electronics = {
      name = "Electronics";
      facet = facets.field;
      description = ''
        Circuit editors and other electronics-related software.
      '';
    };
    finance = {
      name = "Financial";
      facet = facets.field;
      description = ''
        Accounting and financial software.
      '';
    };
    genealogy = {
      name = "Genealogy";
      facet = facets.field;
    };
    geography = {
      name = "Geography";
      facet = facets.field;
    };
    geology = {
      name = "Geology";
      facet = facets.field;
    };
    linguistics = {
      name = "Linguistics";
      facet = facets.field;
    };
    mathematics = {
      name = "Mathematics";
      facet = facets.field;
    };
    medicine = {
      name = "Medicine";
      facet = facets.field;
    };
    medicineImaging = {
      name = "Medical Imaging";
      facet = facets.field;
    };
    meteorology = {
      name = "Meteorology";
      facet = facets.field;
    };
    physics = {
      name = "Physics";
      facet = facets.field;
    };
    religion = {
      name = "Religion";
      facet = facets.field;
    };
    statistics = {
      name = "Statistics";
      facet = facets.field;
    };
  };

  game = facets.game // {
    adventure = {
      name = "Adventure";
      facet = facets.game;
    };
    arcade = {
      name = "Action and Arcade";
      facet = facets.game;
    };
    board = {
      name = "Board";
      facet = facets.game;
    };
    boardChess = {
      name = "Chess";
      facet = facets.game;
    };
    card = {
      name = "Card";
      facet = facets.game;
    };
    demos = {
      name = "Demo";
      facet = facets.game;
    };
    fps = {
      name = "First Person Shooter";
      facet = facets.game;
    };
    mud = {
      name = "Multiplayer RPG";
      facet = facets.game;
      description = ''
        MUDs, MOOs, and other multiplayer RPGs.
      '';
    };
    platform = {
      name = "Platform";
      facet = facets.game;
    };
    puzzle = {
      name = "Puzzle";
      facet = facets.game;
    };
    rpg = {
      name = "Role-playing";
      facet = facets.game;
    };
    rpgRogue = {
      name = "Rogue-like RPG";
      facet = facets.game;
      description = ''
        Games like Nethack, Angband etc.
      '';
    };
    simulation = {
      name = "Simulation";
      facet = facets.game;
    };
    sport = {
      name = "Sport Games";
      facet = facets.game;
    };
    sportRacing = {
      name = "Racing";
      facet = facets.game;
    };
    strategy = {
      name = "Strategy";
      facet = facets.game;
    };
    tetris = {
      name = "Tetris-like";
      facet = facets.game;
    };
    toys = {
      name = "Toy or Gimmick";
      facet = facets.game;
    };
    typing = {
      name = "Typing Tutor";
      facet = facets.game;
    };
  };

  hardware = facets.hardware // {
    camera = {
      name = "Digital Camera";
      facet = facets.hardware;
    };
    detection = {
      name = "Hardware Detection";
      facet = facets.hardware;
    };
    embedded = {
      name = "Embedded";
      facet = facets.hardware;
    };
    emulation = {
      name = "Emulation";
      facet = facets.hardware;
    };
    gps = {
      name = "GPS";
      facet = facets.hardware;
      description = ''
        Global Positioning System.
      '';
    };
    hamradio = {
      name = "Ham Radio";
      facet = facets.hardware;
    };
    input = {
      name = "Input Devices";
      facet = facets.hardware;
    };
    inputJoystick = {
      name = "Joystick";
      facet = facets.hardware;
    };
    inputKeyboard = {
      name = "Keyboard";
      facet = facets.hardware;
    };
    inputMouse = {
      name = "Mouse";
      facet = facets.hardware;
    };
    joystick = {
      name = "Joystick (legacy)";
      facet = facets.hardware;
    };
    laptop = {
      name = "Laptop";
      facet = facets.hardware;
    };
    modem = {
      name = "Modem";
      facet = facets.hardware;
    };
    modemDsl = {
      name = "xDSL Modem";
      facet = facets.hardware;
    };
    opengl = {
      name = "Requires video hardware acceleration";
      facet = facets.hardware;
    };
    powerAcpi = {
      name = "ACPI Power Management";
      facet = facets.hardware;
    };
    powerApm = {
      name = "APM Power Management";
      facet = facets.hardware;
    };
    powerUps = {
      name = "UPS";
      facet = facets.hardware;
      description = ''
        Uninterruptible Power Supply.
      '';
    };
    printer = {
      name = "Printer";
      facet = facets.hardware;
    };
    scanner = {
      name = "Image-scanning Hardware";
      facet = facets.hardware;
    };
    storage = {
      name = "Storage";
      facet = facets.hardware;
    };
    storageCd = {
      name = "CD";
      facet = facets.hardware;
      description = ''
        Compact Disc.
      '';
    };
    storageDvd = {
      name = "DVD";
      facet = facets.hardware;
      description = ''
        Digital Versatile Disc.
      '';
    };
    storageFloppy = {
      name = "Floppy Disk";
      facet = facets.hardware;
    };
    usb = {
      name = "USB";
      facet = facets.hardware;
      description = ''
        Universal Serial Bus.
      '';
    };
    video = {
      name = "Graphics and Video";
      facet = facets.hardware;
    };
  };

  implementedIn = facets.implementedIn // {
    ada = {
      name = "Ada";
      facet = facets.implementedIn;
    };
    c = {
      name = "C";
      facet = facets.implementedIn;
    };
    cSharp = {
      name = "C#";
      facet = facets.implementedIn;
    };
    cPlusPlus = {
      name = "C++";
      facet = facets.implementedIn;
    };
    ecmascript = {
      name = "Ecmascript/Javascript";
      facet = facets.implementedIn;
    };
    fortran = {
      name = "Fortran";
      facet = facets.implementedIn;
    };
    haskell = {
      name = "Haskell";
      facet = facets.implementedIn;
    };
    java = {
      name = "Java";
      facet = facets.implementedIn;
    };
    lisp = {
      name = "Lisp";
      facet = facets.implementedIn;
    };
    lua = {
      name = "Lua";
      facet = facets.implementedIn;
    };
    ml = {
      name = "ML";
      facet = facets.implementedIn;
    };
    objc = {
      name = "Objective C";
      facet = facets.implementedIn;
    };
    ocaml = {
      name = "OCaml";
      facet = facets.implementedIn;
    };
    perl = {
      name = "Perl";
      facet = facets.implementedIn;
    };
    php = {
      name = "PHP";
      facet = facets.implementedIn;
    };
    pike = {
      name = "Pike";
      facet = facets.implementedIn;
    };
    python = {
      name = "Python";
      facet = facets.implementedIn;
    };
    r = {
      name = "GNU R";
      facet = facets.implementedIn;
    };
    ruby = {
      name = "Ruby";
      facet = facets.implementedIn;
    };
    scheme = {
      name = "Scheme";
      facet = facets.implementedIn;
    };
    shell = {
      name = "sh, bash, ksh, tcsh and other shells";
      facet = facets.implementedIn;
    };
    tcl = {
      name = "Tcl, Tool Command Language";
      facet = facets.implementedIn;
    };
  };

  interface = facets.interface // {
    _3d = {
      name = "Three-Dimensional";
      facet = facets.interface;
    };
    commandline = {
      name = "Command Line";
      facet = facets.interface;
    };
    daemon = {
      name = "Daemon";
      facet = facets.interface;
      description = ''
        Runs in background, only a control interface is provided, usually on commandline.
      '';
    };
    framebuffer = {
      name = "Framebuffer";
      facet = facets.interface;
    };
    shell = {
      name = "Command Shell";
      facet = facets.interface;
    };
    svga = {
      name = "Console SVGA";
      facet = facets.interface;
    };
    textMode = {
      name = "Text-based Interactive";
      facet = facets.interface;
    };
    web = {
      name = "World Wide Web";
      facet = facets.interface;
    };
    x11 = {
      name = "X Window System";
      facet = facets.interface;
    };
  };

  iso15924 = facets.iso15924 // {
    armn = {
      name = "Armenian";
      facet = facets.iso15924;
    };
    bopo = {
      name = "Bopomofo";
      facet = facets.iso15924;
    };
    brai = {
      name = "Braille";
      facet = facets.iso15924;
    };
    cans = {
      name = "Unified Canadian Aboriginal Syllabics";
      facet = facets.iso15924;
    };
    cyrl = {
      name = "Cyrillic";
      facet = facets.iso15924;
    };
    deva = {
      name = "Devanagari (Nagari)";
      facet = facets.iso15924;
    };
    ethi = {
      name = "Ethiopic (Geʻez)";
      facet = facets.iso15924;
    };
    geor = {
      name = "Georgian (Mkhedruli)";
      facet = facets.iso15924;
    };
    gujr = {
      name = "Gujarati";
      facet = facets.iso15924;
    };
    guru = {
      name = "Gurmukhi";
      facet = facets.iso15924;
    };
    hang = {
      name = "Hangul (Hangŭl, Hangeul)";
      facet = facets.iso15924;
    };
    hani = {
      name = "Han (Hanzi, Kanji, Hanja)";
      facet = facets.iso15924;
    };
    hans = {
      name = "Han (Simplified variant)";
      facet = facets.iso15924;
    };
    hant = {
      name = "Han (Traditional variant)";
      facet = facets.iso15924;
    };
    hira = {
      name = "Hiragana";
      facet = facets.iso15924;
      description = ''
        Alias for Han + Hiragana + Katakana.
      '';
    };
    kana = {
      name = "Katakana";
      facet = facets.iso15924;
    };
    khmr = {
      name = "Khmer";
      facet = facets.iso15924;
    };
    knda = {
      name = "Kannada";
      facet = facets.iso15924;
      description = ''
        Alias for Hangul + Han.
      '';
    };
    laoo = {
      name = "Lao";
      facet = facets.iso15924;
    };
    latn = {
      name = "Latin";
      facet = facets.iso15924;
    };
    mlym = {
      name = "Malayalam";
      facet = facets.iso15924;
    };
    mymr = {
      name = "Myanmar (Burmese)";
      facet = facets.iso15924;
    };
    orya = {
      name = "Oriya";
      facet = facets.iso15924;
    };
    sinh = {
      name = "Sinhala";
      facet = facets.iso15924;
    };
    syrc = {
      name = "Syriac";
      facet = facets.iso15924;
    };
    tavt = {
      name = "Tai Viet";
      facet = facets.iso15924;
    };
    telu = {
      name = "Telugu";
      facet = facets.iso15924;
    };
    tibt = {
      name = "Tibetan";
      facet = facets.iso15924;
    };
    yiii = {
      name = "Yi";
      facet = facets.iso15924;
    };
    zsym = {
      name = "Symbols";
      facet = facets.iso15924;
    };
  };

  junior = facets.junior // {
    arcade = {
      name = "Arcade Games";
      facet = facets.junior;
    };
    gamesGl = {
      name = "3D Games";
      facet = facets.junior;
    };
    meta = {
      name = "Metapackages";
      facet = facets.junior;
    };
  };

  madeOf = facets.madeOf // {
    audio = {
      name = "Audio";
      facet = facets.madeOf;
    };
    dictionary = {
      name = "Dictionary";
      facet = facets.madeOf;
    };
    font = {
      name = "Font";
      facet = facets.madeOf;
    };
    html = {
      name = "HTML, Hypertext Markup Language";
      facet = facets.madeOf;
    };
    icons = {
      name = "Icons";
      facet = facets.madeOf;
    };
    info = {
      name = "Documentation in Info Format";
      facet = facets.madeOf;
    };
    man = {
      name = "Manuals in Nroff Format";
      facet = facets.madeOf;
    };
    pdf = {
      name = "PDF Documents";
      facet = facets.madeOf;
    };
    postscript = {
      name = "PostScript";
      facet = facets.madeOf;
    };
    sgml = {
      name = "SGML, Standard Generalized Markup Language";
      facet = facets.madeOf;
    };
    svg = {
      name = "SVG, Scalable Vector Graphics";
      facet = facets.madeOf;
    };
    tex = {
      name = "TeX, LaTeX and DVI";
      facet = facets.madeOf;
    };
    vrml = {
      name = "VRML, Virtual Reality Markup Language";
      facet = facets.madeOf;
    };
    xml = {
      name = "XML";
      facet = facets.madeOf;
    };
  };

  mail = facets.mail // {
    deliveryAgent = {
      name = "Mail Delivery Agent";
      facet = facets.mail;
      description = ''
        Software that delivers mail to users' mailboxes.
      '';
    };
    filters = {
      name = "Filters";
      facet = facets.mail;
    };
    imap = {
      name = "IMAP Protocol";
      facet = facets.mail;
    };
    list = {
      name = "Mailing Lists";
      facet = facets.mail;
    };
    notification = {
      name = "Notification";
      facet = facets.mail;
      description = ''
        Software that notifies users about status of mailbox.
      '';
    };
    pop = {
      name = "POP3 Protocol";
      facet = facets.mail;
    };
    smtp = {
      name = "SMTP Protocol";
      facet = facets.mail;
    };
    transportAgent = {
      name = "Mail Transport Agent";
      facet = facets.mail;
      description = ''
        Software that routes and transmits mail across the system and the network.
      '';
    };
    userAgent = {
      name = "Mail User Agent";
      facet = facets.mail;
      description = ''
        Software that allows users to access e-mail.
      '';
    };
  };

  network = facets.network // {
    client = {
      name = "Client";
      facet = facets.network;
    };
    hiavailability = {
      name = "High Availability";
      facet = facets.network;
    };
    loadBalancing = {
      name = "Load Balancing";
      facet = facets.network;
    };
    service = {
      name = "Service";
      facet = facets.network;
    };
    vpn = {
      name = "VPN or Tunneling";
      facet = facets.network;
    };
  };

  office = facets.office // {
    finance = {
      name = "Finance";
      facet = facets.office;
    };
    groupware = {
      name = "Groupware";
      facet = facets.office;
    };
    presentation = {
      name = "Presentation";
      facet = facets.office;
    };
    projectManagement = {
      name = "Project Management";
      facet = facets.office;
    };
    spreadsheet = {
      name = "Spreadsheet";
      facet = facets.office;
    };
  };

  protocol = facets.protocol // {
    atm = {
      name = "ATM";
      facet = facets.protocol;
      description = ''
        Asynchronous Transfer Mode, a high speed protocol for communication between computers in a network.
        While ATM is used to implement *DSL networks, it has never gained widespread use as a technology for building local area networks (LANs), for which it was originally intended.
        [Wikipedia](https://en.wikipedia.org/wiki/Asynchronous_Transfer_Mode)
      '';
    };
    bittorrent = {
      name = "BitTorrent";
      facet = facets.protocol;
      description = ''
        BitTorrent is a protocol for peer-to-peer based file distribution over network.
        Although the actual data transport happens between BitTorrent clients, one central node, the so-called trackers, is needed to keep a list of all clients that download or provide the same file.
        [Official site](https://www.bittorrent.com/)
        [Wikipedia](https://en.wikipedia.org/wiki/BitTorrent)
      '';
    };
    corba = {
      name = "CORBA";
      facet = facets.protocol;
      description = ''
        Common Object Request Broker Architecture, a standard for interoperability between programs written in different languages and running on different hardware platforms. CORBA includes a client-server network protocol for distributed computing.
        With this network protocol, CORBA clients on different computers and written in different languages can exchange objects over a CORBA server such as orbit2 or omniORB.
        [Official site](https://www.omg.org/corba/)
      '';
    };
    dbMysql = {
      name = "MySQL";
      facet = facets.protocol;
      description = ''
        Protocol for accessing MySQL database server.
      '';
    };
    dbPsql = {
      name = "PostgreSQL";
      facet = facets.protocol;
      description = ''
        Protocol for accessing PostgreSQL database server.
      '';
    };
    dcc = {
      name = "DCC";
      facet = facets.protocol;
      description = ''
        Direct Client-to-Client (DCC) is an IRC-related sub-protocol enabling peers to interconnect using an IRC server for handshaking in order to exchange files or perform non-relayed chats.
        [Wikipedia](https://en.wikipedia.org/wiki/Direct_Client-to-Client)
      '';
    };
    dhcp = {
      name = "DHCP";
      facet = facets.protocol;
      description = ''
        Dynamic Host Configuration Protocol, a client-server network protocol for automatic assignment of dynamic IP addresses to computers in a TCP/IP network, rather than giving each computer a static IP address.
        [Wikipedia](https://en.wikipedia.org/wiki/Dynamic_Host_Configuration_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc2131.txt)
      '';
    };
    dns = {
      name = "DNS";
      facet = facets.protocol;
      description = ''
        Domain Name System, a protocol to request information associated with domain names (like \"www.debian.org\"), most prominently the IP address. The protocol is used in communication with a DNS server (like BIND).
        For the Internet, there are 13 root DNS servers around the world that keep the addresses of all registered domain names and provide this information to the DNS servers of Internet service providers.
        [Wikipedia](https://en.wikipedia.org/wiki/Domain_Name_System)
      '';
    };
    ethernet = {
      name = "Ethernet";
      facet = facets.protocol;
      description = ''
        Ethernet is the most popular networking technology for creating local area networks (LANs).
        The computers in an Ethernet network communicate over twisted-pair or fibre cables and are identified by their MAC address. Several different types of Ethernet exist, distinguishable by the maximum connection speed. The most widespread types today are 100MBit/s (100BASE-*) or 1GBit/s (1000BASE-*).
        [Wikipedia](https://en.wikipedia.org/wiki/Ethernet)
      '';
    };
    finger = {
      name = "Finger";
      facet = facets.protocol;
      description = ''
        The Name/Finger protocol is a simple network protocol to provide extensive, public information about users of a computer, such as email address, telephone numbers, full names etc.
        Due to privacy concerns, the Finger protocol is not widely used any more, while it widespread distribution in the early 1990s.
        [Wikipedia](https://en.wikipedia.org/wiki/Finger_protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc1288.txt)
      '';
    };
    ftp = {
      name = "FTP";
      facet = facets.protocol;
      description = ''
        File Transfer Protocol, a protocol for exchanging and manipulation files over networks and extensively used on the Internet.
        The communication between FTP servers and clients uses two channels, the control and the data channel. While FTP was originally used with authentication only, most FTP servers on the Internet provide anonymous, passwordless access. Since FTP does not support encryption, sensitive data transfer is carried out over SFTP today.
        [Wikipedia](https://en.wikipedia.org/wiki/File_Transfer_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc0959.txt)
      '';
    };
    gaduGadu = {
      name = "Gadu-Gadu";
      facet = facets.protocol;
      description = ''
        The Gadu-Gadu protocol is a proprietary protocol that is used by a Polish instant messaging network of the same name.
        [Wikipedia](https://en.wikipedia.org/wiki/Gadu-Gadu)
      '';
    };
    http = {
      name = "HTTP";
      facet = facets.protocol;
      description = ''
        HyperText Transfer Protocol, one of the most important protocols for the World Wide Web.
        It controls the data transfer between HTTP servers such as Apache and HTTP clients, which are web browsers in most cases. HTTP resources are requested via URLs (Universal Resource Locators). While HTTP normally only supports file transfer from server to client, the protocol supports sending information to HTTP servers, most prominently used in HTML forms.
        [Wikipedia](https://en.wikipedia.org/wiki/Http)
        [RFC](https://www.rfc-editor.org/rfc/rfc2616.txt)
      '';
    };
    ident = {
      name = "Ident";
      facet = facets.protocol;
      description = ''
        The Ident Internet protocol helps to identify or authenticate the user of a network connection.
        [Wikipedia](https://en.wikipedia.org/wiki/Ident)
      '';
    };
    imap = {
      name = "IMAP";
      facet = facets.protocol;
      description = ''
        Internet Message Access Protocol, a protocol used for accessing email on a server from a email client such as KMail or Evolution.
        When using IMAP, emails stay on the server and can be categorized, edited, deleted etc. there, instead of having the user download all messages onto the local computer, as POP3 does.
        [Wikipedia](https://en.wikipedia.org/wiki/Internet_Message_Access_Protocol)
      '';
    };
    ip = {
      name = "IP";
      facet = facets.protocol;
      description = ''
        Internet Protocol (v4), a core protocol of the Internet protocol suite and the very basis of the Internet.
        Every computer that is connected to the Internet has an IP address (a 4-byte number, typically represented in dotted notation like 192.25.206.10). Internet IP addresses are given out by the Internet Corporation for Assigned Names and Numbers (ICANN). Normally, computers on the Internet are not accessed by their IP address, but by their domain name.
        [Wikipedia](https://en.wikipedia.org/wiki/IPv4)
        [RFC](https://www.rfc-editor.org/rfc/rfc791.txt)
      '';
    };
    ipv6 = {
      name = "IPv6";
      facet = facets.protocol;
      description = ''
        Internet Protocol (v6), the next-generation Internet protocol, which overcomes the restrictions of IP (v4), like shortage of IP addresses, and is supposed to form the new basis of the Internet in the future, replacing IP (v4).
        Many programs already support IPv6 along with IP (v4), although it is still seldomly used.
        [Wikipedia](https://en.wikipedia.org/wiki/IPv6)
        [Official site](https://www.worldipv6launch.org/)
      '';
    };
    irc = {
      name = "IRC";
      facet = facets.protocol;
      description = ''
        Internet Relay Chat, a protocol for text chatting over network, extensively used on the Internet. It supports chat rooms, so-called channels, as well as private, one-to-one communication.
        IRC servers are organized in networks, so that a client can connect to a geographically near IRC server, that itself is connected to other IRC servers spread over the whole world.
        The official Debian channel is #debian on the freenode network.
        [Wikipedia](https://en.wikipedia.org/wiki/Internet_Relay_Chat)
      '';
    };
    jabber = {
      name = "Jabber";
      facet = facets.protocol;
      description = ''
        The Jabber protocol is an instant messaging protocol on the basis of the XMPP protocol. Additionally to private one-to-one communication, it also supports chat rooms, and it is used in the Jabber IM network as well as for the IM capabilities for the new GoogleTalk network.
        In contrast to other IM networks like MSN, ICQ or AIM, the Jabber servers are free software and can be used to create a private chat platform or have an own server to connect to the Jabber network.
        [Official site](https://jabber.org/)
        [Wikipedia](https://en.wikipedia.org/wiki/Jabber)
      '';
    };
    kerberos = {
      name = "Kerberos";
      facet = facets.protocol;
      description = ''
        Kerberos is an authentication protocol for computer networks for secure authentication over an otherwise insecure network, using symmetric cryptography and a third party service provider, that is trusted both by client and server.
        The authentication mechanism provided by Kerberos is mutual, so that not only a server can be sure of a client's identity, but also a client can be sure a connection to a server is not intercepted.
        [Wikipedia](https://en.wikipedia.org/wiki/Kerberos_%28protocol%29)
        [RFC](https://www.rfc-editor.org/rfc/rfc4120.txt)
      '';
    };
    ldap = {
      name = "LDAP";
      facet = facets.protocol;
      description = ''
        Lightweight Directory Access Protocol.
      '';
    };
    lpr = {
      name = "LPR";
      facet = facets.protocol;
      description = ''
        The Line Printer Daemon protocol, a protocol used for accessing or providing network print services in a Unix network, but also used for local setups.
        CUPS, the Common Unix Printing System, was developed to replace the old LPD/LPR system, while maintaining backwards compatibility.
        [Wikipedia](https://en.wikipedia.org/wiki/Line_Printer_Daemon_protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc1179.txt)
      '';
    };
    nfs = {
      name = "NFS";
      facet = facets.protocol;
      description = ''
        Network File System, a protocol originally developed by Sun Microsystems in 1984 and defined in RFCs 1094, 1813, and 3530 (obsoletes 3010) as a distributed file system, allows a user on a client computer to access files over a network as easily as if attached to its local disks.
        [Wikipedia](https://en.wikipedia.org/wiki/Network_File_System)
      '';
    };
    nntp = {
      name = "NNTP";
      facet = facets.protocol;
      description = ''
        Network News Transfer Protocol, a protocol for reading and writing Usenet articles (a Usenet article is comparable with an email), but also used among NNTP servers to transfer articles.
        [Wikipedia](https://en.wikipedia.org/wiki/Network_News_Transfer_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc977.txt)
      '';
    };
    pop3 = {
      name = "POP3";
      facet = facets.protocol;
      description = ''
        Post Office Protocol, a protocol to download emails from a mail server, designed for users that have only intermittent connection to the Internet.
        In contrast to IMAP server, messages that are downloaded via POP3 are not supposed to stay on the server afterwards, since POP3 does not support multiple mailboxes for one account on the server.
        [Wikipedia](https://en.wikipedia.org/wiki/Post_Office_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc1939.txt)
      '';
    };
    radius = {
      name = "RADIUS";
      facet = facets.protocol;
      description = ''
        Remote Authentication Dial In User Service, a protocol for authentication, authorization and accounting of network access, mostly used by Internet service providers to handle dial-up Internet connections.
        [Wikipedia](https://en.wikipedia.org/wiki/RADIUS)
        [RFC](https://www.rfc-editor.org/rfc/rfc2865.txt)
      '';
    };
    sftp = {
      name = "SFTP";
      facet = facets.protocol;
      description = ''
        SSH File Transfer Protocol, a protocol for secure, encrypting file exchange and manipulation over insecure networks, using the SSH protocol.
        SFTP provides a complete set of file system operations, different from its predecessor SCP, which only allows file transfer. It is not, other than the name might suggest, a version of the FTP protocol executed through an SSH channel.
        [Wikipedia](https://en.wikipedia.org/wiki/SSH_file_transfer_protocol)
      '';
    };
    smb = {
      name = "SMB";
      facet = facets.protocol;
      description = ''
        Server Message Block, a protocol for providing file access and printer sharing over network, mainly used by Microsoft Windows(tm). CIFS (Common Internet File System) is a synonym for SMB.
        Although SMB is a proprietary protocol, the Samba project reverse-engineered the protocol and developed both client and server programs for better interoperability in mixed Unix/Windows networks.
        [Wikipedia](https://en.wikipedia.org/wiki/Server_Message_Block)
        [Official site](https://www.samba.org/)
      '';
    };
    smtp = {
      name = "SMTP";
      facet = facets.protocol;
      description = ''
        Simple Mail Transfer Protocol, a protocol for transmitting emails over the Internet.
        Every SMTP server utilizes SMTP to hand on emails to the next mail server until an email arrives at its destination, from where it is usually retrieved via POP3 or IMAP.
        [Wikipedia](https://en.wikipedia.org/wiki/Simple_Mail_Transfer_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc2821.txt)
      '';
    };
    snmp = {
      name = "SNMP";
      facet = facets.protocol;
      description = ''
        Simple Network Management Protocol, a member of the Internet protocol suite and used for monitoring or configuring network devices.
        SNMP servers normally run on network equipment like routers.
        [Wikipedia](https://en.wikipedia.org/wiki/Simple_Network_Management_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc3411.txt)
      '';
    };
    soap = {
      name = "SOAP";
      facet = facets.protocol;
      description = ''
        Simple Object Access Protocol, a protocol for exchanging messages between different computers in a network. The messages are encoded in XML and usually sent over HTTP.
        SOAP is used to provide APIs to web services, such as the Google API to utilize Google's searching engine from client applications.
        [Wikipedia](https://en.wikipedia.org/wiki/SOAP)
        [Official site](https://www.w3.org/TR/soap/)
      '';
    };
    ssh = {
      name = "SSH";
      facet = facets.protocol;
      description = ''
        Secure Shell, a protocol for secure, encrypted network connections. SSH can be used to execute programs on a remote host with an SSH server over otherwise insecure protocols through an SSH channel. The main use is, as the name suggest, to provide encrypted login and shell access on remote servers.
        SSH authentication can be done with password or, which is the preferred mechanism, via asymmetric public/private key cryptography.
        [Wikipedia](https://en.wikipedia.org/wiki/Secure_Shell)
      '';
    };
    ssl = {
      name = "SSL/TLS";
      facet = facets.protocol;
      description = ''
        Secure Socket Layer/Transport Layer Security, a protocol that provides secure encrypted communication on the Internet. It is used to authenticate the identity of a service provider (such as a Internet banking server) and to secure the communications channel.
        Otherwise insecure protocols such as FTP, HTTP, IMAP or SMTP can be transmitted over SSL/TLS to secure the transmitted data. In this case, an \"S\" is added to the protocol name, like HTTPS, FTPS etc.
        [Wikipedia](https://en.wikipedia.org/wiki/Secure_Sockets_Layer)
      '';
    };
    tcp = {
      name = "TCP";
      facet = facets.protocol;
      description = ''
        Transport Control Protocol, a core protocol of the Internet protocol suite and used for data transport.
        TCP is used as the transport protocol for many services on the Internet, such as FTP, HTTP, SMTP, POP3, IMAP, NNTP etc.
        [Wikipedia](https://en.wikipedia.org/wiki/Transmission_Control_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc793.txt)
      '';
    };
    telnet = {
      name = "Telnet";
      facet = facets.protocol;
      description = ''
        TELecommunication NETwork, a mostly superseded protocol for remote logins.
        [Wikipedia](https://en.wikipedia.org/wiki/TELNET)
      '';
    };
    tftp = {
      name = "TFTP";
      facet = facets.protocol;
      description = ''
        Trivial File Transfer Protocol, a simple file transfer protocol. TFTP allows a client to get or put a file onto a remote host. One of its primary uses is the network booting of diskless nodes on a Local Area Network. It is designed to be easy to implement so it fits on ROM.
        [Wikipedia](https://en.wikipedia.org/wiki/Trivial_File_Transfer_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc1350.txt)
      '';
    };
    udp = {
      name = "UDP";
      facet = facets.protocol;
      description = ''
        User Datagram Protocol, a core protocol of the Internet protocol suite and used for data transport.
        UDP is not as reliable as TCP, but faster and thus better fit for time-sensitive purposes, like the DNS protocol and VoIP.
        [Wikipedia](https://en.wikipedia.org/wiki/User_Datagram_Protocol)
        [RFC](https://www.rfc-editor.org/rfc/rfc768.txt)
      '';
    };
    voip = {
      name = "VoIP";
      facet = facets.protocol;
      description = ''
        Voice over IP, a general term for protocols that route voice conversations over the Internet.
        Popular VoIP protocols are SIP, H.323 and IAX.
        [Wikipedia](https://en.wikipedia.org/wiki/Voice_over_IP)
      '';
    };
    webdav = {
      name = "WebDAV";
      facet = facets.protocol;
      description = ''
        Web-based Distributed Authoring and Versioning, a extension of the HTTP protocol to support creating and changing documents on an HTTP server. Thus, the client can access the documents on an HTTP server as it would those on the local file system.
        [Wikipedia](https://en.wikipedia.org/wiki/WebDAV)
        [RFC](https://www.rfc-editor.org/rfc/rfc2518.txt)
      '';
    };
    xmlrpc = {
      name = "XML-RPC";
      facet = facets.protocol;
      description = ''
        XML Remote Procedure Call, a simple protocol for remote procedure calls that uses XML for encoding and the HTTP protocol for transport.
        SOAP, which is a considerably more sophisticated protocol, was developed from XML-RPC.
        [Wikipedia](https://en.wikipedia.org/wiki/XML-RPC)
        [Offical site](https://xmlrpc.com/)
      '';
    };
    zeroconf = {
      name = "Zeroconf";
      facet = facets.protocol;
      description = ''
        Zero Configuration Networking (Zeroconfig), is a set of techniques that automatically creates a usable IP network without configuration or special servers.
        This tag is used for packages that implement one or more of:
        * IPv4LL for choosing addresses.
        * mDNS for name resolution.
        * DNS-SD for service discovery.
        [Official site](https://www.zeroconf.org/)
        [Wikipedia](https://en.wikipedia.org/wiki/Zeroconf)
      '';
    };
  };

  role = facets.role // {
    appData = {
      name = "Application Data";
      facet = facets.role;
    };
    data = {
      name = "Standalone Data";
      facet = facets.role;
    };
    debugSymbols = {
      name = "Debugging symbols";
      facet = facets.role;
      description = ''
        Debugging symbols.
      '';
    };
    develLib = {
      name = "Development Library";
      facet = facets.role;
      description = ''
        Library and header files used in software development or building.
      '';
    };
    dummy = {
      name = "Dummy Package";
      facet = facets.role;
      description = ''
        Packages used for upgrades and transitions.
      '';
    };
    kernel = {
      name = "Kernel and Modules";
      facet = facets.role;
      description = ''
        Packages that contain only operating system kernels and kernel modules.
      '';
    };
    metapackage = {
      name = "Metapackage";
      facet = facets.role;
      description = ''
        Packages that install suites of other packages.
      '';
    };
    plugin = {
      name = "Plugin";
      facet = facets.role;
      description = ''
        Add-on, pluggable program fragments enhancing functionality of some program or system.
      '';
    };
    program = {
      name = "Program";
      facet = facets.role;
      description = ''
        Executable computer program.
      '';
    };
    sharedLib = {
      name = "Shared Library";
      facet = facets.role;
      description = ''
        Shared libraries used by one or more programs.
      '';
    };
    source = {
      name = "Source Code";
      facet = facets.role;
      description = ''
        Human-readable code of a program, library or a part thereof.
      '';
    };
  };

  science = facets.science // {
    bibliography = {
      name = "Bibliography";
      facet = facets.science;
    };
    calculation = {
      name = "Calculation";
      facet = facets.science;
    };
    dataAcquisition = {
      name = "Data acquisition";
      facet = facets.science;
    };
    plotting = {
      name = "Plotting";
      facet = facets.science;
    };
    publishing = {
      name = "Publishing";
      facet = facets.science;
    };
    visualisation = {
      name = "Visualization";
      facet = facets.science;
    };
  };

  scope = facets.scope // {
    application = {
      name = "Application";
      facet = facets.scope;
      description = ''
        Broad-scoped program for general use. It probably has functionality for 80-90% of use cases. The pieces that remain are usually to be found as utilities.
      '';
    };
    suite = {
      name = "Suite";
      facet = facets.scope;
      description = ''
        Comprehensive suite of applications and utilities on the scale of desktop environment or base operating system.
      '';
    };
    utility = {
      name = "Utility";
      facet = facets.scope;
      description = ''
        A narrow-scoped program for particular use case or few use cases. It only does something 10-20% of users in the field will need. Often has functionality missing from related applications.
      '';
    };
  };

  security = facets.security // {
    antivirus = {
      name = "Anti-Virus";
      facet = facets.security;
    };
    authentication = {
      name = "Authentication";
      facet = facets.security;
    };
    cryptography = {
      name = "Cryptography";
      facet = facets.security;
      description = ''
        Cryptographic and privacy-oriented tools.
      '';
    };
    firewall = {
      name = "Firewall";
      facet = facets.security;
    };
    forensics = {
      name = "Forensics";
      facet = facets.security;
      description = ''
        Post-mortem analysis of intrusions.
      '';
    };
    ids = {
      name = "Intrusion Detection";
      facet = facets.security;
    };
    integrity = {
      name = "File Integrity";
      facet = facets.security;
      description = ''
        Tools to monitor system for changes in filesystem and report changes or tools providing other means to check system integrity.
      '';
    };
    logAnalyzer = {
      name = "Log Analyzer";
      facet = facets.security;
    };
    privacy = {
      name = "Privacy";
      facet = facets.security;
    };
  };

  sound = facets.sound // {
    compression = {
      name = "Compression";
      facet = facets.sound;
    };
    midi = {
      name = "MIDI Software";
      facet = facets.sound;
    };
    mixer = {
      name = "Mixing";
      facet = facets.sound;
    };
    player = {
      name = "Playback";
      facet = facets.sound;
    };
    recorder = {
      name = "Recording";
      facet = facets.sound;
    };
    sequencer = {
      name = "MIDI Sequencing";
      facet = facets.sound;
    };
  };

  suite = facets.suite // {
    apache = {
      name = "Apache";
      facet = facets.suite;
    };
    bsd = {
      name = "BSD";
      facet = facets.suite;
      description = ''
        Berkeley Software Distribution, sometimes called Berkeley Unix or BSD Unix, and its family of descendants: FreeBSD, NetBSD or OpenBSD.
        [Wikipedia](https://en.wikipedia.org/wiki/Berkeley_Software_Distribution)
      '';
    };
    debian = {
      name = "Debian";
      facet = facets.suite;
      description = ''
        Packages specific to Debian - look into `devel.Debian` for Debian Development.
      '';
    };
    eclipse = {
      name = "Eclipse";
      facet = facets.suite;
      description = ''
        Eclipse tool platform and plugins.
      '';
    };
    emacs = {
      name = "Emacs";
      facet = facets.suite;
    };
    gforge = {
      name = "GForge";
      facet = facets.suite;
      description = ''
        A collaborative development platform.
      '';
    };
    gimp = {
      name = "The GIMP";
      facet = facets.suite;
    };
    gkrellm = {
      name = "GKrellM Monitors";
      facet = facets.suite;
    };
    gnome = {
      name = "GNOME";
      facet = facets.suite;
    };
    gnu = {
      name = "GNU";
      facet = facets.suite;
      description = ''
        Gnu's Not Unix. The package is part of the official GNU project.
      '';
    };
    gnustep = {
      name = "GNUstep";
      facet = facets.suite;
      description = ''
        GNUstep Desktop and WindowMaker.
      '';
    };
    gpe = {
      name = "GPE";
      facet = facets.suite;
      description = ''
        GPE Palmtop Environment.
      '';
    };
    kde = {
      name = "KDE";
      facet = facets.suite;
    };
    mozilla = {
      name = "Mozilla";
      facet = facets.suite;
      description = ''
        Mozilla Browser and extensions.
      '';
    };
    netscape = {
      name = "Netscape Navigator";
      facet = facets.suite;
      description = ''
        The pre-6.0 versions of netscape browser.
      '';
    };
    openoffice = {
      name = "OpenOffice.org";
      facet = facets.suite;
    };
    opie = {
      name = "Open Palmtop (OPIE)";
      facet = facets.suite;
    };
    roxen = {
      name = "Roxen";
      facet = facets.suite;
    };
    samba = {
      name = "Samba";
      facet = facets.suite;
    };
    webmin = {
      name = "Webmin";
      facet = facets.suite;
    };
    xfce = {
      name = "XFce";
      facet = facets.suite;
      description = ''
        Lightweight desktop environment for X11.
      '';
    };
    xmms = {
      name = "XMMS";
      facet = facets.suite;
    };
    xmms2 = {
      name = "XMMS 2";
      facet = facets.suite;
    };
    zope = {
      name = "Zope";
      facet = facets.suite;
      description = ''
        The Zope (web) publishing platform.
      '';
    };
  };

  uitoolkit = facets.uitoolkit // {
    athena = {
      name = "Athena Widgets";
      facet = facets.uitoolkit;
    };
    fltk = {
      name = "FLTK";
      facet = facets.uitoolkit;
    };
    glut = {
      name = "GLUT";
      facet = facets.uitoolkit;
    };
    gtk = {
      name = "GTK";
      facet = facets.uitoolkit;
    };
    motif = {
      name = "Lesstif/Motif";
      facet = facets.uitoolkit;
    };
    ncurses = {
      name = "Ncurses TUI";
      facet = facets.uitoolkit;
    };
    qt = {
      name = "Qt";
      facet = facets.uitoolkit;
    };
    sdl = {
      name = "SDL";
      facet = facets.uitoolkit;
    };
    tk = {
      name = "Tk";
      facet = facets.uitoolkit;
    };
    wxwidgets = {
      name = "wxWidgets";
      facet = facets.uitoolkit;
    };
    xlib = {
      name = "X library";
      facet = facets.uitoolkit;
    };
  };

  use = facets.use // {
    analysing = {
      name = "Analysing";
      facet = facets.use;
      description = ''
        Software for turning data into knowledge.
      '';
    };
    browsing = {
      name = "Browsing";
      facet = facets.use;
    };
    calculating = {
      name = "Calculating";
      facet = facets.use;
    };
    chatting = {
      name = "Chatting";
      facet = facets.use;
    };
    checking = {
      name = "Checking";
      facet = facets.use;
      description = ''
        All sorts of checking, checking a filesystem for validity, checking a document for incorrectly spelled words, checking a network for routing problems. Verifying.
      '';
    };
    comparing = {
      name = "Comparing";
      facet = facets.use;
      description = ''
        To find what relates or differs in two or more objects.
      '';
    };
    compressing = {
      name = "Compressing";
      facet = facets.use;
    };
    configuring = {
      name = "Configuration";
      facet = facets.use;
    };
    converting = {
      name = "Data Conversion";
      facet = facets.use;
    };
    dialing = {
      name = "Dialup Access";
      facet = facets.use;
    };
    downloading = {
      name = "Downloading";
      facet = facets.use;
    };
    driver = {
      name = "Hardware Driver";
      facet = facets.use;
    };
    editing = {
      name = "Editing";
      facet = facets.use;
    };
    entertaining = {
      name = "Entertaining";
      facet = facets.use;
    };
    filtering = {
      name = "Filtering";
      facet = facets.use;
    };
    gameplaying = {
      name = "Game Playing";
      facet = facets.use;
    };
    learning = {
      name = "Learning";
      facet = facets.use;
    };
    measuring = {
      name = "Measuring";
      facet = facets.use;
    };
    organizing = {
      name = "Data Organisation";
      facet = facets.use;
    };
    playing = {
      name = "Playing Media";
      facet = facets.use;
    };
    printing = {
      name = "Printing";
      facet = facets.use;
    };
    proxying = {
      name = "Proxying";
      facet = facets.use;
    };
    routing = {
      name = "Routing";
      facet = facets.use;
    };
    scanning = {
      name = "Scanning";
      facet = facets.use;
    };
    searching = {
      name = "Searching";
      facet = facets.use;
    };
    simulating = {
      name = "Simulating";
      facet = facets.use;
    };
    storing = {
      name = "Storing";
      facet = facets.use;
    };
    synchronizing = {
      name = "Synchronisation";
      facet = facets.use;
    };
    textFormatting = {
      name = "Text Formatting";
      facet = facets.use;
    };
    timekeeping = {
      name = "Time and Clock";
      facet = facets.use;
    };
    transmission = {
      name = "Transmission";
      facet = facets.use;
    };
    typesetting = {
      name = "Typesetting";
      facet = facets.use;
    };
    viewing = {
      name = "Data Visualization";
      facet = facets.use;
    };
  };

  web = facets.web // {
    appserver = {
      name = "Application Server";
      facet = facets.web;
    };
    blog = {
      name = "Blog Software";
      facet = facets.web;
    };
    browser = {
      name = "Browser";
      facet = facets.web;
    };
    cgi = {
      name = "CGI";
      facet = facets.web;
    };
    cms = {
      name = "Content Management (CMS)";
      facet = facets.web;
    };
    commerce = {
      name = "E-commerce";
      facet = facets.web;
    };
    forum = {
      name = "Forum";
      facet = facets.web;
    };
    portal = {
      name = "Portal";
      facet = facets.web;
    };
    scripting = {
      name = "Scripting";
      facet = facets.web;
    };
    searchEngine = {
      name = "Search Engine";
      facet = facets.web;
    };
    server = {
      name = "Server";
      facet = facets.web;
    };
    wiki = {
      name = "Wiki Software";
      facet = facets.web;
      description = ''
        Wiki software, servers, utilities and plug-ins.
      '';
    };
  };

  worksWith = facets.worksWith // {
    _3dmodel = {
      name = "3D Model";
      facet = facets.worksWith;
    };
    archive = {
      name = "Archive";
      facet = facets.worksWith;
    };
    biologicalSequence = {
      name = "Biological Sequence";
      facet = facets.worksWith;
    };
    bugs = {
      name = "Bugs or Issues";
      facet = facets.worksWith;
    };
    db = {
      name = "Databases";
      facet = facets.worksWith;
    };
    dictionary = {
      name = "Dictionaries";
      facet = facets.worksWith;
    };
    dtp = {
      name = "Desktop Publishing (DTP)";
      facet = facets.worksWith;
    };
    fax = {
      name = "Faxes";
      facet = facets.worksWith;
    };
    file = {
      name = "Files";
      facet = facets.worksWith;
    };
    font = {
      name = "Fonts";
      facet = facets.worksWith;
    };
    graphs = {
      name = "Trees and Graphs";
      facet = facets.worksWith;
    };
    im = {
      name = "Instant Messages";
      facet = facets.worksWith;
      description = ''
        The package can connect to some IM network (or networks).
      '';
    };
    image = {
      name = "Image";
      facet = facets.worksWith;
    };
    imageRaster = {
      name = "Raster Image";
      facet = facets.worksWith;
      description = ''
        Images made of dots, such as photos and scans.
      '';
    };
    imageVector = {
      name = "Vector Image";
      facet = facets.worksWith;
      description = ''
        Images made of lines, such as graphs or most clipart.
      '';
    };
    logfile = {
      name = "System Logs";
      facet = facets.worksWith;
    };
    mail = {
      name = "Email";
      facet = facets.worksWith;
    };
    musicNotation = {
      name = "Music Notation";
      facet = facets.worksWith;
    };
    networkTraffic = {
      name = "Network Traffic";
      facet = facets.worksWith;
      description = ''
        Routers, shapers, sniffers, firewalls and other tools that work with a stream of network packets.
      '';
    };
    people = {
      name = "People";
      facet = facets.worksWith;
    };
    pim = {
      name = "Personal Information";
      facet = facets.worksWith;
    };
    softwarePackage = {
      name = "Packaged Software";
      facet = facets.worksWith;
    };
    softwareRunning = {
      name = "Running Programs";
      facet = facets.worksWith;
    };
    softwareSource = {
      name = "Source Code";
      facet = facets.worksWith;
    };
    text = {
      name = "Text";
      facet = facets.worksWith;
    };
    unicode = {
      name = "Unicode";
      facet = facets.worksWith;
      description = ''
        Please do not tag programs with simple unicode support, doing so would make this tag useless. Ultimately all applications should have unicode support.
      '';
    };
    vcs = {
      name = "Version control system";
      facet = facets.worksWith;
    };
    video = {
      name = "Video and Animation";
      facet = facets.worksWith;
    };
  };

  worksWithFormat = facets.worksWithFormat // {
    bib = {
      name = "BibTeX";
      facet = facets.worksWithFormat;
      description = ''
        BibTeX list of references.
      '';
    };
    djvu = {
      name = "DjVu";
      facet = facets.worksWithFormat;
      description = ''
        File format to store scanned documents.
        [Wikipedia](https://en.wikipedia.org/wiki/Djvu)
      '';
    };
    docbook = {
      name = "DocBook";
      facet = facets.worksWithFormat;
    };
    dvi = {
      name = "TeX DVI";
      facet = facets.worksWithFormat;
      description = ''
        DeVice Independent page description file, usually generated by TeX or LaTeX.
      '';
    };
    gif = {
      name = "GIF, Graphics Interchange Format";
      facet = facets.worksWithFormat;
    };
    iso9660 = {
      name = "ISO 9660 CD Filesystem";
      facet = facets.worksWithFormat;
    };
    jpg = {
      name = "JPEG, Joint Photographic Experts Group";
      facet = facets.worksWithFormat;
    };
    json = {
      name = "JSON";
      facet = facets.worksWithFormat;
      description = ''
        JavaScript Object Notation.
      '';
    };
    ldif = {
      name = "LDIF";
      facet = facets.worksWithFormat;
      description = ''
        Lightweight Directory Interchange Format.
      '';
    };
    man = {
      name = "Manpages";
      facet = facets.worksWithFormat;
    };
    mp3 = {
      name = "MP3 Audio";
      facet = facets.worksWithFormat;
    };
    mpc = {
      name = "Musepack Audio";
      facet = facets.worksWithFormat;
    };
    odf = {
      name = "ODF, Open Document Format";
      facet = facets.worksWithFormat;
    };
    oggtheora = {
      name = "Ogg Theora Video";
      facet = facets.worksWithFormat;
    };
    oggvorbis = {
      name = "Ogg Vorbis Audio";
      facet = facets.worksWithFormat;
    };
    plaintext = {
      name = "Plain Text";
      facet = facets.worksWithFormat;
    };
    png = {
      name = "PNG, Portable Network Graphics";
      facet = facets.worksWithFormat;
    };
    swf = {
      name = "SWF, ShockWave Flash";
      facet = facets.worksWithFormat;
    };
    tar = {
      name = "Tar Archives";
      facet = facets.worksWithFormat;
    };
    tex = {
      name = "TeX and LaTeX";
      facet = facets.worksWithFormat;
    };
    tiff = {
      name = "TIFF, Tagged Image File Format";
      facet = facets.worksWithFormat;
    };
    vrml = {
      name = "VRML 3D Model";
      facet = facets.worksWithFormat;
      description = ''
        Virtual Reality Markup Language.
      '';
    };
    wav = {
      name = "MS RIFF Audio";
      facet = facets.worksWithFormat;
      description = ''
        Wave uncompressed audio format.
      '';
    };
    xmlGpx = {
      name = "GPX, GPS eXchange Format";
      facet = facets.worksWithFormat;
    };
    xmlRss = {
      name = "RSS Rich Site Summary";
      facet = facets.worksWithFormat;
      description = ''
        XML dialect used to describe resources and websites.
      '';
    };
    xmlXslt = {
      name = "XSL Transformations (XSLT)";
      facet = facets.worksWithFormat;
    };
    zip = {
      name = "Zip Archives";
      facet = facets.worksWithFormat;
    };
  };

  x11 = facets.x11 // {
    applet = {
      name = "Applet";
      facet = facets.x11;
    };
    displayManager = {
      name = "Login Manager";
      facet = facets.x11;
      description = ''
        Display managers (graphical login screens).
      '';
    };
    library = {
      name = "Library";
      facet = facets.x11;
    };
    screensaver = {
      name = "Screen Saver";
      facet = facets.x11;
    };
    terminal = {
      name = "Terminal Emulator";
      facet = facets.x11;
    };
    theme = {
      name = "Theme";
      facet = facets.x11;
    };
    windowManager = {
      name = "Window Manager";
      facet = facets.x11;
    };
    xserver = {
      name = "X Server and Drivers";
      facet = facets.x11;
      description = ''
        X servers and drivers for the X server (input and video).
      '';
    };
  };
}
