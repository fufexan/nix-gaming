{
  lib,
  pins,
  stdenvNoCC,
  gradle_9,
}:
let
  gradle = gradle_9;
  pname = "faf-ice-adapter";

  src = pins.faf-ice-adapter;
  version = builtins.replaceStrings [ "v" ] [ "" ] src.version;

  self = stdenvNoCC.mkDerivation {
    inherit pname version src;
    name = "${pname}-${version}.jar";

    nativeBuildInputs = [ gradle ];

    gradleFlags = [ "-Pversion=${version}" ];

    gradleBuildTask = "shadowJar";

    installPhase = ''
      cp build/libs/faf-ice-adapter-${version}.jar $out
    '';

    mitmCache = gradle.fetchDeps {
      inherit pname;
      data = ./deps-ice.json;
      pkg = self;
      useBwrap = false;
    };
    __darwinAllowLocalNetworking = true;

    gradleUpdateScript = ''
      runHook preBuild
      gradleFlags="-Pversion=${version}"
      gradle nixDownloadDeps
    '';

    meta = {
      description = "A P2P connection proxy for Supreme Commander: Forged Alliance using ICE";
      homepage = "https://github.com/FAForever/java-ice-adapter";
      license = with lib.licenses; [ mit ];
      maintainers = with lib.maintainers; [ chayleaf ];
      platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
    };
  };
in
self
