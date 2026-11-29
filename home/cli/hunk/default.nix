# Hunk — terminal diff viewer
# https://github.com/modem-dev/hunk/blob/main/nix/README.md
{ inputs, ... }: {
  imports = [ inputs.hunk.homeManagerModules.default ];

  programs.hunk = {
    enable = true;
    settings = {
      theme = "terminal";
      mode = "split";
      line_numbers = true;
      tab_width = 4;
      agent_notes = true;
    };
  };
}
