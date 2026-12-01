{
  lib,
  stdenv,
  pkg-config,
  ninja,
  meson,
  windows,
  pins,
}:
let
  inherit (pins) dxvk-nvapi;
in
stdenv.mkDerivation {
  pname = "dxvk-nvapi";
  version = lib.removePrefix "v" dxvk-nvapi.version;

  src = dxvk-nvapi;

  outputs = [
    "bin"
    "out"
  ];

  nativeBuildInputs = [
    pkg-config
    meson
    ninja
  ];

  buildInputs = [ windows.pthreads ];

  mesonBuildType = "release";

  doCheck = true;

  strictDeps = true;
  __structuredAttrs = true;

  meta = {
    description = "Alternative NVAPI implementation on top of DXVK";
    homepage = "https://github.com/jp7677/dxvk-nvapi";
    changelog = "https://github.com/jp7677/dxvk-nvapi/releases";
    license = lib.licenses.mit;
    platforms = lib.platforms.windows;
    maintainers = with lib.maintainers; [ fuzen ];
  };
}
