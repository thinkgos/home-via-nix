{ config, lib, ... }:
let
  # ls $(npins get-path [name])
  sources = import ../npins;
in
final: prev: {
  npins-ghostty-cursor-shaders = sources.ghostty-cursor-shaders;
  npins-hyprsplit = sources.hyprsplit;
  npins-vicinae-extensions = sources.vicinae-extensions;
  npins-mattpocock-skills = sources.mattpocock-skills;
  npins-worktrunk = sources.worktrunk;
  npins-caveman = sources.caveman;
  npins-ponytail = sources.ponytail;
}
