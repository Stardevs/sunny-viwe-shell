# Linux audit framework
{ config, pkgs, lib, ... }:
{
  security.auditd.enable = true;
  security.audit = {
    enable = true;
    rules = [
      "-a always,exit -F arch=b64 -F euid=0 -S execve -k root-commands"
      "-w /etc/passwd -p wa -k identity"
      "-w /etc/shadow -p wa -k identity"
      "-w /etc/group -p wa -k identity"
      "-w /etc/ssh/sshd_config -p wa -k sshd-config"
    ];
  };
}
