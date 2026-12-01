{
  den.aspects.noctalia-greeter.nixos = {
    pkgs,
    user,
    ...
  }: {
    security.pam.services.greetd.oo7.enable = true;
    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = ["${user.name}"];
      settings.cursorTheme = {
        package = pkgs.phinger-cursors;
        name = "phinger-cursors-light";
      };
    };
    services.greetd.settings.initial_session = {
      command = "start-umbriel";
      user = "psoewish";
    };
  };
}
