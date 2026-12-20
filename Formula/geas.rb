# SPDX-License-Identifier: Apache-2.0
class Geas < Formula
  desc "Train, simulate and serve robot models on Apple silicon"
  homepage "https://github.com/armature-ai-labs/geas"
  license "Apache-2.0"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/armature-ai-labs/geas/releases/download/v0.2.0/geas-0.2.0-macos-arm64.tar.gz"
      sha256 "c78258ca73d1789b79525cc29f9ff5df3db88685e81060de61a1481060ffe618"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/armature-ai-labs/geas/releases/download/v0.2.0/geas-0.2.0-linux-x86_64.tar.gz"
      sha256 "2440d4c4bd4c992378d05b1707dbb8073be69f23e836fc72d7e47c062c9e1ae2"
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
