{
  config,
  pkgs,
  utils,
  ...
}:
let
  gpu = "/dev/dri/nvidia-card";
  gpuUnit = "${utils.escapeSystemdPath gpu}.device";
in
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/desktop.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "desktop-vm";
  networking.networkmanager.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";

  services.qemuGuest.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    # GTX 1070: Pascal is unsupported by newer drivers and by the open kernel module
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false;
    modesetting.enable = true;
  };

  # Ignore the Proxmox virtual display; AQ_DRM_DEVICES can't take PCI paths because it splits on colons
  services.udev.extraRules = ''
    SUBSYSTEM=="drm", KERNEL=="card*", SUBSYSTEMS=="pci", ATTRS{vendor}=="0x10de", SYMLINK+="dri/nvidia-card", TAG+="systemd"
  '';
  environment.sessionVariables.AQ_DRM_DEVICES = gpu;

  # CUDA 13 dropped Pascal, which NVENC streaming on the GTX 1070 needs
  services.sunshine.package = pkgs.sunshine.override {
    cudaSupport = true;
    cudaPackages = pkgs.cudaPackages_12;
  };
  # The web UI rejects changes from any address but localhost by default
  services.sunshine.settings.csrf_allowed_origins = "https://10.128.20.44";

  # Sunshine needs a running session, and nobody is at the machine to log in
  services.greetd.settings.initial_session = {
    command = "start-hyprland";
    user = "reid";
  };
  # Autologin otherwise beats the NVIDIA driver and Hyprland aborts
  systemd.services.greetd = {
    wants = [ gpuUnit ];
    after = [ gpuUnit ];
  };

  users.users.reid = {
    isNormalUser = true;
    description = "Reid Mason";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBNAoorPgg6dNFevVwEIqQpN8qjaLRIz9MAiE+8UhPYH9i53cU30b9XR5BgJYKAfeNB0XiQdWEBcnrl+0WjPNHmaUc0gd2DFHZE6MQRGyRaAOEsoFE900kryFerhRb5EKEw=="
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDgPliRySp1AulAYaB3/Nz1fZEmc8WNDTu1cxuqa/e6yYk1e/LYI7i7UHwzn4JxgZhA26X8GMhXBFw7Nrv7vgcyeDoTl0nZogqbzWiWpe0ETJkGaF19jiBjDWQbIXFNxNmy1ZCeIzZ+QSn5G2Z4mTF7ePbWqcmA9NDFzX8nRGa9mRBnjbg2XIobClN05XLQa7YuaaLL77NmTYLMqKhP5VGrUTYCyNGAZhNKaa6GPVX+I9C8X9uNUyvMG2YVrc3QJzLZ7u85xdKXnyxizJxEIrABMYXLhmBHGoGAHQTt2fk6VscS0ZQedCHweT34hhuD4+sY5GYZES4bXICzpFfAWqSXn0uXoOSRgRKDe7ZfWYsMDxxfmCFCVwPmNnwOJRYn3bDAPcMiFrTTMTfefyOh2MpkWFVGWeHXxA5gkq0QmcySLHNG9ucZedKOLETtccHOb7i8UIJ6+uk0ZfWGtpyW/iOl54AtB457A9AJ8OjVB2O9w9pvQE1+AuHenZFOKvvJ6Ok="
    ];
  };

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = false;
  };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;

  environment.systemPackages = with pkgs; [
    git
    home-manager
    just
  ];

  system.stateVersion = "26.11";
}
