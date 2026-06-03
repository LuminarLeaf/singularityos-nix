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
  vte-gtk4,
  json-glib,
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
    vetro
    cmake
    vala
    wrapGAppsHook4
  ];

  buildInputs = [
    gtk4
    vte-gtk4
    json-glib
    libgee
    libsingularity
  ];
})
