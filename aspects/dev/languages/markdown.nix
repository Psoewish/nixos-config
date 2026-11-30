{
  den.aspects.dev.languages.markdown = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        marksman
        harper
        mpls
        prettier
      ];
      programs.helix.languages = {
        language = [
          {
            name = "markdown";
            auto-format = true;
            language-servers = ["marksman" "harper-ls" "mpls"];
            formatter = {
              command = "prettier";
              args = ["--parser" "markdown" "--prose-wrap" "never"];
            };
          }
        ];
        language-server = {
          harper-ls = {
            command = "harper-ls";
            args = ["--stdio"];
          };
          mpls = {
            command = "mpls";
            args = ["--theme" "dark" "--enable-wikilinks" "--enable-emoji" "--full-sync"];
          };
        };
      };
      programs.zed-editor = {
        userSettings.languages.Markdown = {
          language_servers = ["marksman" "harper-ls"];
          formatter.external = {
            command = "prettier";
            arguments = ["--parser" "markdown" "prose-wrap" "never"];
          };
        };
        extensions = ["marksman" "harper"];
      };
    };
  };
}
