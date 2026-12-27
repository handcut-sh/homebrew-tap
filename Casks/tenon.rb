cask "tenon" do
  version "0.22.0"
  sha256 "939c44cdaf425dbb32aef5a23d159cff2f96df494f37eb10fb491ca4250f02f8"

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
