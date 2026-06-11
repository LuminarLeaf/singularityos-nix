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
  libgee,
  wrapGAppsHook4,
  libsingularity,
  vetro,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "singularity-files";
  version = "unstable";

  src = inputs.singularity-files;

  nativeBuildInputs = [
    meson
    cmake
    ninja
    pkg-config
    glib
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

  postInstall = ''
    glib-compile-schemas $out/share/glib-2.0/schemas
  '';
})
