{
  inputs,
  system,
  pkgs,
  ...
}: {
  imports = [
    ./hyprland.nix
    ./foot.nix
  ];

  environment.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.firefox.enable = true;

  hj.packages =
    (with inputs; [
      discord-phoenix.packages.${system}.default
      extendify.packages.${system}.default
    ])
    ++ (with pkgs; [
      prismlauncher
    ]);
}
