cask "adby" do
  version "0.2.0"
  sha256 "12030660964829f1442a6034b71f9166cd7057fc2a6e5fe2dcf918367890721d"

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
