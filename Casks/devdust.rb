cask "devdust" do
  version "0.1.0"
  sha256 "d892bc57a2ce316646f979797f257f209c61e42eea2446962ae398628247e0a8"

  url "https://github.com/YusufDrymz/devdust/releases/download/v#{version}/DevDust.zip"
  name "DevDust"
  desc "Find and clean developer caches, build outputs and Docker leftovers"
  homepage "https://github.com/YusufDrymz/devdust"

  depends_on macos: ">= :sonoma"

  app "DevDust.app"
  binary "#{appdir}/DevDust.app/Contents/MacOS/devdust"

  caveats <<~EOS
    DevDust is not notarized by Apple. If macOS blocks it on first launch,
    open System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end
