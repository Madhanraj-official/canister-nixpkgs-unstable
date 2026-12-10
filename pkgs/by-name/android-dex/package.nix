{
  lib,
  fetchzip,
  appimageTools,
  libepoxy,
  libcdio-paranoia,
  libGL,
  libGLU,
  libjack2,
}:

let
  # Package information
  pname = "android-dex";
  version = "1.6";

  # Release source information
  owner = "Shrey113";
  repo = "Android-Dex";
  tag = "Android-Dex-v.${version}";
  zipName = "Android_Dex_Linux_x64.zip";
  appimageName = "Android_Dex_Linux_x64.AppImage";

  # Runtime libraries required by the AppImage
  runtimeLibs = [
    libepoxy
    libcdio-paranoia
    libGL
    libGLU
    libjack2
  ];

  zipSrc = fetchzip {
    url = "https://github.com/${owner}/${repo}/releases/download/${tag}/${zipName}";
    stripRoot = false;
    # Replace with the `got: sha256-...` hash reported on first build
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };

  # Adjust path if the zip nests the AppImage inside a subdirectory
  src = "${zipSrc}/${appimageName}";

  appimageContents = appimageTools.extractType2 {
    inherit pname version src;
  };

  # Package description
  description = "Android Dex desktop client packaged from release AppImage";

  longDescription = ''
    Desktop client for running Android applications and mirroring devices
    from Linux, wrapped via Nix appimageTools from the official release
    zip and AppImage bundle.
  '';

  # Package homepage
  homepage = "https://github.com/${owner}/${repo}";

  # Package license
  license = lib.licenses.unfree;

  # Supported platforms
  platforms = [
    "x86_64-linux"
  ];

  # Package maintainers
  maintainers = [
    {
      name = "Madhanraj";
      github = "Madhanraj-official";
    }
  ];
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = _: runtimeLibs;

  extraInstallCommands = ''
    runHook preInstall

    for desktop in ${appimageContents}/*.desktop; do
      if [ -f "$desktop" ]; then
        install -Dm444 "$desktop" "$out/share/applications/${pname}.desktop"
        substituteInPlace "$out/share/applications/${pname}.desktop" \
          --replace-warn 'Exec=AppRun' "Exec=${pname}"
      fi
    done

    for icon in ${appimageContents}/*.png ${appimageContents}/.DirIcon; do
      if [ -f "$icon" ]; then
        install -Dm444 "$icon" "$out/share/pixmaps/${pname}.png"
        break
      fi
    done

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
    mainProgram = pname;
  };
}
