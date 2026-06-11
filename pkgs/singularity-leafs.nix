{
  inputs,
  stdenv,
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
  version = "unstable";

  src = inputs.singularity-leafs;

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
