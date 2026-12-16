{
  stdenv,
  fetchFromGitHub,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "holo-session-selection";
  version = "1.2-1";

  src = fetchFromGitHub {
    owner = "Jovian-Experiments";
    repo = "PKGBUILDs-mirror";
    rev = "holo-main/holo-session-selection-${finalAttrs.version}";
    hash = "sha256-r54bzMno/0OR2dkF+W18zjtdlNS1tTXGEM0PUxkXuPo=";
  };

  # SDDM config set via NixOS module instead
  installPhase = ''
    runHook preInstall

    install -D -m755 holo-session-select $out/bin/holo-session-select

    runHook postInstall
  '';
})
