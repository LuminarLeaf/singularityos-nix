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
    rev = "e4af08d7430e9728cf2e22cfcb99e3ffb931a6b1";
    hash = "sha256-kPOALrcO1TLzRCwZCu3m9esmLA/LeZMGUOPmH9N1Wuo=";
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
