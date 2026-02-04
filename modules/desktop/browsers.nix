# Web browsers
{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    firefox
    chromium
  ];

  programs.firefox = {
    enable = true;
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
    };
  };

  programs.chromium = {
    enable = true;
    extraOpts = {
      "BlockThirdPartyCookies" = true;
      "MetricsReportingEnabled" = false;
      "SpellcheckEnabled" = true;
    };
  };
}
