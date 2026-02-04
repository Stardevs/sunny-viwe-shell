# Apple Virtualization.framework guest configuration (aarch64-linux)
# Enables Rosetta 2 translation and VirtioFS for Apple Silicon Macs
{ config, pkgs, lib, ... }:
{
  # Rosetta 2 translation layer for running x86_64 binaries
  # Requires macOS host with Rosetta enabled
  boot.binfmt.registrations.rosetta = {
    interpreter = "/run/rosetta/rosetta";
    fixBinary = true;
    wrapInterpreterInShell = false;
    matchCredentials = true;
    magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
    mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
  };

  # Mount Rosetta runtime from the host (if available)
  fileSystems."/run/rosetta" = {
    device = "rosetta";
    fsType = "virtiofs";
    options = [ "ro" ];
  };

  # VirtioFS shared directories from host
  # fileSystems."/mnt/shared" = {
  #   device = "share";
  #   fsType = "virtiofs";
  # };

  # Virtio modules for Apple Virtualization.framework
  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_net"
    "virtio_balloon"
    "virtio_console"
    "virtiofs"
  ];
}
