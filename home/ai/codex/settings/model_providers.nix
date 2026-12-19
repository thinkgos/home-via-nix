{ }: {
  mimo = {
    name = "Xiaomi MiMo";
    base_url = "https://api.xiaomimimo.com/v1";
    wire_api = "responses";
    env_key = "AI_MIMO_API_KEY";
  };
  mimo-tp = {
    name = "Xiaomi MiMo Token Plan";
    base_url = "https://token-plan-cn.xiaomimimo.com/v1";
    wire_api = "responses";
    env_key = "AI_MIMO_TP_API_KEY";
  };
  deepseek = {
    name = "DeepSeek";
    base_url = "https://api.deepseek.com";
    wire_api = "responses";
    env_key = "AI_DEEPSEEK_API_KEY";
  };
  custom-wb = {
    name = "Workbuddy Gateway";
    base_url = "http://127.0.0.1:9346/v1";
    wire_api = "responses";
    env_key = "AI_CUSTOM_API_KEY";
  };
  custom-trae = {
    name = "Trae Gateway";
    base_url = "http://127.0.0.1:9345/v1";
    wire_api = "responses";
    env_key = "AI_CUSTOM_API_KEY";
  };
}
