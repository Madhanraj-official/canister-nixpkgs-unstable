
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

let
  pname = "canister-hyprland";
  version = "2.0.0";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";
  rev = "main";

  src = fetchFromGitHub {
    inherit owner repo rev;
    hash = "sha256-d5b7tblJxRv8Qhn9PrFpPtOa1DxhdZgRth9KSTjfYek=";
  };
in
stdenvNoCC.mkDerivation {
  inherit pname version src;

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    # Launcher binaries
    mkdir -p $out/bin
    cp -a bin/. $out/bin/

    # Hyprland configuration
    mkdir -p $out/share/hyprland
    cp -a hyprland/. $out/share/hyprland/

    # Wayland sessions
    mkdir -p $out/share/wayland-sessions
    cp -a sessions/. $out/share/wayland-sessions/

    runHook postInstall
  '';

  meta = {
    description = "Canister Hyprland configuration and Lua modules";

    longDescription = ''
      Standalone Hyprland configuration with Lua modules,
      launcher binaries and Wayland session definitions.
      Designed for declarative installation through Nix
      and Home Manager.
    '';

    homepage = "https://github.com/${owner}/${repo}";
    license = lib.licenses.mit;

    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];

    maintainers = [{
      name = "Madhanraj";
      github = "Madhanraj-official";
    }];
  };
}
