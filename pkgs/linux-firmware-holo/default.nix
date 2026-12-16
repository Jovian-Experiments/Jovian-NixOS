{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "linux-firmware-holo";
  version = "20261208.1";

  src = fetchFromGitHub {
    owner = "Jovian-Experiments";
    repo = "linux-firmware-holo";
    rev = "${finalAttrs.version}";
    hash = "sha256-hPbIFysQ6OBuwd/N8VpVCZVigQ9FrfVnr0nda/WBb1g=";
  };

  makeFlags = [
    "DESTDIR=$(out)"
    "FIRMWAREDIR=/lib/firmware"
  ];
})
