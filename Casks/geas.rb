# SPDX-License-Identifier: Apache-2.0
cask "geas" do
  version "0.1.3"
  sha256 "0d10ac21589afac1553f89271e4890d8819c33d3f032b07c093013c422a9c926"

  url "https://github.com/armature-ai-labs/geas/releases/download/v#{version}/Geas-#{version}-macos-arm64.dmg"
  name "Geas"
  desc "Desktop app to train, evaluate, deploy and serve robot policies"
  homepage "https://github.com/armature-ai-labs/geas"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Geas.app"

  zap trash: [
    "~/Library/Application Support/com.armatureailabs.geas",
    "~/Library/Caches/com.armatureailabs.geas",
    "~/Library/WebKit/com.armatureailabs.geas",
  ]
end
