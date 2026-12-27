cask "tenon" do
  version "0.21.0"
  sha256 "e2f95b10f5412661b4d7c56ce11b23e473a9241a8a3870d482e431c48d97049d"

  url "https://github.com/handcut-sh/tenon/releases/download/v#{version}/tenon-#{version}-macos-universal.dmg"
  name "Tenon"
  desc "Fast, GPU-accelerated Git client with worktrees and rich previews"
  homepage "https://handcut-sh.github.io/tenon/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Tenon.app"
  binary "#{appdir}/Tenon.app/Contents/MacOS/tenon"

  caveats <<~EOS
    If macOS blocks the first launch of an unsigned build,
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
