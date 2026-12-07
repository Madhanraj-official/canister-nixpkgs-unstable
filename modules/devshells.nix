{ inputs, ... }:
{
  imports = [ inputs.make-shell.flakeModules.default ];

  perSystem =
    { config, pkgs, ... }:
    {
      make-shells.default = {
        packages = [
        ];
        shellHook = ''
          echo "Welcome to the development shell, all the tools you need are here!"
          echo "Hi madhanraj"
        '';
      };
    };
}
