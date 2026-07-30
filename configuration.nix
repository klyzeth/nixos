# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Hyprland setup
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Graphics & Steam
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };






 
 
  # Polkit & Keyring for session management
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true; 

  # Bootloader & Kernel
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Services
  services.ollama.enable = true;

  
# Environment Variables
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    GTK_THEME = "Adwaita:dark";
    XDG_DATA_DIRS = [
      "/var/lib/flatpak/exports/share"
      "\${HOME}/.local/share/flatpak/exports/share"
    ];
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Flakes & Experimental Features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Time zone and Locale settings
  time.timeZone = "Asia/Karachi";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ur_PK";
    LC_IDENTIFICATION = "ur_PK";
    LC_MEASUREMENT = "ur_PK";
    LC_MONETARY = "ur_PK";
    LC_NAME = "ur_PK";
    LC_NUMERIC = "ur_PK";
    LC_PAPER = "ur_PK";
    LC_TELEPHONE = "ur_PK";
    LC_TIME = "ur_PK";
  };

  # X11 & Display Manager (SDDM + Plasma 6)
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = false;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };


  # Enable the Flatpak service
  services.flatpak.enable = true;

  # Optional: Enable XDG Desktop Portals (recommended for sandboxing, file pickers, and themes)
xdg.portal = {
  enable = true;
  extraPortals = [
    pkgs.kdePackages.xdg-desktop-portal-kde
    pkgs.xdg-desktop-portal-gtk
  ];
  config = {
    common = {
      default = [ "kde" ];
    };
  };
};


  

 
  services.desktopManager.gnome.enable = true;

  # Printing
  services.printing.enable = true;

  # Audio (Pipewire)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Shell
  programs.zsh.enable = true;

  # User Configuration
  users.users."nose" = {
    isNormalUser = true;
    description = "nose";
    extraGroups = [ "networkmanager" "wheel" "adbusers" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # Firefox
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;





  fonts.packages = with pkgs; [
  maple-mono.NF          # Maple Mono with Nerd Font icons and ligatures
  # maple-mono.truetype  # Standard ligature TTF version without Nerd Font icons
  ];


  # System Packages
  environment.systemPackages = with pkgs; [
    vim
    git
    bluez
    fastfetch
    curl
    discord
    spotify
    wlogout
    steam
    blueman
    zsh
    kitty
    unzip
    waybar
    rofi
    swaynotificationcenter
    hyprshot
    awww
    gnome-extension-manager
    eww
    swayosd
    pywal16
    android-tools
    waypaper
    efibootmgr
    protonup-qt
    nautilus
    localsend
    hydralauncher 
    evolution
    motrix
    neovim
    python3
    wirelesstools
    sassc
    playerctl
    obsidian 
    vscode
    pcsx2
    ppsspp
    nmap
    gnome-tweaks
    transmission_4-qt
    wifite2
    gparted
    aircrack-ng
  ];

  system.stateVersion = "26.05";
}
