# { withSystem, ... }:
# 
# {
#   flake = {
#     overlays.default =
#       _final: prev:
#       withSystem prev.stdenv.hostPlatform.system (
#         { config, ... }:
#         {
#           local = config.packages;
#         }
#       );
#   };
# }
{ withSystem, ... }:

{
  flake.overlays.default =
    _final: prev:
    withSystem prev.stdenv.hostPlatform.system (
      { config, ... }:
      config.packages
    );
}