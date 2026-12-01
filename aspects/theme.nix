let
  defaultFonts = {
    serif = ["Inter"];
    sansSerif = ["Inter"];
    monospace = ["Maple Mono NF CN"];
    emoji = ["Noto Color Emoji"];
  };
in {
  den.aspects.theme = {
    nixos = {
      pkgs,
      inputs',
      ...
    }: {
      fonts = {
        packages = with pkgs; [
          inter
          maple-mono.NF-CN
          noto-fonts-color-emoji
          inputs'.sf-fonts.packages.default
        ];
        fontconfig = {
          enable = true;
          inherit defaultFonts;
        };
      };
    };

    homeManager = {pkgs, ...}: {
      home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        package = pkgs.phinger-cursors;
        name = "phinger-cursors-light";
        size = 24;
      };

      fonts.fontconfig = {
        inherit defaultFonts;
      };
    };
  };
}
