{
  den.aspects.dev.languages.python = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        tombi
      ];
      programs.zed-editor.extensions = ["toml"];
    };
  };
}
