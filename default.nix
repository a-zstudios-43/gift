
{ stdenvNoCC }:

stdenvNoCC.mkDerivation {
  pname = "gift";
  version = "1.0.0";

  src = ./.;

  dontBuild = true;

  installPhase = ''
    mkdir -p $out/bin
    install -m 755 bin/gift $out/bin/gift
  '';

  meta = {
    description = "A Christmas gifting utility for computer hardware";
    mainProgram = "gift";
  };
}