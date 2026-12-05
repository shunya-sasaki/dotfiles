{ pkgs }:

with pkgs; [
  dotnet-sdk_10
  gcc
  lldb
  mdbook
  rustlings
  mdbook-mermaid
  mise
  rustup
  tex-fmt
  uv
  vscode-extensions.vadimcn.vscode-lldb
]
