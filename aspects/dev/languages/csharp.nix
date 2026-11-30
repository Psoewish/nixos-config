{
  den.aspects.dev.languages.csharp = {
    homeManager = {pkgs, ...}: {
      home.packages = with pkgs; [
        csharp-ls
      ];
      programs.zed-editor.extensions = ["csharp"];
    };
  };
}
