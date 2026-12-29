{
  description = "Cryptography, by what each thing depends on: an RDF vocabulary and its rules";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { nixpkgs, ... }:
    let each = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ]; in {
      devShells = each (system: let pkgs = nixpkgs.legacyPackages.${system}; in {
        default = pkgs.mkShellNoCC { packages = with pkgs; [ apache-jena jdk_headless which diffutils findutils gnused gnugrep gawk ]; };
      });
    };
}
