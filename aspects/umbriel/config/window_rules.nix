{
  den.aspects.umbriel.window_rules = {
    homeManager.programs.umbriel.settings.window_rule = [
      {
        blur = true;
        blur_optimized = true;
      }
      {
        match.app_id = ["^sone$" "^discord$"];
        default_output = "DP-2";
      }
      {
        match.app_id = "^steam_app_.*$";
        default_output = "DP-1";
        default_workspace = 2;
        vrr = "always";
        tearing = true;
      }
      {
        match.app_id = "^dev.noctalia.Noctalia$";
        default_floating = true;
      }
    ];
  };
}
