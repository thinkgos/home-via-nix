{ config, lib, ... }:
let
  sources = import ../npins;
in
final: prev: {
  npins-ghostty-cursor-shaders = sources.ghostty-cursor-shaders;
  npins-hyprsplit = sources.hyprsplit;
  npins-vicinae-extensions = sources.vicinae-extensions;
  npins-mattpocock-skills = sources.mattpocock-skills;
  npins-worktrunk = sources.worktrunk;
  npins-ponytail = sources.ponytail;
}
