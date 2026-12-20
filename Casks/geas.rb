# SPDX-License-Identifier: Apache-2.0
cask "geas" do
  version "0.2.0"
  sha256 "f17f3908850d6e35ac5d7a611f73d09f4bfaabe225abb868d4edfab5ed2c8ce3"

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
