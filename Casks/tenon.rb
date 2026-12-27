cask "tenon" do
  version "0.21.1"
  sha256 "45ddec10b27f8f2ab83f5ca8e3138bd037431d25c67c3da6046de21821b37869"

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
