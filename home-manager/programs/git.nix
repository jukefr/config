{ ... }:

{
  programs.git = {
    enable = true;
    userName = "kate";
    userEmail = "kate@juke.fr";
    extraConfig = {
      core = {
        editor = "hx";
        excludesFile = "~/.gitignore";
      };
      pull = {
        rebase = false;
      };
      safe = {
        directory = "*";
      };
    };
  };
}
