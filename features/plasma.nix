{ pkgs, ... }:

{
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  environment.systemPackages = with pkgs; [
    # Install extra KDE apps
    kdePackages.plasma-thunderbolt
    kdePackages.kcalc
    kdePackages.sddm-kcm
  ];
}
