{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  inputs,
  ...
}:
let
  statuslineScript = pkgs.writeShellScript "claude-code-statusline" ''
    input=$(cat)

    model=$(echo "$input" | ${pkgs.jq}/bin/jq -r '.model.display_name')
    dir=$(echo "$input" | ${pkgs.jq}/bin/jq -r '.workspace.current_dir')
    tokens=$(echo "$input" | ${pkgs.jq}/bin/jq -r '(.context_window.total_input_tokens // 0) + (.context_window.total_output_tokens // 0)')

    if [ "$tokens" -ge 1000 ]; then
      tokens_fmt=$(${pkgs.gawk}/bin/awk -v t="$tokens" 'BEGIN { printf "%.1fk", t/1000 }')
    else
      tokens_fmt="$tokens"
    fi

    printf '\033[2m%s\033[0m in \033[2m%s\033[0m | \033[2m%s tokens\033[0m' \
      "$model" "$(basename "$dir")" "$tokens_fmt"
  '';

  blockClaudeAttribution = pkgs.writeShellScript "block-claude-attribution" ''
    command=$(${pkgs.jq}/bin/jq -r '.tool_input.command // ""')

    if echo "$command" | ${pkgs.gnugrep}/bin/grep -qiE 'co-authored-by:.*(claude|anthropic)|noreply@anthropic\.com|generated with.*claude code'; then
      echo "Blocked: do not add Claude attribution to commits or PR bodies. Remove it and retry." >&2
      exit 2
    fi
  '';

  unslopUi = pkgs.runCommand "unslop-ui" { } ''
    cp -r ${inputs.unslop-ui}/skills/unslop $out
    chmod -R u+w $out
    sed -i 's/^name: unslop$/name: unslop-ui/' $out/SKILL.md
  '';

  impeccableHook = timeout: statusMessage: {
    hooks = [
      {
        type = "command";
        command = "sh ${config.home.homeDirectory}/.claude/skills/impeccable/scripts/impeccable hook";
        inherit timeout statusMessage;
      }
    ];
  };

  mattpocockSkills = inputs.mattpocock-skills;

  mattpocockBuckets = [
    "engineering"
    "productivity"
  ];

  mattpocockSkillNames = lib.concatMap (
    bucket:
    map (name: "${bucket}/${name}") (
      lib.attrNames (
        lib.filterAttrs (_: type: type == "directory") (
          builtins.readDir "${mattpocockSkills}/skills/${bucket}"
        )
      )
    )
  ) mattpocockBuckets;
in
{
  name = "claude-code";
  label = "Claude code";
  groups = [ "terminal" ];
  config = {
    programs.claude-code = {
      enable = true;
      package = pkgs-unstable.claude-code;
      context = ../../../../configs/claude/CLAUDE.md;
      skills = {
        frontend-design = ../../../../configs/claude/skills/frontend-design;
        unslop = ../../../../configs/claude/skills/unslop;
        unslop-ui = unslopUi;
        start-task = ../../../../configs/claude/skills/start-task;
        impeccable = "${inputs.impeccable}/plugin/skills/impeccable";
        shadcn = "${inputs.shadcn-ui}/skills/shadcn";
        web-component-design = "${inputs.wshobson-agents}/plugins/ui-design/skills/web-component-design";
      }
      // lib.listToAttrs (
        map (name: {
          name = builtins.baseNameOf name;
          value = "${mattpocockSkills}/skills/${name}";
        }) mattpocockSkillNames
      );
      settings = {
        model = "sonnet";
        effortLevel = "medium";
        autoMemoryEnabled = false;
        theme = "dark";
        disableWorkflows = true;
        disableRemoteControl = true;
        disableArtifact = true;
        attribution = {
          commit = "";
          pr = "";
        };
        statusLine = {
          type = "command";
          command = "${statuslineScript}";
          padding = 0;
        };
        hooks.SessionStart = [ (impeccableHook 5 "Preparing build session") ];
        hooks.PostToolUse = [
          (impeccableHook 5 "Checking UI changes" // { matcher = "Edit|Write"; })
        ];
        hooks.Stop = [ (impeccableHook 30 "Design deep pass") ];
        hooks.PreToolUse = [
          {
            matcher = "Bash";
            hooks = [
              {
                type = "command";
                command = "${blockClaudeAttribution}";
              }
            ];
          }
        ];
        permissions = {
          deny = [
            "mcp__claude_ai_Google_Drive__*"
            "EnterPlanMode"
            "DesignSync"
            "NotebookEdit"
            "CronCreate"
            "CronList"
            "CronDelete"
            "EnterWorktree"
            "ExitWorktree"
            "PushNotification"
          ];
        };
      };
    };
  };
}
