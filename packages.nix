# This file manages installed packages

{ pkgs, ... }:

{
  nixpkgs.config = {
    allowUnfree = true;

    packageOverrides = pkgs: {};
  };

  environment.systemPackages = with pkgs; [
    discord-canary
    kitty
    pear-desktop
    gimp
    btop
    kdePackages.dolphin
    kdePackages.kcalc
    rofi
    capitaine-cursors
    helix
    davinci-resolve
    lldb
    gcc
    multiviewer-for-f1
    (ffmpeg-full.override { withUnfree = true; })
    protonup-qt
    wineWow64Packages.stable
    winetricks
    protontricks
    razergenie
    (blender.override { cudaSupport = true; })
    usbutils
    heroic
    prismlauncher
    libreoffice
    unzip
    wget
    mpv

    capitaine-cursors
    gnome-themes-extra
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];
}
