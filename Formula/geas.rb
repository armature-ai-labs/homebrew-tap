# SPDX-License-Identifier: Apache-2.0
class Geas < Formula
  desc "Train, simulate and serve robot models on Apple silicon"
  homepage "https://github.com/armature-ai-labs/geas"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/armature-ai-labs/geas/releases/download/v0.1.2/geas-0.1.2-macos-arm64.tar.gz"
    sha256 "93a0bd5a407b3407d3b7e6c55a1fda5f3c92dcfcfb251c88c83a605fd5601c8c"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/armature-ai-labs/geas/releases/download/v0.1.2/geas-0.1.2-linux-x86_64.tar.gz"
    sha256 "402104fa4cde8a45dc6e7b7be978c8b5d2f968b13455d4b4de66cafc6a23c0ec"
  end

  depends_on "uv"

  def install
    # The release bundle is a whole Geas workspace (sources, configs, scripts) plus the prebuilt
    # geas binary and libgeas_core; keep it together so geas can find its files.
    libexec.install Dir.glob("{*,.[!.]*}")
    bin.install_symlink libexec/"target/release/geas"
  end

  def caveats
    <<~EOS
      Geas keeps runs and Python environments in a workspace you can write to. Create one once:
        cp -R #{opt_libexec} ~/geas && chmod -R u+w ~/geas
        ~/geas/scripts/setup.sh      # --no-torch skips the 2 GB PyTorch env; --serve adds geas serve
      Then run geas inside ~/geas, or set GEAS_ROOT=~/geas.

      The desktop app (signed and notarised):
        brew install --cask armature-ai-labs/tap/geas
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geas --version")
  end
end
