{
  services.tlp = {
    enable = true;
    pd.enable = true;
  };

  systemd.sleep.settings.Sleep = {
    AllowHybridSleep = false;
    HibernateDelaySec = "60min";
    HibernateOnACPower = false;
  };

  services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
}
