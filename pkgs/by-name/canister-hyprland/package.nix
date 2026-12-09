
{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

let
  # Package information
  pname = "canister-hyprland";
  version = "1.0.0";

  # GitHub source information
  owner = "Madhanraj-official";
  repo = "canister-hyprland";
  rev = "main";

  src = fetchFromGitHub {
    inherit owner repo rev;
    hash = "sha256-b0umk6b+yVJBjtU3POJM+f8fmOSMLP3F3fo9iTx0PJo=";
  };

  # Installation paths
  sourceDir = "hypr";
  targetDir = "canister/hyprland";

  # Package description
  description = "Canister Hyprland configuration and Lua modules";

  longDescription = ''
    Standalone Hyprland configuration containing Lua modules
    and supporting configuration files.

    Designed for declarative installation through Nix
    and Home Manager.
  '';

  # Package homepage
  homepage = "https://github.com/${owner}/${repo}";

  # Package license
  license = lib.licenses.mit;

  # Supported platforms
  platforms = [
    "x86_64-linux"
    "aarch64-linux"
  ];

  # Package maintainers
  maintainers = [
    {
      name = "Madhanraj";
      github = "Madhanraj-official";
    }
  ];

in
stdenvNoCC.mkDerivation {
  inherit
    pname
    version
    src
    ;

  # Build configuration
  dontConfigure = true;
  dontBuild = true;

  # Installation
  installPhase = ''
    runHook preInstall

    mkdir -p "$out/${targetDir}"
    cp -a ${sourceDir}/. "$out/${targetDir}/"

    runHook postInstall
  '';

  # Package metadata
  meta = {
    inherit
      description
      longDescription
      homepage
      license
      platforms
      maintainers
      ;
  };
}

