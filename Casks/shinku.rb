cask "shinku" do
  version "0.3.1"
  sha256 "7db25c087c884d02d73ed0f4652326822353fbe7672a763f5aef24b0c18bc414"

  url "https://github.com/handcut-sh/shinku/releases/download/v#{version}/Shinku-#{version}-macos-arm64.dmg"
  name "Shinku"
  desc "Fast, native disk usage analyzer that marks replaceable caches and builds in red"
  homepage "https://handcut-sh.github.io/shinku/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Shinku.app"
  binary "#{appdir}/Shinku.app/Contents/MacOS/Shinku", target: "shinku"

  caveats <<~EOS
    Shinku is not notarized yet. On first launch, macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
