# devshells

reusable Nix `devShells` and templates.

## standard project (`.envrc` only)

```sh
use flake github:hxragi/devshells#rust
```

available shells: `default`, `rust`, `python`, `java`, `go`.

## custom project (extend a base shell)

```sh
nix flake init -t path:/home/hxragi/projects/devshells#custom
```

then edit `flake.nix` (replace `.default.overrideAttrs` with `.rust.overrideAttrs`, etc.).
