cask "anime-dlp" do
  version "1.0.34"
  sha256 "5a6a7d4259f8163fbd7c6a0bbbe18ecc4499add1ea5c7ee4ba15b097a5ab39ba"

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
