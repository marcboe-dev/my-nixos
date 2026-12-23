{pkgs, ...}: {
  # Fernwartung: anderen Leuten helfen (ID + Passwort der Gegenseite eingeben).
  # Nur ausgehende Verbindungen, daher keine Firewall-Ports nötig.
  home.packages = [pkgs.rustdesk-flutter];
}
