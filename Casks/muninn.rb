cask "muninn" do
  version "0.14.1"
  sha256 "448a73fb3824fc837861e64145014ea9e75c7c7ebff2bbbf051530b3924c4ff1"

  url "https://github.com/Nishanth-Gobi/Muninn/releases/download/v#{version}/Muninn-#{version}.dmg"
  name "Muninn"
  desc "Dictation and meeting transcripts, filed by task"
  homepage "https://github.com/Nishanth-Gobi/Muninn"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Muninn.app"

  zap trash: [
    "~/Library/Application Support/Muninn",
    "~/Library/Preferences/com.nishanthgobi.muninn.plist",
  ]

  caveats <<~EOS
    Muninn is signed with its own certificate, not notarized by Apple.
    Clear the quarantine once, then open it:
      xattr -dr com.apple.quarantine "/Applications/Muninn.app"
      open "/Applications/Muninn.app"

    Setup downloads one speech model, ~600 MB, for dictation and meetings alike.
  EOS
end
