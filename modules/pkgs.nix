{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # DEV
    neovim
    zed-editor
    python314Packages.pip
    
    # CLI
    curl
    nmap
    wget
    ncdu
    btop
    nh

    # AI
    opencode
    pi-coding-agent
    codex
    bubblewrap

    # GIT
    lazygit
    github-cli

    # APPS
    openrgb
    lact
    gpu-screen-recorder-ui
    easyeffects
    #proton-vpn
    nwg-look
    telegram-desktop
    pavucontrol
    shiru
    inputs.valen.packages.${pkgs.stdenv.hostPlatform.system}.default # Valen
    luciole

    # PACKAGES
    nil
    nixd
    tumbler
    starship
    zoxide
    eza
    bat
    fzf
    ffmpegthumbnailer
    ffmpeg-headless
    lm_sensors
    wlsunset
    lua5_1
    lua51Packages.luarocks
    vimPlugins.LazyVim
    lsp-plugins
    uv
    unzip
    unrar
    p7zip
    quickshell
    slurp
    python3
    coreutils
    inputs.niri-float-sticky.packages.${pkgs.stdenv.hostPlatform.system}.default # Niri float sticky

    # VM
    quickemu
    (qemu.override { smbdSupport = true; })
    spice-gtk
    xorriso
    socat
    swtpm
    cdrtools

    # LARP
    fetch
    fastfetch
    unimatrix
    cbonsai
    lavat
  ];

  # STEAM WITH SLSSTEAM
  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraEnv = {
        LD_AUDIT = "${
          inputs.sls-steam.packages.${pkgs.stdenv.hostPlatform.system}.sls-steam
        }/library-inject.so:${
          inputs.sls-steam.packages.${pkgs.stdenv.hostPlatform.system}.sls-steam
        }/SLSsteam.so";
      };
    };
  };

  # COOLER CONTROL
  programs.coolercontrol = {
    enable = true;
  };

  # APPIMAGE SUPPORT FOR NIXOS
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      gnutls
      icu
      fontconfig
      fuse
      e2fsprogs
      libusb1
      libdrm
      libglvnd
      harfbuzz
      freetype
      fribidi
      libgpg-error
      gmp
      alsa-lib
      libxfixes
      libxscrnsaver
      libxtst
      wayland
      libxkbcommon
      libdecor
      dbus
      libx11
      libice
      libsm
      libxext
      libxrandr
      libxcursor
      libxi
      libxrender
      libxcb
      libjack2
      libpulseaudio
      vulkan-loader
      stdenv.cc.cc.lib
      zlib
      openssl
      glib
    ];
  };

  # APPIMAGE SUPPORT FOR NIXOS
  programs.appimage = {
    enable = true;
    binfmt = false;
  };
}
