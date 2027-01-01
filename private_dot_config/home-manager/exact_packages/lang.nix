{ pkgs }:

with pkgs; [
  cmake
  dotnet-sdk_10
  gcc
  glibtool
  lldb
  mdbook
  mdbook-mermaid
  mise
  rustup
  tex-fmt
  uv
  vscode-extensions.vadimcn.vscode-lldb
]
