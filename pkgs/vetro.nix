{
  inputs,
  buildGoModule,
}:
buildGoModule (finalAttrs: {
  pname = "vetro";
  version = "unstable";

  src = inputs.vetro;

  vendorHash = "sha256-BKIYil3eWmwqIUf/46LY426uBN7qrVaqWX3YvODj8gc=";
})
