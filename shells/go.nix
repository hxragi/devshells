{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    go
    gopls
    gotools
    gofumpt
    golangci-lint
    golangci-lint-langserver
  ];
}
