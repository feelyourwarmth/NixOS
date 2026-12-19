{ pkgs, ... }:

let
  version = "0.23.4.1";

  helium = pkgs.appimageTools.wrapType2 {
    pname = "helium";
    inherit version;

    src = pkgs.fetchurl {
      url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
      sha256 = "e99477eafdd4e6979c5cdc69651cca6a90468bd87b83c3e078a3ba295a03699b";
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
    # Helium rewrites this file when it updates its own Widevine component.
    # Without force, Home Manager tries to back it up again on the next
    # activation and fails once the .backup name already exists.
    xdg.configFile."net.imput.helium/WidevineCdm/latest-component-updated-widevine-cdm".force = true;
  };
}
