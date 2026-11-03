{ ... }:
{
  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        autoFetch = false;
        autoRefresh = false;
      };
    };
  };
}
