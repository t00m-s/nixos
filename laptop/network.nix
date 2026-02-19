{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
{
  networking = {
    hostName = "poldo";
    networkmanager.enable = true;
  };
  time.timeZone = "Europe/Rome";
}
