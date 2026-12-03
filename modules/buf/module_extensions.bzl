"""Module extensions for this language module."""

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_file")

def _download_plugins(module_ctx):
    """Download plugins."""

    # Breaking plugin
    for version, platform, hash in [
        # renovate-gh-plugin: bufbuild/buf
        ("v1.76.0", "darwin-arm64", "756c6bce38ff12532cc326185dd4d5ac59511f66c2508a4b0dc4431b87a41234"),
        ("v1.76.0", "darwin-x86_64", "2496cd06664671e452ebf146eb317ce259eab199e029abef8f53755c35824a26"),
        ("v1.76.0", "linux-arm64", "aa889a830edc894ab3b187ae09d860665794e53587ea900d422da19469d3a205"),
        ("v1.76.0", "linux-x86_64", "130e14c12e4edfe0732c1b0a4cb4f57a7a51c2e7b4b9f8449c81689c75f77ee1"),
        ("v1.76.0", "windows-arm64", "d7fbc80d8db086e349368a364ba087f2400a9203e62759d2cec2d73cf2988d15"),
        ("v1.76.0", "windows-x86_64", "f77fb8b43d511b0bb472e7af60c9d287c959931734559bc87f663c6480a6c2e0"),
    ]:
        http_file(
            name = "buf_breaking_plugin_{}".format(platform.replace("-", "_")),
            executable = True,
            sha256 = hash,
            url = "https://github.com/bufbuild/buf/releases/download/{0}/protoc-gen-buf-breaking-{1}{2}".format(
                version,
                ("linux-aarch64" if platform == "linux-arm64" else platform).title(),
                ".exe" if "windows" in platform else "",
            ),
        )

    # Lint plugin
    for version, platform, hash in [
        # renovate-gh-plugin: bufbuild/buf
        ("v1.76.0", "darwin-arm64", "ff1b65adc4e8fbc218dd12def450cd198d4dd79773a0feee9528fa682151d1ec"),
        ("v1.76.0", "darwin-x86_64", "75ce49761ea2a66ee2bd6207ae1fac0589e8fb990e7a64b018a3bbf5adb3e7be"),
        ("v1.76.0", "linux-arm64", "394cc99f9c28b2ced264370970682019ace1c4db980c8f16b349a2abef8e2e55"),
        ("v1.76.0", "linux-x86_64", "e1eeb9f28a89cd67a049c598825162ad36f2257f4621fa36ba0fc8a3ab19b830"),
        ("v1.76.0", "windows-arm64", "384cc1dc870b6f88fcfcadadc3b7b77368da393d1ff7c87e9b747e4a0125184f"),
        ("v1.76.0", "windows-x86_64", "f22d887baf44d327578b519b0afe65ae8b78a488054871df5f46435d52a1dabd"),
    ]:
        http_file(
            name = "buf_lint_plugin_{}".format(platform.replace("-", "_")),
            executable = True,
            sha256 = hash,
            url = "https://github.com/bufbuild/buf/releases/download/{0}/protoc-gen-buf-lint-{1}{2}".format(
                version,
                ("linux-aarch64" if platform == "linux-arm64" else platform).title(),
                ".exe" if "windows" in platform else "",
            ),
        )

    return module_ctx.extension_metadata(
        root_module_direct_deps = "all",
        root_module_direct_dev_deps = [],
    )

download_plugins = module_extension(
    implementation = _download_plugins,
)
