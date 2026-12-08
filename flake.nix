{
  nixConfig = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # Pinned to the last nixpkgs with r2modman 3.2.20 (3.2.21 breaks mod downloads).
    # Remove once nixpkgs ships a fixed r2modman.
    nixpkgs-r2modman.url = "github:nixos/nixpkgs/9bd680800a284b524d3a5829ba8d9cde3a1da1cd";
    # Pinned to hadolint 2.14.0 — 2.15.1 fails to build against GHC 9.12.4
    # (`time >=1.12.2 && <1.14` unsatisfiable). Remove once nixpkgs fixes hadolint.
    nixpkgs-hadolint.url = "github:nixos/nixpkgs/55ba7f49ef2962b42cbd126522b7df5f95037679";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim/main";
      # url = "github:nix-community/nixvim/26.";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    niri-nix = {
      url = "git+https://codeberg.org/BANanaD3V/niri-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ryoku = {
      url = "github:Ryoku-dev/Ryoku-on-NixOS";
      # No nixpkgs follows: Ryoku pins its own package set on purpose.
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
      # inputs.nixpkgs.follows = "nixpkgs";  # cache miss if followed
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      # inputs.nixpkgs.follows = "nixpkgs";  # cache miss if followed
    };
    wayscriber = {
      # Pinned to 90b26de — later commit c132054 has a failing test
      # (frozen_v1_client_fails_closed_for_nonempty_v2_request_but_keeps_empty_signal)
      # url = "github:devmobasa/wayscriber";
      url = "github:devmobasa/wayscriber/90b26de11314e66b538d8f9078e42a8b3e6287c3";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    llm-agents.url = "github:numtide/llm-agents.nix";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dbflux.url = "github:0xErwin1/dbflux";
    hunk = {
      url = "github:modem-dev/hunk";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Native GTK4 Hearthstone launcher (installs/runs the Linux Unity client).
    # Opt-in per host — currently only mainPC.
    hearthstone-linux-gui = {
      url = "github:DawnMagnet/hearthstone-linux-gui";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # herdr-gpui = {
    #   url = "github:penso/herdr-gpui";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
