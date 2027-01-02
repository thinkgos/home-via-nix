{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 日历
  # https://docs.noctalia.dev/noctalia/services/calendar/
  programs.noctalia.settings.calendar = {
    enabled = true;
    dedupe_events = false;
    dedupe_ignore_patterns = [ ];
    refresh_minutes = 15;
    event_date_format = "%A %e %B";
    event_time_format = "%H:%M";
    reminders = {
      enabled = true;
      use_event_reminders = true;
      default_lead_minutes = 10;
      all_day_digest_time = "09:00";
    };
    account.local_vdir = {
      type = "vdir";
      name = "个人日程";
      # color = ""
      calendars = [ ];
      # provider = "custom";
      # server_url = "";
      # username = ""
      # credential_source = ""
      # password_file = ""
      # client_cert_file = ""
      # client_key_file = ""
      path = "${config.xdg.dataHome}/calendars";
    };
  };

  home.activation.create-calendars-if-not-exists = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p ${config.xdg.dataHome}/calendars
  '';
}
