# This file describes your repository contents.
# It should return a set of nix derivations
# and optionally the special attributes `lib`, `modules` and `overlays`.
# It should NOT import <nixpkgs>. Instead, you should take pkgs as an argument.
# Having pkgs default to <nixpkgs> is fine though, and it lets you use short
# commands such as:
#     nix-build -A mypackage
{pkgs ? import <nixpkgs> {}}: {
  # The `lib`, `modules`, and `overlays` names are special
  lib = import ./lib {inherit pkgs;}; # functions
  modules = import ./modules; # NixOS modules
  overlays = import ./overlays; # nixpkgs overlays

  example-package = pkgs.callPackage ./pkgs/example-package {};
  dnsr = pkgs.callPackage ./pkgs/dnsr {};
  kgb = pkgs.callPackage ./pkgs/kgb {};
  jauth = pkgs.callPackage ./pkgs/jauth {};
  jbx = pkgs.callPackage ./pkgs/jbx {};
  migration-assist = pkgs.callPackage ./pkgs/migration-assist {};
  secure-keepass-fuse = pkgs.callPackage ./pkgs/secure-keepass-fuse {};
  #vkv = pkgs.callPackage ./pkgs/vkv {};
  unregistry = pkgs.callPackage ./pkgs/unregistry {};
  ygg-manager = pkgs.callPackage ./pkgs/ygg-manager {};
  swamp = pkgs.callPackage ./pkgs/swamp {};
  # some-qt5-package = pkgs.libsForQt5.callPackage ./pkgs/some-qt5-package { };
  # ...
}
