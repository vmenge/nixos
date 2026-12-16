{ pkgs, config, lib, ... }:
let
  dotfile = path: "${config.home.homeDirectory}/nixos/dotfiles/${path}";
  p = path: /. + dotfile path;
  sl = path: config.lib.file.mkOutOfStoreSymlink (p path);

  # ~/<path> → ~/nixos/dotfiles/<path>, without the /nix/store hop.
  # For apps that save by writing a temp file next to the link (e.g. Claude Code).
  directLinks = [
    ".claude/settings.json"
  ];

  linkDirect = path: ''
    target="${dotfile path}"
    link="$HOME/${path}"
    if [ -e "$link" ] && [ ! -L "$link" ]; then
      echo "directLinks: $link is a real file, not replacing it" >&2
    elif [ "$(readlink "$link")" != "$target" ]; then
      run mkdir -p "$(dirname "$link")"
      run ln -sfn "$target" "$link"
    fi
  '';
in
{
  imports = [
    ./apps.nix
    ./services.nix
    ./dconf.nix
    # ./kde.nix
  ];

  home.username = "vmenge";
  home.homeDirectory = "/home/vmenge";
  home.stateVersion = "26.05";

  home.file = {
    ".config/nvim".source = sl ".config/nvim";
    ".config/nvim".recursive = true;

    ".config/navi".source = sl ".config/navi";

    ".config/ghostty".source = sl ".config/ghostty";
    ".config/ghostty".recursive = true;

    ".config/herdr-app/keys.json".source = sl ".config/herdr-app/keys.json";
    ".config/herdr-app/settings.json".source = sl ".config/herdr-app/settings.json";

    ".config/sway".source = sl ".config/sway";
    ".config/sway".recursive = true;

    ".config/hypr".source = sl ".config/hypr";
    ".config/hypr".recursive = true;

    ".config/waybar".source = sl ".config/waybar";
    ".config/waybar".recursive = true;

    ".config/fuzzel".source = sl ".config/fuzzel";
    ".config/fuzzel".recursive = true;

    ".config/i3".source = sl ".config/i3";
    ".config/i3".recursive = true;

    ".config/dunst".source = sl ".config/dunst";
    ".config/dunst".recursive = true;

    ".config/kanshi".source = sl ".config/kanshi";
    ".config/kanshi".recursive = true;

    ".config/voxtype/config.toml".source = sl ".config/voxtype/config.toml";
    ".config/worktrunk/config.toml".source = sl ".config/worktrunk/config.toml";

    ".config/zed".source = sl ".config/zed";
    ".config/zed".recursive = true;

    ".scripts".source = sl ".scripts";
    ".scripts".recursive = true;

    ".bin".source = sl ".bin";
    ".bin".recursive = true;

    ".config/WallRizz".source = sl ".config/WallRizz";
    ".config/WallRizz".recursive = true;

    ".config/wii".source = sl ".config/wii";
    ".config/wii".recursive = true;

    ".config/starship.toml".source = sl ".config/starship.toml";
    ".zshrc".source = sl ".zshrc";
    ".aws/config".source = sl ".aws/config";

    ".config/btop/btop.conf".source = sl ".config/btop/btop.conf";

    ".config/sunshine/sunshine.conf".source = sl ".config/sunshine/sunshine.conf";
    ".config/sunshine/apps.json".source = sl ".config/sunshine/apps.json";

    ".cargo/config.toml".source = sl ".cargo/config.toml";
    ".gitconfig".source = sl ".gitconfig";
    ".config/git/ignore".source = sl ".config/git/ignore";

    # AI stuff
    ".agents".source = sl ".agents";
    ".agents".recursive = true;

    ".claude/skills".source = sl ".agents/skills";
    ".claude/skills".recursive = true;

    ".config/AGENTS.md".source = sl ".agents/AGENTS.md";
    ".config/CLAUDE.md".source = sl ".agents/AGENTS.md";

    ".codex/config.toml".source = sl ".codex/config.toml";
    ".codex/config.toml".force = true;
    ".codex/AGENTS.md".source = sl ".agents/AGENTS.md";
    ".codex/AGENTS.md".force = true;

    ".codex-tfh/config.toml".source = sl ".codex/config.toml";
    ".codex-tfh/config.toml".force = true;
    ".codex-tfh/AGENTS.md".source = sl ".agents/AGENTS.md";
    ".codex-tfh/AGENTS.md".force = true;

    ".pi/agent/settings.json".source = sl ".pi/agent/settings.json";

  };

  home.activation.directLinks = lib.hm.dag.entryAfter [ "linkGeneration" ] (
    lib.concatMapStrings linkDirect directLinks
  );

  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    size = 24;
    package = pkgs.adwaita-icon-theme;
    gtk.enable = true;
  };

  home.sessionPath = [
    "${config.home.homeDirectory}/.bin"
  ];

  home.sessionVariables = {
    CODEX_ACP_COMMAND = "codex-acp";

    EDITOR = "nvim";
    VISUAL = "nvim";
    TERMINAL = "ghostty";
    XDG_CURRENT_DESKTOP = "sway";
    XDG_SESSION_TYPE = "wayland";
    XDG_CONFIG_HOME = "${config.home.homeDirectory}/.config/";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
    GDK_BACKEND = "wayland";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland,x11,windows";
    # GBM_BACKEND = "nvidia-drm";
    LIBVA_DRIVER_NAME = "nvidia";
    __GL_THREADED_OPTIMIZATIONS = "0";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    BROWSER = "google-chrome";
    # vr shit
    LD_LIBRARY_PATH = "${
      pkgs.lib.makeLibraryPath [
        pkgs.vulkan-loader
      ]
    }:$LD_LIBRARY_PATH";
    PROTON_ENABLE_VR = 1;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };
}
