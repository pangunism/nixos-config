{ config, pkgs, ... }:
{
  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    neovim
    lazygit
  ];

  programs.git = {
    enable = true;
    userName = "pangunism";
    userEmail = "pangunism@outlook.com";
  };
}
