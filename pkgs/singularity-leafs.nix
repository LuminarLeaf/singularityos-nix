{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  meson,
  ninja,
  cmake,
  vala,
  gtk4,
  vte-gtk4,
  libgee,
  json-glib,
  wrapGAppsHook4,
  libsingularity,
  vetro,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "singularity-leafs";
  version = "unstable-2026-06-02";

  src = fetchFromGitHub {
    owner = "singularityos-lab";
    repo = finalAttrs.pname;
    rev = "d7002820f2c2862ab1600ef7c111470587e61b36";
    hash = "sha256-e7QJ8NeFNqoUPLJdWnCsDr1ZgmMaxF9XTlpWCoLQpUE=";
  };

  nativeBuildInputs = [
    pkg-config
    meson
    ninja
    vetro
    cmake
    vala
    wrapGAppsHook4
  ];

  buildInputs =
    [
      gtk4
      vte-gtk4
      json-glib
      libgee
      libsingularity
    ]
    ++ libsingularity.buildInputs;
})
