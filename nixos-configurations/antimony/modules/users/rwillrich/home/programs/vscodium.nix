{ pkgs, ... }: {
  programs.vscodium = {
    enable = true;

    profiles.default = {
      enableUpdateCheck = false;
      enableExtensionUpdateCheck = false;

      userSettings = {
        "chat.agent.enabled" = false;
        "update.mode" = "none";
        "workbench.startupEditor" = "none";
        "editor.detectIndentation" = false;
        "editor.fontFamily" = "'FiraCode Nerd Font', 'Droid Sans Mono', monospace";
        "editor.tabSize" = 2;
        "editor.renderWhitespace" = "all";
        "editor.rulers" = [ { "column" = 80; } ];
        "explorer.fileNesting.enabled" = true;
        "explorer.fileNesting.patterns" = {
          "devenv.nix" = "devenv.yaml, devenv.lock";
        };
        "extensions.autoUpdate" = "off";
        "extensions.autoCheckUpdates" = false;
        "files.insertFinalNewline" = true;
        "files.trimFinalNewlines" = true;
        "files.trimTrailingWhitespace" = true;
        "redhat.telemetry.enabled" = false;
        "references.preferredLocation" = "view";
        "telemetry.feedback.enabled" = false;
        "terminal.integrated.initialHint" = false;
        "window.newWindowDimensions" = "maximized";
        "window.restoreWindows" = "none";
        "workbench.editor.tabSizing" = "shrink";
        "workbench.settings.alwaysShowAdvancedSettings" = true;
      };

      extensions = with pkgs.nix-vscode-extensions.open-vsx; [
        editorconfig.editorconfig
        jnoortheen.nix-ide
        redhat.vscode-yaml
        tamasfe.even-better-toml
      ];
    };
  };
}
