# QEMU/KVM guest configuration
# Enables QEMU guest agent, SPICE, and VirtIO drivers for optimal VM performance
{ config, pkgs, lib, ... }:
{
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  # VirtIO drivers are built into the NixOS kernel by default
  boot.initrd.availableKernelModules = [
    "virtio_pci"
    "virtio_blk"
    "virtio_scsi"
    "virtio_net"
    "virtio_balloon"
    "virtio_console"
    "9p"
    "9pnet_virtio"
  ];
}
