cask "emerald-core" do
  version "0.1.0"
  sha256 "f5388edb6056fe2f9a7e3d754bad5f5fe161a04e2cdce899afc5e43a7b16e1eb"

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
