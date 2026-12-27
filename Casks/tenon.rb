cask "tenon" do
  version "0.20.3"
  sha256 "da0f1398bbc4f8ae89b4a3b4d8000940c57519a794dcfd6adf785253a6998c8c"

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
