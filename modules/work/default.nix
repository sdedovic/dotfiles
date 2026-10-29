{pkgs, ...}: {
  imports = [
    ../desktop
  ];

  home.packages = with pkgs; [
    # redis
    valkey

    # kafka
    kaf

    # postgres
    (go-migrate.overrideAttrs (oldAttrs: {
      # only need pg support smaller bin this way
      tags = ["postgres"];
    }))

    temporal
    opentelemetry-collector
    codex
    opencode
    claude-code

    # infra
    doctl
    terraform
    supabase-cli
    tailscale
    circleci-cli
    gh
    awscli2
    # aws-sam-cli
    steampipe
    scorecard

    # misc
    yamlfmt
    graphviz
    ttyplot
    uutils-coreutils
    python-kacl
    yq-go
  ];
}
