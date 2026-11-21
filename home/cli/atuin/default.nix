{
  config,
  pkgs,
  lib,
  ...
}: {
  programs.atuin = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    # enableFishIntegration = false;
    # systemd user service + socket; needed for [threads] capture
    daemon.enable = true;
    settings = builtins.fromTOML (builtins.readFile ./config.toml);
  };
  # programs.zsh.initContent = ''
  #   eval "$(atuin init zsh)"
  # '';
}
