{ pkgs, ... }:

{
  services = {
    # Enable sound via pipewire
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      audio.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    # Sound utilities
    pavucontrol
    qpwgraph
    alsa-firmware
    alsa-utils
    sof-firmware
  ];
}
