{
  pins,
  lib,
  stdenv,
  meson,
  ninja,
  wineWow64Packages,
}:
stdenv.mkDerivation {
  pname = "nvcuda";
  version = lib.removePrefix "v" pins.nvcuda.version;
  src = pins.nvcuda;

  separateDebugInfo = true;

  nativeBuildInputs = [
    meson
    ninja
    wineWow64Packages.minimal
  ];

  strictDeps = true;
  __structuredAttrs = true;

  mesonBuildType = "release";

  mesonFlags = [
    "--cross-file=build-wine64.txt"
  ];

  meta = {
    license = lib.licenses.lgpl21;
    description = "Standalone version of nvcuda from Wine-Staging";
    homepage = "https://github.com/SveSop/nvcuda";
    maintainers = with lib.maintainers; [ ccicnce113424 ];
  };
}
