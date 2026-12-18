# SPDX-License-Identifier: Apache-2.0
cask "geas" do
  version "0.1.2"
  sha256 "152ad0fbfd7846d5a51712c20c0a23ef1f9a819b18cb94fa55dbbe3941059867"

  url "https://github.com/armature-ai-labs/geas/releases/download/v#{version}/Geas-#{version}-macos-arm64.dmg"
  name "Geas"
  desc "Desktop app to train, evaluate, deploy and serve robot policies"
  homepage "https://github.com/armature-ai-labs/geas"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Geas.app"

  zap trash: [
    "~/Library/Application Support/com.armatureailabs.geas",
    "~/Library/Caches/com.armatureailabs.geas",
    "~/Library/WebKit/com.armatureailabs.geas",
  ]
end
