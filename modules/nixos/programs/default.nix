{
  inputs,
  system,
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
  hj.packages = [
    inputs.discord-phoenix.packages.${system}.default
  ];
}
