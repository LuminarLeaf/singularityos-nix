{
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  vala,
  glib,
  gobject-introspection,
  gtk4,
  gtk4-layer-shell,
  gtksourceview5,
  libgee,
  json-glib,
  libpeas2,
  libsoup_3,
  ...
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "libsingularity";
  version = "unstable-2026-06-03";

  src = fetchFromGitHub {
    owner = "singularityos-lab";
    repo = finalAttrs.pname;
    rev = "db60bd92c5abb64b441c0f4c0112c9bcc00b034a";
    hash = "sha256-A6s6y7HU+ybh0fNVlQ91+21o2ngJetIDncRJ/KSdByo=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    vala
    glib
    gobject-introspection
  ];

  buildInputs = [
    gtk4
    gtk4-layer-shell
    gtksourceview5
    json-glib
    libgee
    libpeas2
    libsoup_3
  ];
})
