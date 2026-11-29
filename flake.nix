{
  description = "npc's NixOS Flake";

  # the nixConfig here only affects the flake itself, not the system configuration!
  nixConfig = {
    abort-on-warn = true;
    # extra-substituters will be appended to the default substituters when fetching packages
    extra-substituters = [
      # llm-agents
      "https://cache.numtide.com" # Nix packages for AI coding agents and development tools
      "https://deepseek-harness-nix.cachix.org"
      # my nur packages
      "https://npc-z.cachix.org"
      # plainly-npc-z
      "https://plainly-npc-z.cachix.org"
      # Voice input for Fcitx5
      "https://fcitx5-vinput.cachix.org"
      #
      "http://nixpkgs-update-cache.nixos.org"
    ];
    extra-trusted-public-keys = [
      # llm-agents
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" # Nix packages for AI coding agents and development tools
      # deepseek-harness-nix
      "deepseek-harness-nix.cachix.org-1:5NrkwLN9veNMhiINtU5ZeV4isXFhFsOwn6Ms7J1M+TA="
      # my nur packages
      "npc-z.cachix.org-1:k0E/cLF09sxkG6MNGt9r3ZJCsEMM9/k4UL9O4zXvQ/k="
      # plainly-npc-z
      "plainly-npc-z.cachix.org-1:F7TqG/U7AJfUZ8McMct3VHbxchqKZSF/oSop0pv9/SE="
      # Voice input for Fcitx5
      "fcitx5-vinput.cachix.org-1:XpX3AA6+dDIX4qJhb1QM7sbTwX6/qSlGvW8Z5NK6XdU="
      "nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM="
    ];
  };

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    # Any version of any nixpkgs package
    multiverse.url = "github:fzakaria/nixpkgs-multiverse";
    plainly.url = "github:npc-z/plainly";

    # home-manager，用于管理用户配置
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nix-darwin
    darwin-nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "darwin-nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";

    # 添加 NUR 仓库
    nur.url = "github:nix-community/NUR";
    nur-npc-z = {
      url = "github:npc-z/nur-packages";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      # IMPORTANT: we're using "libgbm" and is only available in unstable so ensure
      # to have it up-to-date or simply don't specify the nixpkgs input
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # Nix packages for AI coding agents and development tools
    llm-agents.url = "github:numtide/llm-agents.nix";
    deepseek-harness.url = "github:moraxyc/deepseek-harness.nix";
    # manage skills
    skills-catalog.url = "path:./agent-skills";

    # hyprland env
    # Community scripts and utilities for Hypr projects
    hyprland-contrib = {
      url = "github:hyprwm/contrib";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # scrollable workspace overview plugin, like niri
    hyprland-scroll-overview = {
      # git+https to avoid GitHub API rate limits when resolving HEAD
      url = "git+https://github.com/yayuuu/hyprland-scroll-overview";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    tix.url = "github:JRMurr/tix";
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions/master";

    # Voice input for Fcitx5
    fcitx5-vinput = {
      url = "github:xifan2333/fcitx5-vinput";
    };
    # 类微信输入法
    wowtype = {
      url = "github:Gloridust/WowType";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    darwin-nixpkgs,
    ...
  } @ inputs: {
    # nixos hosts
    nixosConfigurations = (import ./hosts {inherit inputs nixpkgs;}).nixosConfigurations;

    # darwin hosts
    darwinConfigurations =
      (import ./hosts {
        inputs = inputs;
        nixpkgs = darwin-nixpkgs;
      }).darwinConfigurations;
  };
}
