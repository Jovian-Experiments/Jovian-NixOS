{ pipewire', fetchFromGitHub }:
pipewire'.overrideAttrs (_: {
  version = "1.6.12-jupiter0-jovian2";

  src = fetchFromGitHub {
    owner = "Jovian-Experiments";
    repo = "pipewire";
    rev = "1.6.12-jupiter0-jovian2"; # vendor patches up to 1.6.8-1.11
    hash = "sha256-bl1hEO6QSXkwLAwbNeDwD7PWfr4V1ET+acsiNMxMr/4=";
  };
})
