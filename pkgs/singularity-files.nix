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
    rev = "b21dc5bc88e840138ff1ec41007bc7c0b217b79a";
    hash = "sha256-Wnvfgc1DIUjrxCYNOY9gDK0SNSVspN7NXCSWcRo5/0g=";
  };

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
