{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/screenshots/
  programs.noctalia.settings.shell.screenshot = {
    # 保存和复制
    save_to_file = true;
    directory = "${config.home.homeDirectory}/Pictures/screenshots";
    filename_pattern = "%Y%m%d%H%M%S";
    append_mode_suffix = false;
    format = "png";
    quality = 90;
    copy_to_clipboard = true;
    delete_clears_clipboard = true;
    pipe_to_command = true;
    pipe_command = "";
    # 区域选择
    freeze_screen = true;
    confirm_region = true;
    remember_last_region = false;
    region_modifier = "none";
    region_border_width = 1.0;
    region_dim_opacity = 0.65;
    show_region_hint = true;
    show_region_dimensions = true;
    show_cursor = false;
    # 注解编辑
    annotate = false;
    skip_annotate_on_copy_save = false;
  };
}
