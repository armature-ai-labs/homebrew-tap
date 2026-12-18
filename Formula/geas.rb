# SPDX-License-Identifier: Apache-2.0
class Geas < Formula
  desc "Train, simulate and serve robot models on Apple silicon"
  homepage "https://github.com/armature-ai-labs/geas"
  license "Apache-2.0"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/armature-ai-labs/geas/releases/download/v0.1.3/geas-0.1.3-macos-arm64.tar.gz"
      sha256 "6550b3480353c4bf3d7ebffd9b6d4694e0de97b5ca731ee640c3d5eeb576d667"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/armature-ai-labs/geas/releases/download/v0.1.3/geas-0.1.3-linux-x86_64.tar.gz"
      sha256 "a7da90b7a4b7c6b6a366c2d251351d49e53de180af03a403edc271720015e27e"
    end
  end

  def install
    # The release bundle is a whole Geas workspace (sources, configs, scripts) plus the prebuilt
    # geas binary and libgeas_core; keep it together so geas can find its files.
    libexec.install Dir.glob("{*,.[!.]*}")
    bin.install_symlink libexec/"target/release/geas"
  end

  def caveats
    <<~EOS
      Geas keeps runs and Python environments in a workspace you can write to. Create it once:
        geas init            # ~/geas; --no-torch skips the 2 GB PyTorch env, --serve adds geas serve
      geas then finds ~/geas from any folder.

      The desktop app (signed and notarised):
        brew install --cask armature-ai-labs/tap/geas
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geas --version")
  end
end
