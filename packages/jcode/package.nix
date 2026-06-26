{
  lib,
  flake,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  versionCheckHook,
  openssl,
  stdenv,
  darwin,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "jcode";
  version = "0.31.2";

  src = fetchFromGitHub {
    owner = "1jehuang";
    repo = "jcode";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Yt/SkBSdKQyd7hLkneAyF8yTjVMhEWP9JJEyXBmosVg=";
  };

  cargoHash = "sha256-d5y5oef2+VfjYGZnmPB/NZDpUQBkFLiSidA24D7OL9w=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    openssl
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    darwin.apple_sdk.frameworks.AppKit
    darwin.apple_sdk.frameworks.CoreFoundation
    darwin.apple_sdk.frameworks.CoreGraphics
  ];

  env = {
    OPENSSL_NO_VENDOR = "1";
  };

  cargoBuildFlags = [ "--bin=jcode" ];

  doCheck = false;

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";

  passthru.category = "AI Coding Agents";

  meta = with lib; {
    description = "Coding Agent Harness with a blazing-fast TUI, multi-model support, swarm coordination, and 30+ tools";
    homepage = "https://github.com/1jehuang/jcode";
    changelog = "https://github.com/1jehuang/jcode/releases/tag/v${finalAttrs.version}";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
    maintainers = with flake.lib.maintainers; [ ArthurHeymans ];
    mainProgram = "jcode";
    platforms = platforms.linux ++ platforms.darwin;
  };
})
