
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  withUWSM ? true,
}:

let
  pname = "canister-hyprland";
  version = "2.0.0";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";

  src = fetchFromGitHub {
    inherit owner repo;
    rev = "main";
    hash = "sha256-d5b7tblJxRv8Qhn9PrFpPtOa1DxhdZgRth9KSTjfYek=";
  };
  
  native-sessions =[
       "canister-caelestia"
       "canister-dms"
       "canister-minimal"
       "canister-noctalia"
];
  uwsm-sessions = lib.optionals withUWSM[
      "canister-caelestia-uwsm"
      "canister-dms-uwsm"
      "canister-minimal-uwsm"
      "canister-noctalia-uwsm"
   ];
in
stdenvNoCC.mkDerivation {
  inherit pname version src;

  dontConfigure = true;
  dontBuild = true;

  passthru = {
    providedSessions = native-sessions ++ uwsm-sessions;
  };

  installPhase = ''
    runHook preInstall

    # Install launcher binaries
    install -d $out/bin
    cp -a bin/. $out/bin/

    # Install Hyprland configuration
    install -d $out/share/hyprland
    cp -a hyprland/. $out/share/hyprland/

    # Install Wayland session definitions
    install -d $out/share/wayland-sessions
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

    mainProgram = "canister-hyprland";

    maintainers = [{
      name = "Madhanraj";
      github = "Madhanraj-official";
    }];
  };
}

