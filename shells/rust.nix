{ pkgs }:

let
  toolchain = pkgs.rust-bin.stable.latest.default.override {
    extensions = [
      "rust-src"
      "rust-analyzer"
      "clippy"
      "rustfmt"
    ];
  };
in
pkgs.mkShell {
  packages = [
    toolchain
    pkgs.pkg-config
  ];
}
