{ pkgs, ... }:
{
  imports = [ ../../system ];

  hardware.bluetooth.enable = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  services.xserver.videoDrivers = [ "amdgpu" ];

  # boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 80;

  programs.nix-ld = {
    enable = true;
    libraries = [
      (pkgs.runCommand "steamrun-lib" { } "mkdir $out; ln -s ${pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")
    ];
  };

  networking.hostName = "sudarshan";
  gaming.enable = true;
  searxng.enable = true; # local DuckDuckGo backend for pi web_search
  desktop.niri.enable = true;
  desktop.mango.enable = true;

  powerManagement.enable = true;
  services.thermald.enable = true;
  # services.tlp.enable = true;
}
