{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 外部浏览器需要系统 glibc, 启动 Chrome 前移除 Thunderbird 继承的 Nix 库路径
  xdg.desktopEntries = {
    google-chrome = {
      name = "Google Chrome";
      genericName = "Web Browser";
      comment = "Access the Internet";
      exec = "/usr/bin/env -u LD_LIBRARY_PATH /usr/bin/google-chrome-stable %U";
      icon = "google-chrome";
      type = "Application";
      startupNotify = true;
      terminal = false;
      categories = [
        "Network"
        "WebBrowser"
      ];
      settings.StartupWMClass = "google-chrome";
      mimeType = [
        "application/pdf"
        "application/rdf+xml"
        "application/rss+xml"
        "application/xhtml+xml"
        "application/xhtml_xml"
        "application/xml"
        "image/gif"
        "image/jpeg"
        "image/png"
        "image/webp"
        "text/html"
        "text/xml"
        "x-scheme-handler/http"
        "x-scheme-handler/https"
        "x-scheme-handler/google-chrome"
      ];
    };
  };
}
