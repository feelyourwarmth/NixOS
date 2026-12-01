{ pkgs, ... }:

let
  version = "0.22.5.1";

  helium = pkgs.appimageTools.wrapType2 {
    pname = "helium";
    inherit version;

    src = pkgs.fetchurl {
      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
      sha256 = "975bc65474a5bf1d410c36b9d0e914123cbe66093043c1e8db5dc868d3623955";
    };
  };
in
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = [
    helium
    pkgs.widevine-cdm

    (pkgs.makeDesktopItem {
      name = "helium";
      desktopName = "Helium";
      exec = "helium --ozone-platform=wayland %U";
      categories = [ "Network" "WebBrowser" ];
      mimeTypes = [
        "text/html"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
      ];
    })
  ];

  home-manager.users.feel = {
    xdg.configFile."net.imput.helium/WidevineCdm/latest-component-updated-widevine-cdm".text =
      builtins.toJSON {
        Path = "${pkgs.widevine-cdm}/share/google/chrome/WidevineCdm";
      };
  };
}
