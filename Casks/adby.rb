cask "adby" do
  version "0.2.1"
  sha256 "c69569f66824fccfb867b3e7b2478e8dffc7c3d6b15e788c99efc9b1f835a0c4"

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
