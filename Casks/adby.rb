cask "adby" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/caikaidev/Adby/releases/download/v#{version}/Adby-macos.zip"
  name "Adby"
  desc "Android debug bridge companion for macOS"
  homepage "https://github.com/caikaidev/Adby"

  depends_on macos: ">= :sonoma"

  app "Adby.app"

  caveats <<~EOS
    Adby is signed with a stable self-signed identity (not notarized).
    On first launch, right-click Adby.app and choose Open, or install with:
      brew install --cask --no-quarantine caikaidev/tap/adby
    Privacy permissions only need to be granted once; they persist across upgrades.
  EOS

  zap trash: [
    "~/Library/Preferences/im.kaiye.adby.plist",
  ]
end
