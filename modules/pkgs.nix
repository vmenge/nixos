{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [
    "quickjs-2025-09-13-2"
  ];

  nixpkgs.overlays = [
    (final: prev: {
      consolas-nerd-font = final.callPackage ../derivations/consolas-nerd-font.nix { };
      ioskeley-mono = final.callPackage ../derivations/ioskeley-mono.nix { };
      endo = final.callPackage ../derivations/endo.nix { };
      fff-mcp = final.callPackage ../derivations/fff-mcp.nix { };
      handy = final.callPackage ../derivations/handy.nix { };
      plannotator = final.callPackage ../derivations/plannotator.nix { };
      # wallrizz hardcodes /usr/bin/bash which doesn't exist on NixOS
      wallrizz = prev.wallrizz.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace userInterface.js extensionDownloadManager.js \
            --replace-fail "'/usr/bin/bash -c'" "'${prev.bash}/bin/bash -c'"
        '';
      });
    })
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
      gtk3
      gdk-pixbuf
      cairo
      glib
      dbus
      webkitgtk_4_1
      libsoup_3
    ];
  };

  services.fwupd.enable = true;

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  programs.starship.enable = true;

  services.sunshine = {
    enable = false; # enable later, broken rn
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };

  services.mullvad-vpn.enable = true;

  virtualisation = {
    waydroid = {
      enable = true;
      package = pkgs.waydroid-nftables;
    };
    docker.enable = true;
  };

  programs.zoxide = {
    enableZshIntegration = true;
    enable = true;
  };

  programs.direnv.enable = true;

  environment.systemPackages = with pkgs; [
    # text editors and stuff
    neovim
    vim
    zed-editor
    vscode
    pup
    tree-sitter

    # dev tools, lsps, fmts, runtimes and compilers
    git
    git-lfs
    gh
    lazygit
    gitui
    delta
    strace
    openssh
    openssl
    just # command runner
    tldr
    gcc
    gnumake
    cmake
    clang
    clang-tools
    # dasm # assembler for 6502 -- disabled temporarily
    bear # gen compilation db for clang tooling
    postman # http API dev env
    atac # postman-like TUI
    lldb # debugger
    gdb
    valgrind
    ante
    clojure
    clojure-lsp
    leiningen
    (dotnetCorePackages.combinePackages [
      dotnetCorePackages.sdk_8_0-bin
      dotnetCorePackages.sdk_9_0-bin
      dotnetCorePackages.sdk_10_0-bin
      dotnetCorePackages.aspnetcore_8_0-bin
      dotnetCorePackages.aspnetcore_9_0-bin
      dotnetCorePackages.aspnetcore_10_0-bin
    ])
    omnisharp-roslyn
    fsautocomplete
    fantomas
    bun # js runtime
    nodejs
    eslint_d # eslint lsp
    prettierd # prettier as a daemon
    typescript
    typescript-language-server
    gopls # official go lsp
    protobuf
    k9s # k8s TUI
    kubectl # k8s CLI
    kubernetes-helm # k8s package manager
    helm-ls # helm lsp
    terraform # build, change and version infra
    terraform-ls # terraform lsp
    pulumi
    pulumiPackages.pulumi-nodejs
    lua
    luarocks
    lua-language-server
    markdown-oxide # markdown lsp
    opam # OCaml package manager
    ocamlPackages.ocaml-lsp
    ocamlPackages.ocamlformat
    ocamlPackages.ocamlformat-rpc-lib
    ocamlPackages.ocp-indent
    ocamlPackages.merlin
    ocamlPackages.reason
    ocamlPackages.dune_3
    ocamlPackages.findlib
    ocamlPackages.melange
    go
    gopls
    i2c-tools
    stlink-gui
    zig
    nixd # nix lsp
    nil # nix lsp
    nixfmt
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    bacon # rust test watcher
    cargo-nextest
    dioxus-cli # dioxus
    jdk
    claude-code
    claude-agent-acp
    fff-mcp
    plannotator
    codex
    codex-acp
    amp-cli
    probe-rs-tools
    man-pages
    python3
    pyright
    pylint
    uv
    godot
    godot-mono
    cargo-zigbuild
    nushell
    endo
    vulkan-tools
    woeusb-ng # windows bootable usb
    python313Packages.west
    taplo
    qemu
    exercism
    lz4
    android-tools
    # bottles (temporarily disabled)
    wild
    zenoh
    mermaid-cli
    worktrunk
    nono
    herdr-desktop
    pi-coding-agent
    act
    navi

    # dev services
    awscli2 # AWS cli
    ssm-session-manager-plugin # AWS session manager
    cloudflared # CloudFlare tunnel daemon, toolkit and dns-over-https client
    cloudflare-warp
    doctl # DigitalOcean cli

    # databases and related
    mongosh

    # containerization
    docker-compose
    docker-buildx
    podman # containerization client and daemon
    distrobox # podman / docker wrapper for distros
    toolbox # podman / docker wrapper for distros

    # terminals and shells
    ghostty

    # desktop functionality
    libnotify
    i3blocks # i3 bar scheduler
    gtk3 # UI toolkit
    gtk4 # UI toolkit
    webkitgtk_4_1
    grim # grab images from wayland compositor
    slurp # select region for wayland compositor
    vicinae # application launcher
    waybar # status bar
    dunst # notifications
    kanshi # display configuration
    wallrizz # wallpaper manager
    acpi # battery status and other ACPI info
    acpilight # backlight control
    bluez # bluetooth
    bluetuith # bluetooth tui (req bluez)
    btop # resource monitoring
    emote # emoji picker
    pavucontrol # volume control
    pamixer # pulseaudio command line mixer
    playerctl # media player control
    yazi # terminal file manager
    zathura # pdf viewer
    wl-clipboard # clipboard for wayland
    wdisplays # configure displays
    xdg-utils
    adwaita-icon-theme
    adwaita-icon-theme-legacy
    hicolor-icon-theme
    dconf
    dconf2nix
    gnomeExtensions.focus-changer
    gnomeExtensions.tactile
    gnomeExtensions.blur-my-shell
    gnomeExtensions.vitals
    gnomeExtensions.clipboard-indicator
    brightnessctl

    # gaming
    game-devices-udev-rules # udev rules to make supported controlles available
    gamemode # optimize linux performance on demand
    protontricks # winetricks wrapper for proton games
    protonup-qt # proton GE ver manager
    stella # Atari 2600 VCS emulator
    vrrtest
    mangohud
    # lsfg-vk
    # lsfg-vk-ui
    xwiimote
    vulkan-loader

    # messaging
    slack

    # fun
    fastfetch
    cmatrix # simulates falling characters theme from matrix movie
    cowsay

    # archiving and compression
    p7zip
    atool # archive command line helper
    zip
    unzip
    zlib

    # browsers
    firefox
    google-chrome

    # voice
    handy

    # images / video / audio
    vlc
    mpv
    spotify
    cava # visualizer for alsa
    alsa-utils
    imagemagick # create, edit, compose or convert bitmap images
    timg # terminal image viewer (required by wallrizz list view)
    ffmpeg
    ffmpegthumbnailer
    shotcut
    libcamera
    reco
    gpu-screen-recorder-gtk
    yt-dlp
    gallery-dl

    # filesystems
    ntfs3g

    # assorted tools
    lsd # alternative to ls
    fd # alternative to find
    fzf # command line fuzzy finder
    ripgrep # grep alternative
    tree
    wget
    curl
    killall
    bat # cat clone with syntax highlighting
    _1password-gui
    _1password-cli
    magic-wormhole # transfer data across computers
    lshw # provide detailed information on the hw cfg of host
    gnupg
    jq
    cachix
    file
    picocom
    parted
    f2fs-tools
    usbutils
    edid-decode
    pciutils
    socat
    # presenterm (broken for now)
    smartmontools
    ddrescue
    television
    teleport
    obsidian
    cabextract
  ];

  fonts.packages = with pkgs; [
    consolas-nerd-font
    ioskeley-mono
    dina-font
    fira-code
    fira-code-symbols
    font-awesome
    liberation_ttf
    mplus-outline-fonts.githubRelease
    nerd-fonts.droid-sans-mono
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term
    nerd-fonts.commit-mono
    nerd-fonts.lilex
    nerd-fonts.departure-mono
    nerd-fonts.geist-mono
    nerd-fonts.meslo-lg
    nerd-fonts.monaspace
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    proggyfonts
    source-han-sans
    source-han-serif
    fixedsys-excelsior
    # tamsyn-font
    # tamzen-font
    gohufont
    fragment-mono
    intel-one-mono
    monocraft
    dina-font
    vista-fonts
  ];
}
