{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.warp.dev/terminal/entry/yaml-workflows/
  git_undo_commits = {
    name = "Undo the last commits";
    command = "git reset --soft HEAD~{{num_commits}}";
    arguments = [
      {
        name = "num_commits";
        default_value = "1";
        description = "Number of commits to undo";
      }
    ];
    tags = [
      "git"
    ];
    description = "Undo commits while keeping the changes staged.";
  };
}
