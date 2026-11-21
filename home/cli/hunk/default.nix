# Hunk — terminal diff viewer
# https://github.com/modem-dev/hunk/blob/main/nix/README.md
{ inputs, ... }: {
  imports = [ inputs.hunk.homeManagerModules.default ];

  programs.hunk.enable = true;
}
