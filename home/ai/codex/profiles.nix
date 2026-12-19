{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://mimo.mi.com/docs/zh-CN/tokenplan/integration/codex-configuration
  mimo = {
    model_provider = "mimo";
    model = "mimo-v2.6-pro";
    model_reasoning_effort = "high";
    model_context_window = 1048576;
    model_reasoning_summary = "none";
    model_catalog_json = "model-catalog/mimo.json";
  };
  mimo-tp = {
    model_provider = "mimo-tp";
    model = "mimo-v2.6-pro";
    model_reasoning_effort = "high";
    model_context_window = 1048576;
    model_reasoning_summary = "none";
    model_catalog_json = "model-catalog/mimo.json";
  };
  # https://api-docs.deepseek.com/zh-cn/quick_start/agent_integrations/codex
  deepseek = {
    model_provider = "deepseek";
    model = "deepseek-flash";
    model_reasoning_effort = "high";
    model_context_window = 1048576;
    model_reasoning_summary = "none";
    model_catalog_json = "model-catalog/deepseek.json";
    show_raw_agent_reasoning = true;
  };
  custom-wb = {
    model_provider = "custom-wb";
    model = "cn:deepseek-v4.1-flash";
    model_reasoning_effort = "high";
    model_context_window = 1048576;
    model_reasoning_summary = "none";
    model_catalog_json = "model-catalog/custom-wb.json";
    show_raw_agent_reasoning = true;
  };
  custom-trae = {
    model_provider = "custom-trae";
    model = "deepseek-v4.1-flash";
    model_reasoning_effort = "high";
    model_context_window = 1048576;
    model_reasoning_summary = "none";
    model_catalog_json = "model-catalog/custom-trae.json";
    show_raw_agent_reasoning = true;
  };
}
