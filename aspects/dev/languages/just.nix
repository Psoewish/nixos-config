{
  den.aspects.dev.languages.just = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        just
        just-lsp
      ];
      programs.helix = {
        languages.language = [
          {
            name = "just";
            language-servers = ["just-lsp"];
          }
        ];
      };
      programs.zed-editor = {
        userSettings.languages.Just.language_servers = ["just-lsp"];
        extensions = ["justfile"];
      };
    };
  };
}
