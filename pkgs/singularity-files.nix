{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  meson,
  ninja,
  cmake,
  vala,
  gtk4,
  libgee,
  wrapGAppsHook4,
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
    ninja
    pkg-config
    vala
    wrapGAppsHook4
    vetro
  ];

  buildInputs =
    [
      gtk4
      libgee
      libsingularity
    ]
    ++ libsingularity.buildInputs;
})
