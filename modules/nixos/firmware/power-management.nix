{
  services.tlp = {
    enable = true;
    pd.enable = true;
  };

  systemd.sleep.settings.Sleep = {
    AllowSuspend = true;
    AllowHibernation = true;
    AllowSuspendThenHibernate = true;
    AllowHybridSleep = false;
    HibernateDelaySec = "60min";
    HibernateOnACPower = false;
  };

  services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
}
