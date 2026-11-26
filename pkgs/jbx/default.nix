{
  lib,
  stdenv,
  fetchurl,
  unzip,
  autoPatchelfHook,
  xorg,
  libxcb ? xorg.libxcb,
  libX11 ? xorg.libX11,
}:
stdenv.mkDerivation {
  pname = "jbx";
  version = "3.6";

  src = fetchurl {
    url = "https://share.jipok.ru/jbx.zip";
    hash = "sha256-uxZiGPPklDPsK1GYHO3+olUk2+AE5Su8wVvg7mSVrXM=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [unzip autoPatchelfHook];
  buildInputs = [libxcb];
  # jbx loads X11 dynamically rather than linking to it directly.
  runtimeDependencies = [libX11];

  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 jbx-core "$out/libexec/jbx-core"
    install -m755 -Dt "$out/bin" jbx jbx-tray jbx-pi jbx-pi-make-local
    ln -s jbx "$out/bin/jbx-app"

    completions="$out/share/bash-completion/completions"
    install -Dm644 completions/jbx-app "$completions/jbx-app"
    ln -s jbx-app "$completions/jbx"

    runHook postInstall
  '';

  meta = {
    description = "Linux sandbox for AI agents and untrusted programs";
    homepage = "https://git.jipok.ru/Jipok/jbx";
    mainProgram = "jbx";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
}
