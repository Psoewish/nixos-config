{
  den.aspects.dev.languages.lua = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        lua-language-server
      ];
      programs.zed-editor.extensions = ["lua"];
    };
  };
}
