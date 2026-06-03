{
  stdenv,
  fetchFromGitHub,
  meson,
  pkg-config,
  cmake,
  vala,
  wrapGAppsHook4,
  gtk4,
  libgee,
  libsingularity,
  vetro,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "singularity-files";
  version = "unstable-2026-06-02";

  src = fetchFromGitHub {
    owner = "singularityos-lab";
    repo = finalAttrs.pname;
    rev = "5d0de92ab575e0a5ac3f35ccbcb1825d6f30c980";
    hash = "sha256-MBy/vSsrLOWe7x983JjDeocgPjmALpYnyHkSqZ/Td0k=";
  };

  nativeBuildInputs = [
    meson
    cmake
    pkg-config
    vala
    wrapGAppsHook4
    vetro
  ];

  buildInputs = [
    gtk4
    libgee
    libsingularity
  ];
})
