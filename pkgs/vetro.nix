{
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule (finalAttrs: {
  pname = "vetro";
  version = "unstable-2026-06-02";

  src = fetchFromGitHub {
    owner = "singularityos-lab";
    repo = finalAttrs.pname;
    rev = "e7c64817f0e68df1b190f0c3a544b530c71c46b0";
    hash = "sha256-4qHKbPaoZVINsdZJCVY85zF135tCG+Zdn+5csWmyQ4w=";
  };

  vendorHash = "sha256-BKIYil3eWmwqIUf/46LY426uBN7qrVaqWX3YvODj8gc=";
})
