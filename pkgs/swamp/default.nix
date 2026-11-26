{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
let
  version = "20261126.130022.0-sha.70ae0322";
  sources = {
    x86_64-linux = { name = "swamp-linux-x86_64"; sha256 = "abd3338d7b0a946b4bbbc4d524415e1a15d1f95940fa4f9399705e6ff21ffa9d"; };
    aarch64-linux = { name = "swamp-linux-aarch64"; sha256 = "d2e33a128034daae6f6dccdff03db2db6f9b3ede044f471dbc94aebcede36dce"; };
    x86_64-darwin = { name = "swamp-darwin-x86_64"; sha256 = "6a94e84136132b56afe4541c6498dd403f30b8a6831f18c7ac4311f39a16bfad"; };
    aarch64-darwin = { name = "swamp-darwin-aarch64"; sha256 = "9fff2f286f68ac14d845ec882e49ea61084a60ac0497b2c596d68aec6d2a5bfb"; };
  };
  source = sources.${stdenv.hostPlatform.system} or (throw "swamp is not supported on ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "swamp";
  inherit version;

  src = fetchurl {
    url = "https://github.com/swamp-club/swamp/releases/download/v${version}/${source.name}";
    inherit (source) sha256;
  };

  dontUnpack = true;
  # Deno's compiled executable contains embedded data that must not be stripped.
  dontStrip = true;
  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.isLinux [ stdenv.cc.cc.lib ];

  installPhase = ''
    runHook preInstall
    install -Dm755 "$src" "$out/bin/swamp"
    runHook postInstall
  '';

  meta = {
    description = "CLI for building repeatable AI workflows";
    homepage = "https://github.com/swamp-club/swamp";
    license = lib.licenses.agpl3Only;
    platforms = builtins.attrNames sources;
    mainProgram = "swamp";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
}
