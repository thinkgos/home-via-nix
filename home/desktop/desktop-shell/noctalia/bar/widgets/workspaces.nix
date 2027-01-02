{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/bar/widgets/workspaces/
  programs.noctalia.settings.widget.workspaces = {
    monitors = [ ];
    colorize_icons = false;
    style = "regular";
    show_labels = true;
    show_icons = true;
    separator = "";
    separator_color = "on_surface";
    label_source = "id";
    max_label_chars = 2;
    pill_scale = 0.8;
    active_pill_size = 1.8;
    inactive_pill_size = 0.8;
    focused_color = "primary";
    occupied_color = "secondary";
    empty_color = "secondary";
    urgent_color = "error";
    change_color_on_hover = true;
    focused_output_only = true;
    labels_only_when_occupied = false;
    hide_when_empty = false;
    show_tooltip = true;
  };
}
