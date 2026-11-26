{config, lib, pkgs, ...}: let
  cfg = config.programs.jbx;
in {
  options.programs.jbx = {
    enable = lib.mkEnableOption "the jbx sandbox and its privileged helper";
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ../pkgs/jbx {};
      defaultText = lib.literalExpression "pkgs.callPackage ../pkgs/jbx {}";
      description = "The jbx package to install.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [cfg.package pkgs.tmux];

    security.wrappers.jbx-core = {
      source = "${cfg.package}/libexec/jbx-core";
      owner = "root";
      group = "root";
      setuid = true;
    };
  };
}
