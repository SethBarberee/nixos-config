{
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [ neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default. tree-sitter
    fastfetch
    wget
    kitty
    git

    # Graphics stuff
    mesa-demos
    clinfo

    # Nix dev/lsp
    nixd
    alejandra

    # Media/extra things
    zoom-us
    steam
    lutris
    openrct2
    nyancat
    jellyfin-desktop
    webcord
    osu-lazer-bin
    mgba
    melonds

    hardinfo2
    lm_sensors
    wayland-utils
    wl-clipboard
    usbutils
    btop
    stow
    cpu-x
    nix-index
    pciutils

    google-chrome

    compiledb
    xsensors
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.hack 
  ];
}
