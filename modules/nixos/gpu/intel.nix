{ pkgs, ... }:

{
  # Intel integrated graphics (Broadwell and newer): Mesa + VA-API video decode.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };

  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
