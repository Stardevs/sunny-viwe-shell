# Programming language runtimes
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    # Python
    python3

    # Node.js
    nodejs

    # Go
    go

    # Rust (via rustup for flexibility)
    rustup

    # Build essentials
    gcc
    clang
    cmake
    pkg-config
  ];
}
