{
  config,
  lib,
  pkgs,
  ...
}: {
  options.my.virtualisation.enable = lib.mkEnableOption "VMware Workstation als Host für VMs";

  config = lib.mkIf config.my.virtualisation.enable {
    # Bringt App, Kernelmodule (vmmon, vmnet), Netzwerk- und USB-Dienste mit
    virtualisation.vmware.host.enable = true;

    # Workaround: nixpkgs verlangt pro Kernelmodul ein Zertifikat (.ko.cer),
    # das vmware-Paket erzeugt aber keines. kmodigest signiert die Module nach.
    # Entfernen, sobald https://github.com/NixOS/nixpkgs/issues/599366 gefixt ist.
    boot.kernelPackages = pkgs.linuxPackages.extend (_: prev: {
      vmware = prev.vmware.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [pkgs.kmodigest];
        # postFixup: erst nach dem Strippen, sonst geht die Signatur verloren
        postFixup =
          (old.postFixup or "")
          + ''
            for ko in $out/lib/modules/*/misc/*.ko; do
              kmodigest "$ko"
            done
          '';
      });
    });
  };
}
