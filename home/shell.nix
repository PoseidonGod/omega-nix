{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake ~/omega-nix#omega";
      update = "nix flake update ~/omega-nix && rebuild";
      clean = "sudo nix-collect-garbage -d";
      ls = "eza --icons"; ll = "eza -la --icons"; cat = "bat"; v = "nvim"; hr = "hyprctl reload";
    };

    initExtra = "eval \"$(zoxide init zsh)\"\neval \"$(fzf --zsh)\"\n[[ -o interactive ]] && fastfetch";
  };

  programs.starship = {
    enable = true;
    settings = {
      format = "[┌──](bold blue) $directory$git_branch\n[└─](bold blue) $character";
      character = { success_symbol = "[λ](bold cyan)"; error_symbol = "[λ](bold red)"; };
    };
  };

  programs.direnv = { enable = true; nix-direnv.enable = true; };
}