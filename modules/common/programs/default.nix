{
  inputs,
  system,
  ...
}: {
  imports = [
    ./git.nix
    ./neovim.nix
    ./fish.nix
  ];

  nixpkgs.config.allowUnfree = true;

  hj.packages = with inputs; [
    mkshell.packages.${system}.default
  ];
}
