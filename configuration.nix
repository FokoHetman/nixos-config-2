{pkgs, ...}: let 
  myConfig = (builtins.fromJSON (builtins.readFile ./configuration.json));
  resolvePkgs = name: pkgs.${name};
  myConfig' = builtins.removeAttrs myConfig [ "environment" ];
in {
  environment.systemPackages = map resolvePkgs myConfig.environment.systemPackages;
} // myConfig'
