{
  lib,
  # native inputs:
  meson,
  ninja,
  pkg-config,
  glslang,
  python3,
  hwdata,
  pins,
  windows,
  stdenv,
}:
let
  inherit (pins) d7vk;
in
stdenv.mkDerivation {
  pname = "d7vk";
  version = lib.removePrefix "v" d7vk.version;
  src = d7vk;

  separateDebugInfo = true;

  outputs = [
    "bin"
    "out"
  ];

  nativeBuildInputs = [
    python3
  ];

  buildInputs = lib.optionals stdenv.hostPlatform.isWindows [ windows.pthreads ];

  depsBuildBuild = [
    meson
    ninja
    glslang
    hwdata
    pkg-config
  ];

  strictDeps = true;
  __structuredAttrs = true;

  postPatch = ''
    patchShebangs ./
  '';

  mesonBuildType = "release";

  meta = {
    license = lib.licenses.zlib;
    description = "Vulkan-based implementation of D3D7, 6 and 5 for Linux / Wine, spun off from DXVK";
    homepage = "https://github.com/WinterSnowfall/d7vk";
    maintainers = with lib.maintainers; [ ccicnce113424 ];
    platforms = lib.platforms.windows;
    # GCC <13 ends up with an extra dep on mcfg-thread12
    broken = stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "13";
  };
}
