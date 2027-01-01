{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/bar/widgets/taskbar/
  programs.noctalia.settings.widget.taskbar = {
    colorize_icons = false;
    pinned = [ ];
    pinned_opacity = 0.5;
    show_running = true;
    group_by_workspace = false;
    show_all_outputs = false;
    hidden_workspaces = [
      "scratch"
      "stash"
    ];
    icon_scale = 1.0;
    prefer_symbolic_icons = false;
    item_spacing = 8;
    show_window_title = false;
    window_title_max_width = 100;
    taskbar_max_width = 8192;
    show_workspace_label = true;
    label_source = "name";
    minimal = false;
    workspace_label_placement = "corner";
    hide_empty_workspaces = true;
    workspace_group_capsule = true;
    workspace_group_content = "icons";
    workspace_group_active_border_color = "primary";
    workspace_group_inactive_border_color = "outline_variant";
    group_single_icon_per_app = true;
    show_active_indicator = true;
    active_indicator_color = "primary";
    active_opacity = 1.0;
    inactive_opacity = 0.85;
    focused_color = "primary";
    occupied_color = "secondary";
    empty_color = "secondary";
    urgent_color = "error";
    focused_output_only = false;
  };
}
