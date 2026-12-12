{ pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce = {
    enable = true;
    enableScreensaver = true;
  };

  # Let systemd-logind handle the VM's ACPI power button. This makes a
  # virt-manager or libvirt shutdown request power off the guest even while
  # the XFCE session is active.
  services.logind.settings.Login.HandlePowerKey = "poweroff";

  # Leave document/media viewers out of this purpose-specific VM.
  # Mousepad is retained for local notes that contain no secrets.
  environment.xfce.excludePackages = with pkgs; [
    parole
    ristretto
    xfce4-taskmanager
  ];
}
