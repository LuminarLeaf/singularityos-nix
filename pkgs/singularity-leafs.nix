{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  meson,
  ninja,
  cmake,
  vala,
  glib,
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
    rev = "81110fa0a6353241af626f5a9b13569d8e4e04c1";
    hash = "sha256-NIrPeb+4E9QoXpc96fJ58bRCNJOTgBYA8FAIevc7mOY=";
  };

  nativeBuildInputs = [
    pkg-config
    meson
    ninja
    vetro
    cmake
    glib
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

  postInstall = ''
    glib-compile-schemas $out/share/glib-2.0/schemas
  '';
})
