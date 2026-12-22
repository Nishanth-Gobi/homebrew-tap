cask "muninn" do
  version "0.14.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Nishanth-Gobi/Muninn/releases/download/v#{version}/Muninn-#{version}.dmg"
  name "Muninn"
  desc "Dictation and meeting transcripts, filed by task"
  homepage "https://github.com/Nishanth-Gobi/Muninn"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Muninn.app"

  caveats <<~EOS
    Muninn is signed with its own certificate, not notarized by Apple.
    Clear the quarantine once, then open it:
      xattr -dr com.apple.quarantine "/Applications/Muninn.app"
      open "/Applications/Muninn.app"

    Setup downloads one speech model, ~600 MB, for dictation and meetings alike.
  EOS

  zap trash: [
    "~/Library/Application Support/Muninn",
    "~/Library/Preferences/com.nishanthgobi.muninn.plist",
  ]
end
