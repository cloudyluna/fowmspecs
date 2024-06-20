{
  description = "";

  inputs = {
    nixpkgs.url      = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url  = "github:numtide/flake-utils";
  };
  
  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        toolchains = with pkgs; [ lua51Packages.fennel lua51Packages.lua fnlfmt ripgrep ];
      in
      {
        devShells.default = with pkgs; mkShell {
          buildInputs = [
            minetest
            pkg-config
            eza
            fd
            clang
            mold
          ] ++ toolchains;
          
          shellHook = ''
            alias ls=eza
            alias find=fd
            alias ld=mold
          '';
        };
      }
    );
}
