{ stdenvNoCC, fetchurl, makeWrapper }:

stdenvNoCC.mkDerivation rec {
  pname = "ollama-mlx";
  version = "0.40.16";

  src = fetchurl {
    url = "https://github.com/ollama/ollama/releases/download/v${version}/ollama-darwin.tgz";
    sha256 = "a743717494315da7cd352982b805f6b992d4b4452ca117fd5fbf86c4ee46fca0";
  };

  nativeBuildInputs = [ makeWrapper ];
  dontUnpack = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out/libexec/ollama" "$out/bin"
    tar -xzf "$src" -C "$out/libexec/ollama"
    makeWrapper "$out/libexec/ollama/ollama" "$out/bin/ollama"
    runHook postInstall
  '';

  meta.platforms = [ "aarch64-darwin" ];
}