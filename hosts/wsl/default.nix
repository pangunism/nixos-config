{
  pkgs,
  ...
}: {
  # 主要区别就是这个 wsl 模块
  wsl = {
    enable = true;
    defaultUser = "pangun";
    # 创建软件的桌面快捷方式
    startMenuLaunchers = false;
  };

  networking.hostName = "wsl";

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.settings = {
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
    ];
  };

  environment.systemPackages = with pkgs; [
    tree
    file
    wslu
    wsl-open
    vim
    curl
    wget
    git
    lazygit
  ];

  time.timeZone = "Asia/Shanghai";
  system.stateVersion = "25.05";
}
