inputs@{ flake-utils, ... }:
flake-utils.lib.meld inputs [
  ./create-fself
  ./orbis-lib-gen.nix
  ./libatrac9.nix
  ./LibOrbisPkg
  ./create-gp4.nix
  ./readoelf.nix
  ./toolchain.nix
  ./shell.nix
  ./payload-sdk.nix
  ./ps4debug-ng.nix
  ./hen.nix
  ./pppwn_cpp.nix
  ./pppwn.nix
  ./pkgs.nix
  ./fake-pkg-tools.nix
  ./pkg-pfs-tool
]
