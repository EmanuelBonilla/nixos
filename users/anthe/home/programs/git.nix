{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "EmanuelBonilla";
        email = "eldiegoemanuel@gmail.com";
      };
      init.defaultBranch = "main";
      safe = {
        directory = "*";
      };
    };
  };
}
