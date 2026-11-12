{ lib, stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation rec {
  pname = "endo";
  version = "0.1.0";

  src = fetchurl {
    url = "https://github.com/contour-terminal/endo/releases/download/v${version}/${pname}-${version}-linux-x86_64";
    hash = "sha256-GakL6mpPKwwr9VxhznIAIAS+FiSCFDEeYeNCypoem9Q=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 "$src" "$out/bin/${pname}"

    runHook postInstall
  '';

  meta = with lib; {
    description = "Functional shell and scripting language";
    homepage = "https://github.com/contour-terminal/endo";
    license = licenses.asl20;
    mainProgram = pname;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
  };
}
