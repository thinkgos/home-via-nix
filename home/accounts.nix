{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 账户
  accounts = {
    email = {
      accounts = {
        # primary account
        "thinkgo@aliyun.com" = {
          enable = true;
          primary = true;
          realName = "thinkgo";
          userName = "thinkgo@aliyun.com";
          address = "thinkgo@aliyun.com";
          flavor = "plain";
          imap = {
            authentication = "login";
            host = "imap.aliyun.com";
            port = 993;
            tls = {
              enable = true;
              useStartTls = false;
            };
          };
          smtp = {
            authentication = "login";
            host = "smtp.aliyun.com";
            port = 465;
            tls = {
              enable = true;
              useStartTls = false;
            };
          };
          thunderbird = {
            enable = true;
            profiles = [ "default" ];
          };
        };
        # secondary account
        "thinkgo510@gmail.com" = {
          enable = true;
          primary = false;
          realName = "thinkgo";
          userName = "thinkgo510@gmail.com";
          address = "thinkgo510@gmail.com";
          flavor = "gmail.com";
          imap = {
            # authentication = "oauth2";
            host = "imap.gmail.com";
            port = 993;
            tls = {
              enable = true;
              useStartTls = false;
            };
          };
          smtp = {
            # authentication = "oauth2";
            host = "smtp.gmail.com";
            port = 465;
            tls = {
              enable = true;
              useStartTls = false;
            };
          };
          thunderbird = {
            enable = true;
            profiles = [ "default" ];
          };
        };

        # work account
        "jianggb@miligc.com" = {
          enable = true;
          primary = false;
          realName = "jianggb";
          userName = "jianggb@miligc.com";
          address = "jianggb@miligc.com";
          flavor = "plain";
          imap = {
            authentication = "clear";
            host = "pop.miligc.com";
            port = 110;
            tls.enable = false;
          };
          smtp = {
            authentication = "cram_md5";
            host = "smtp.miligc.com";
            port = 25;
            tls.enable = false;
          };
          thunderbird = {
            enable = true;
            profiles = [ "default" ];
            settings = id: {
              "mail.server.server_${id}.directory-rel" = "[ProfD]Mail/pop.miligc.com";
              "mail.server.server_${id}.type" = "pop3";
            };
          };
        };
      };
    };
  };
}
