# Shared system configuration, imported by every host.
#
# Anything in here must be machine-independent: hardware, hostname, boot
# entries and display wiring belong in hosts/<name>/ instead.
{ pkgs, ... }:

{
  imports = [
    ./nix.nix
    ./users.nix
    ./desktop.nix
    ./audio.nix
    ./bluetooth.nix
    ./gaming.nix
    ./input-method.nix
    ./home-manager.nix
  ];

  time.timeZone = "Europe/London";

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };

  # security.pki.caCertificateBlacklist = [ "emSign ECC Root CA - G3" ];

  programs.ssh.startAgent = true;

  # System-level tooling only: things needed to repair or rebuild this machine
  # before (or without) a user session. User-facing apps live in
  # home/framal.nix so they are managed per-user by home-manager.
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    efibootmgr
    wireguard-tools
    proton-vpn
  ];

}
