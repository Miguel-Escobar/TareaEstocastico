{ pkgs, lib, config, inputs, ... }:
let 
  rocmToolkit = with pkgs.rocmPackages; [
    rocm-core
    clr
    rccl
    miopen
    aotriton
    rocrand
    rocblas
    rocsparse
    hipsparse
    rocthrust
    rocprim
    hipcub
    roctracer
    rocfft
    rocsolver
    hipfft
    hiprand
    hipsolver
    hipblas-common
    hipblas
    hipblaslt
    rocminfo
    rocm-comgr
    rocm-device-libs
    rocm-runtime
    rocm-smi
    clr.icd
    hipify
  ];

  linuxPackages = rocmToolkit ++ (with pkgs; [
    zstd
    libgcc
    ruff
    ty
  ]);
in {
  # https://devenv.sh/basics/
  env.GREET = "devenv";

  # https://devenv.sh/packages/
  packages = with pkgs; [
      python313Packages.matplotlib
  ] ++ (lib.lists.optionals pkgs.stdenv.isLinux linuxPackages);

  # https://devenv.sh/languages/
  languages.python = {
    enable = true;
    package = pkgs.python313;
    uv = {
      enable = true;
      sync.enable = true;
    };
    venv.enable = true;
  };
  env.PYTORCH_ENABLE_MPS_FALLBACK=1;
}
