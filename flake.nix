{
  description = "Python3 & Jupyter-Notebook";
  inputs = { nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; };
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs.python313Packages; [
          pkgs.python313
          pkgs.jupyter-all
          scipy
          openpyxl
          numpy
          pandas
          matplotlib
        ];

        shellHook = ''
          exec zsh
        '';
      };
    };
}
