cask "emerald-core" do
  version "0.1.0"
  sha256 "2f24c82de5838339bc39d79bf682b45d160f5741146cb6a9bc2af94d061f6152"

  url "https://github.com/AbletonPilot/emerald-core/releases/download/v#{version}/EmeraldCore-#{version}.dmg"
  name "Emerald Core"
  desc "Explainable storage cleaner for developers"
  homepage "https://github.com/AbletonPilot/emerald-core"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Emerald Core.app"

  zap trash: [
    "~/Library/Application Scripts/com.emeraldcore.app",
    "~/Library/Containers/com.emeraldcore.app",
  ]

  caveats <<~EOS
    Emerald Core is not notarized by Apple, so macOS blocks its first launch.
    Open it once and click Done (Move to Trash is the highlighted button), then choose
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
