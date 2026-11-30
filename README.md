# ps-nix

a collection of unofficial Playstation toolchains packaged in nix. Currently includes

* https://github.com/OpenOrbis/OpenOrbis-PS4-Toolchain
* https://github.com/ps2dev/ps2dev
* https://github.com/flatz/pkg_pfs_tool

## getting started

```
nix develop github:0xcaff/ps-nix#ps2dev
nix develop --impure github:0xcaff/ps-nix#ps4
```

### pkg-pfs-tool

```
nix run github:0xcaff/ps-nix#pkg-pfs-tool -- --help
```

The tool reads the configuration specified by `PKG_PFS_TOOL_CONFIG`, then
`config.ini` in the current directory, falling back to the bundled template.
To supply your own keys, copy the template to a writable location and edit it:

```
nix build github:0xcaff/ps-nix#pkg-pfs-tool
cp result/share/pkg-pfs-tool/config.ini ./config.ini
```

Set `PKG_PFS_TOOL_CONFIG` to use a configuration file elsewhere.

## why nix

these toolchains are both fragile and complex. building from source breaks with
the passage of time. upstream build definitions are not well specified. nix
allows for specifying builds in a reproducible way by locking every version
of every program in the build environment.

the hope is these toolchains will compile until the heat death of the universe
or at least the next 10 years.

## what works

i haven't really tried using these toolchains deeply yet. they're pinned to tip
of main versions. they probably only work on x86_64-linux (maybe arm linux too).
