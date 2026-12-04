{pkgs, inputs, ...}: {
  home.packages = with pkgs; [
    kubectl
    kubectx
    stern
    sops
    # argocd
    kubecolor
    kubernetes-helm
    helm-docs
    # Pinned to 2.14.0 via nixpkgs-hadolint input (2.15.1 fails to build
    # against GHC 9.12.4: `time >=1.12.2 && <1.14` unsatisfiable)
    inputs.nixpkgs-hadolint.legacyPackages.${pkgs.stdenv.hostPlatform.system}.hadolint
    trivy
    # fblog
    # bunyan-rs
    # pino-pretty
    # jsonlog
  ];

  programs.zsh.initContent = ''
    source <(kubectl completion zsh)
  '';
}
