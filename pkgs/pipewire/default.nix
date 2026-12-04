{ pipewire', fetchFromGitHub }:
pipewire'.overrideAttrs (_: {
  version = "1.6.12-jupiter0-jovian1";

  src = fetchFromGitHub {
    owner = "Jovian-Experiments";
    repo = "pipewire";
    rev = "1.6.12-jupiter0-jovian1";
    hash = "sha256-LbJLrl8M+IGn6xPqogAhp10htANwJdwOh4aQJs+r1Zo=";
  };
})
