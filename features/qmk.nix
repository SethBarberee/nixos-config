{ pkgs, ... } : 
{
    hardware.keyboard.qmk.enable = true;
    services.udev.packages = [ pkgs.via  pkgs.qmk-udev-rules];

    environment.systemPackages = with pkgs; [
       # keyboard dev
       qmk
       via
       dos2unix
    ];
}
