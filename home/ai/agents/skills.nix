{
  config,
  lib,
  pkgs,
  ...
}:
{
  # mattpocock skills
  # https://github.com/mattpocock/skills
  #! 用户调用
  # 针对某项计划或设计进行不懈的讨论, 直到设计树的每个分支都得到解决为止.
  grill-me = "${pkgs.npins-mattpocock-skills}/skills/productivity/grill-me";
  # 将当前的对话内容整理成一份交接文档, 以便另一位agents能够接手继续处理.
  handoff = "${pkgs.npins-mattpocock-skills}/skills/productivity/handoff";
  # 通过多次教学环节向用户传授一项新技能或新概念, 并将当前目录用作具有状态的教学工作区.
  teach = "${pkgs.npins-mattpocock-skills}/skills/productivity/teach";
  # 将一个你无法独自做出的决定, 转化为一份Markdown问卷, 发给那个能帮你做出决定的人, 可以异步填写, 也可以在会议中共同完成.
  # 它会详细询问关于发送事宜(发给谁,需要对方提供什么反馈), 而不是询问具体内容.
  to-questionnaire = "${pkgs.npins-mattpocock-skills}/skills/productivity/to-questionnaire";
  #! 模型调用
  # 就某项计划, 决策或想法对用户进行不遗余力的访谈, 直到设计树的每个分支都得到解决.
  # grill-me, grill-with-docs, triage, wayfinder 和 improve-codebase-architecture 背后可重用的访谈基本单元.
  grilling = "${pkgs.npins-mattpocock-skills}/skills/productivity/grilling";
  # 为代理编写文档: skill, AGENTS.md/CLAUDE.md, 以及代理可通过指针访问的任何文档.
  writing-for-agents = "${pkgs.npins-mattpocock-skills}/skills/productivity/writing-for-agents";

  # worktrunk
  # https://github.com/max-sixty/worktrunk
  worktrunk = "${pkgs.worktrunk}/share/skills/worktrunk/worktrunk";
  wt-switch-create = "${pkgs.worktrunk}/share/skills/worktrunk/wt-switch-create";

  # context7
  # https://github.com/upstash/context7
  context7-cli = "${pkgs.ctx7}//share/skills/ctx7/context7-cli";
  find-docs = "${pkgs.ctx7}//share/skills/ctx7/find-docs";
}
