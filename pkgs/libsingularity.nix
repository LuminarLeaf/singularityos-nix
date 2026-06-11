{
  inputs,
  stdenv,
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
  sassc,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "libsingularity";
  version = "unstable";

  src = inputs.libsingularity;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    vala
    glib
    gobject-introspection
    sassc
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
