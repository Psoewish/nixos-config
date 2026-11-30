{
  den.aspects.dev.languages.nix = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [nixd nil alejandra];
      programs.helix = {
        languages.language = [
          {
            name = "nix";
            auto-format = true;
            language-servers = ["nixd" "nil" "scls"];
            formatter.command = "alejandra";
          }
        ];
      };
      programs.zed-editor = {
        userSettings.languages.Nix = {
          formatter.external = {
            command = "alejandra";
            arguments = ["--quiet" "--"];
          };
          language_servers = ["nixd" "nil"];
          extensions = ["nix"];
        };
      };
    };
  };
}
