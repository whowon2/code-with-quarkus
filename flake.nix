{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [
          pkgs.fish
          pkgs.jdk21
          pkgs.maven
          pkgs.quarkus
          pkgs.git
          pkgs.postgresql
        ];

        shellHook = ''
          echo "Java: $(java -version 2>&1 | head -n1)"
          echo "Maven: $(mvn -v | head -n1)"
          echo "Quarkus CLI: $(quarkus --version 2>&1)"
          echo "Git: $(git --version)"
          echo "PostgreSQL: $(psql --version)"
          echo ""
        '';
      };
    };
}
