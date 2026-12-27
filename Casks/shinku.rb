cask "shinku" do
  version "0.3.2"
  sha256 "d3f35b2dd7ebd5627f725c1df948b1d64a6d1f6e943b90fecab869eeae11ff26"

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
