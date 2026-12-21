{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  desktop-file-utils,
  makeWrapper,
  withUWSM ? true,
  uwsm ? null,
  hyprland ? null,
}:

let
  pname = "canister-hyprland";
  version = "2.0.1";

  owner = "Madhanraj-official";
  repo = "canister-hyprland";

  src = fetchFromGitHub {
    inherit owner repo;
    rev = "v${version}";
    hash = 
    # lib.fakeHash ;
    "sha256-Gs1LEoZNhct+rIqjq+3tH1G+KlpIM0DesRntlRY9Pv8=";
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

  runtimeInputs =
    lib.optional (hyprland != null) hyprland
    ++ lib.optionals (withUWSM && uwsm != null) [ uwsm ];
in
stdenvNoCC.mkDerivation {
  inherit pname version src;

  strictDeps = true;
  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [
    desktop-file-utils
    makeWrapper
  ];

  passthru.providedSessions = native-sessions ++ uwsm-sessions;

  installPhase = ''
    runHook preInstall

    install -d "$out/bin" "$out/share/hyprland" "$out/share/wayland-sessions"

    cp -a bin/. "$out/bin/"
    cp -a hyprland/. "$out/share/hyprland/"
    cp -a sessions/. "$out/share/wayland-sessions/"

    ${lib.optionalString (!withUWSM) ''
      rm -f "$out/share/wayland-sessions/"*-uwsm.desktop
    ''}

    substituteInPlace "$out/share/wayland-sessions/"*.desktop \
      --replace-warn "/usr/share/hyprland" "$out/share/hyprland"

    for desktop in "$out/share/wayland-sessions/"*.desktop; do
      desktop-file-validate "$desktop"
    done

    if [ -x "$out/bin/canister-hyprland" ]; then
      wrapProgram "$out/bin/canister-hyprland" \
        ${lib.optionalString (runtimeInputs != []) ''--prefix PATH : "${lib.makeBinPath runtimeInputs}"''} \
        --set-default XDG_CURRENT_DESKTOP Hyprland \
        --set-default XDG_SESSION_DESKTOP Hyprland
    fi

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

    maintainers = [
      {
        name = "Madhanraj";
        github = "Madhanraj-official";
      }
    ];
  };
}
