{
  den.aspects.dev.languages.fish = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        fish-lsp
      ];
      programs.zed-editor.extensions = ["fish"];
    };
  };
}
