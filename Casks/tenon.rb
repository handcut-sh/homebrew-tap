cask "tenon" do
  version "0.22.3"
  sha256 "01ff8644711644a37c21ab8359c8095d0af02396a631e266486026f31673d1c6"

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
