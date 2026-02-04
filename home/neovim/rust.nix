# Rust development tools
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # LSP
    rust-analyzer

    # Formatter (included with rustup, but we install standalone)
    rustfmt
  ];
}
