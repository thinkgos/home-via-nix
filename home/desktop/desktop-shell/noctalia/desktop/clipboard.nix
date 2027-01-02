{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/clipboard/
  programs.noctalia.settings.shell = {
    clipboard_enabled = true;
    clipboard_keep_from_closed_apps = true;
    clipboard_history_max_entries = 100;
    clipboard_confirm_clear_history = true;
    clipboard_auto_paste = "auto";
    clipboard_image_action_command = "";
  };
}
