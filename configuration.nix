{pkgs, ...}: let 
  myConfig = (builtins.fromJSON (builtins.readFile ./configuration.json));
  resolvePkgs = name: pkgs.${name};
in {
  environment.systemPackages = map resolvePkgs myConfig.environment.systemPackages;
  boot = myConfig.boot;
}
