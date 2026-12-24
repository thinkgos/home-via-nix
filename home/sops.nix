{
  config,
  lib,
  pkgs,
  ...
}:
{
  #! 加密用
  # mkdir -p ~/.config/sops/age
  # 生成密钥: age-keygen -o ~/.config/sops/age/keys.txt
  # 获取公钥: age-keygen -y ~/.config/sops/age/keys.txt
  # 编辑: sops secrets/secrets.yaml
  # 更新密文: sops updatekeys secrets/secrets.yaml
  home.packages = with pkgs; [
    age
    sops
  ];

  # https://github.com/getsops/sops
  # https://getsops.io/docs/
  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ../secrets/secrets.yml;

    secrets = {
      # secrets."ssh/id_ed25519" = {
      #   path = "${config.home.homeDirectory}/.ssh/id_ed25519";
      #   mode = "0600";
      # };

      ai_mimo_api_key = { };
      ai_mimo_tp_api_key = { };
      ai_deepseek_api_key = { };
      ai_openrouter_api_key = { };
      ai_nvidia_api_key = { };
      ai_custom_api_key = { };
    };
  };
}
