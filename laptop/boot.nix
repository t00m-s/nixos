{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

{
  # Use systemd-boot
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };
}
