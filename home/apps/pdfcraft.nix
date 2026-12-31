{pkgs, ...}: {
  # PDFs bearbeiten: kommentieren, Formulare, zusammenfügen, teilen, OCR.
  # Standard-PDF-Betrachter bleibt sioyek (siehe sioyek.nix).
  home.packages = [pkgs.pdfcraft];
}
