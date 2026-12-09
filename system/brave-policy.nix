{...}: {
  environment.etc."brave/policies/managed/policy.json".text = builtins.toJSON {
    # --- Brave-Extras aus ---
    BraveRewardsDisabled = true;
    BraveWalletDisabled = true;
    BraveVPNDisabled = true;
    BraveAIChatEnabled = false; # Leo
    BraveNewsDisabled = true;
    BraveTalkDisabled = true;
    BraveSpeedreaderEnabled = false;
    TorDisabled = true;

    # --- Telemetrie aus ---
    BraveP3AEnabled = false;
    BraveStatsPingEnabled = false;
    BraveWebDiscoveryEnabled = false;
    MetricsReportingEnabled = false;

    # --- Allgemein ---
    QuicAllowed = false; # HTTP/3 aus: hängt über NordLynx (VPN-MTU), z. B. bei Google
    BrowserSignin = 0; # no google in Browser
    SpellcheckEnabled = true;
    SpellcheckLanguage = ["de-AT" "en-US"];

    # --- Suchmaschine: DuckDuckGo ---
    DefaultSearchProviderEnabled = true;
    DefaultSearchProviderName = "DuckDuckGo";
    DefaultSearchProviderKeyword = "ddg";
    DefaultSearchProviderSearchURL = "https://duckduckgo.com/?q={searchTerms}";
    DefaultSearchProviderSuggestURL = "https://duckduckgo.com/ac/?q={searchTerms}&type=list";
    DefaultSearchProviderIconURL = "https://duckduckgo.com/favicon.ico";

    # --- Neuer Tab: DuckDuckGo statt brave://newtab (dort läuft Vimium nicht) ---
    NewTabPageLocation = "https://duckduckgo.com/";

    # no Brave PW-Manager
    PasswordManagerEnabled = false;

    # --- Erweiterungen erzwingen (optional, sobald du die IDs hast) ---
    # ExtensionInstallForcelist = [
    #   "EXT_ID_1;https://clients2.google.com/service/update2/crx"
    # ];
  };
}
