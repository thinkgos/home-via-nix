{
  config,
  lib,
  pkgs,
  ...
}:
{
  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ../secrets/secrets.yml;

    secrets = {
      ai_mimo_api_key = { };
      ai_mimo_tp_api_key = { };
      ai_deepseek_api_key = { };
      ai_openrouter_api_key = { };
      ai_nvidia_api_key = { };
      ai_custom_api_key = { };
    };
  };
}
