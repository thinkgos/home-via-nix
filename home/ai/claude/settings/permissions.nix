{ }: {
  # https://code.claude.com/docs/zh-CN/settings-reference#permissions

  disableBypassPermissionsMode = "disable";
  defaultMode = "auto";
  # additionalDirectories = [];
  allow = [
    "Bash(* --version)"
    "Bash(* --help *)"
    "Bash(date *)"
    "Bash(echo *)"
    "Bash(cat *)"
    "Bash(ls *)"
    "Bash(mkdir *)"
    "Bash(wc *)"
    "Bash(head *)"
    "Bash(tail *)"
    "Bash(sort *)"
    "Bash(grep *)"
    "Bash(tr *)"
    "Bash(curl *)"
    "Bash(rtk *)"
    "Bash(codegraph *)"
    "Bash(git add *)"
    "Bash(git status *)"
    "Bash(git log *)"
    "Bash(git diff *)"
    "Bash(git show *)"
    "Bash(git branch *)"
    "Bash(git commit *)"
    "WebSearch"

    # mcp
    # codegraph
    "Plugin:hm:codegraph"
    "mcp__plugin_hm_codegraph__codegraph_explore"
    "mcp__plugin_hm_codegraph__codegraph_search"
    "mcp__plugin_hm_codegraph__codegraph_node"
    "mcp__plugin_hm_codegraph__codegraph_callers"
    "mcp__plugin_hm_codegraph__codegraph_callees"
    "mcp__plugin_hm_codegraph__codegraph_impact"
    "mcp__plugin_hm_codegraph__codegraph_files"
    "mcp__plugin_hm_codegraph__codegraph_status"
  ];
  ask = [
    "Bash(git tag *)"
    "Bash(git push *)"
  ];
  deny = [ ];
}
