cask "anime-dlp" do
  version "1.0.32"
  sha256 "132b2865ebb6c0e1f7b52abbf9a77544cb71aa8943cd01d0a2eea1e1a3e8b5ac"

  url "https://github.com/alttux/anime-dlp/releases/download/v#{version}/AnimeDlp-macOS-#{version}-arm64.dmg"
  name "AnimeDlp"
  desc "Native macOS client for downloading and watching anime via Kodik"
  homepage "https://github.com/alttux/anime-dlp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "AnimeDlp.app"

  zap trash: [
    "~/Library/Application Support/anime-dlp",
    "~/Library/Caches/anime-dlp",
    "~/Library/Preferences/io.github.alttux.AnimeDlp.plist",
    "~/Library/Saved Application State/io.github.alttux.AnimeDlp.savedState",
  ]

  caveats <<~EOS
    AnimeDlp.app is not notarized with an Apple Developer ID.
    If macOS blocks the app on first launch, install with:
      brew install --cask --no-quarantine alttux/tap/anime-dlp
    Or remove the quarantine attribute manually:
      xattr -dr com.apple.quarantine /Applications/AnimeDlp.app

    For HLS episodes, install ffmpeg:
      brew install ffmpeg
  EOS
end
