{pkgs, ...}: {
  # Einfache Bildbearbeitung (ähnlich Paint.NET).
  # Standard-Bildbetrachter bleibt imv (siehe imv.nix).
  home.packages = [pkgs.pinta];
}
