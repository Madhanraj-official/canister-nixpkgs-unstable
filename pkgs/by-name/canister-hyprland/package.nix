{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  withUWSM ? true,
}:

let
  pname = "canister-hyprland";
  version = "2.0.1";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";

  src = fetchFromGitHub {
    inherit owner repo;
    rev = "v${version}";
    hash = lib.fakeHash;
  };

  native-sessions = [
    "canister-caelestia"
    "canister-dms"
    "canister-minimal"
    "canister-noctalia"
  ];

  uwsm-sessions = lib.optionals withUWSM [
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

  passthru.providedSessions = native-sessions ++ uwsm-sessions;

  installPhase = ''
    runHook preInstall

    install -d $out/bin
    cp -a bin/. $out/bin/

    install -d $out/share/hyprland
    cp -a hyprland/. $out/share/hyprland/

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
}{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  withUWSM ? true,
}:

let
  pname = "canister-hyprland";
  version = "2.0.1";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";

  src = fetchFromGitHub {
    inherit owner repo;
    rev = "v${version}";
    hash = lib.fakeHash;
  };

  native-sessions = [
    "canister-caelestia"
    "canister-dms"
    "canister-minimal"
    "canister-noctalia"
  ];

  uwsm-sessions = lib.optionals withUWSM [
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

  passthru.providedSessions = native-sessions ++ uwsm-sessions;

  installPhase = ''
    runHook preInstall

    install -d $out/bin
    cp -a bin/. $out/bin/

    install -d $out/share/hyprland
    cp -a hyprland/. $out/share/hyprland/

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
}{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  withUWSM ? true,
}:

let
  pname = "canister-hyprland";
  version = "2.0.1";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";

  src = fetchFromGitHub {
    inherit owner repo;
    rev = "v${version}";
    hash = lib.fakeHash;
  };

  native-sessions = [
    "canister-caelestia"
    "canister-dms"
    "canister-minimal"
    "canister-noctalia"
  ];

  uwsm-sessions = lib.optionals withUWSM [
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

  passthru.providedSessions = native-sessions ++ uwsm-sessions;

  installPhase = ''
    runHook preInstall

    install -d $out/bin
    cp -a bin/. $out/bin/

    install -d $out/share/hyprland
    cp -a hyprland/. $out/share/hyprland/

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
