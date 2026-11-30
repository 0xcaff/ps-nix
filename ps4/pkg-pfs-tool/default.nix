{
  flake-utils,
  nixpkgs,
  ...
}:
let
  supported-systems = with flake-utils.lib.system; [
    x86_64-linux
    aarch64-darwin
    aarch64-linux
  ];
in
flake-utils.lib.eachSystem supported-systems (
  system:
  let
    pkgs = import nixpkgs { inherit system; };
    # pkg_pfs_tool uses the 2.x RSA API and requires AES-CMAC support.
    mbedtls = pkgs.mbedtls_2.overrideAttrs (old: {
      postConfigure =
        (old.postConfigure or "")
        + ''
          perl scripts/config.pl set MBEDTLS_CMAC_C
        '';
    });
  in
  {
    packages.pkg-pfs-tool = pkgs.stdenv.mkDerivation {
      pname = "pkg-pfs-tool";
      version = "1.8.2-unstable-2023-09-08";

      src = pkgs.fetchFromGitHub {
        owner = "flatz";
        repo = "pkg_pfs_tool";
        rev = "4e74afa98b0f57b2b50a2182c1ef89905dc040a7";
        hash = "sha256-aUl260+kZzB8uSaIqoNlFfEj46w+2a21LmPXwB+aRv4=";
      };

      nativeBuildInputs = [ pkgs.cmake ];
      buildInputs = [
        mbedtls
        pkgs.uthash
        pkgs.zlib
      ];

      patches = [ ./config-file.patch ];

      postPatch = ''
        # Use nixpkgs' headers and libraries instead of bundled prebuilt copies.
        rm -r thirdparty
        substituteInPlace cmake/FindMBEDTLS.cmake cmake/FindUTHASH.cmake \
          --replace-fail ' NO_DEFAULT_PATH' ""

        # Let the Nix toolchain choose portable architecture flags.
        substituteInPlace CMakeLists.txt \
          --replace-fail 'add_compile_options(-masm=intel -march=native)' ""

        substituteInPlace src/main.c \
          --replace-fail '@configFile@' "$out/share/pkg-pfs-tool/config.ini"
      '';

      installPhase = ''
        runHook preInstall
        install -Dm755 pkg_pfs_tool "$out/bin/pkg_pfs_tool"
        install -Dm644 ../config.ini "$out/share/pkg-pfs-tool/config.ini"
        runHook postInstall
      '';

      meta = {
        description = "PKG/PFS unpacker for PS4";
        homepage = "https://github.com/flatz/pkg_pfs_tool";
        mainProgram = "pkg_pfs_tool";
        platforms = supported-systems;
      };
    };
  }
)
