cask "muninn" do
  version "0.14.0"
  sha256 "b3aa9d7e6ce87dc3b4cdc5cd7dd055f18fced7496eb93e076b1555863be4b3a7"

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
