{
  den.aspects.umbriel.config = {
    homeManager.programs.umbriel.settings = {
      include.files = ["noctalia.toml"];
      general = {
        xwayland_primary_output = "DP-1";
      };
      input = {
        middle_click_paste = false;
        focus = {
          follows_mouse = "sloppy";
          hover_raises = false;
        };
      };
      screencast.disable_dynamic_confirmation = true;
    };
  };
}
