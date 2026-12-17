cask "anchorterm" do
  arch arm: "arm64", intel: "x64"

  version "1.5.7"
  sha256 arm:   "0a35fb7b92c118d24ab86509836e93fd177b13315a1b9a9c8d958f137428b888",
         intel: "951164a0251e3a34e37842ba9070e0fbd07ff7d8b5b63c274cdc4d6f58335a86"

  url "https://github.com/alanperius/anchorterm-releases/releases/download/v#{version}/AnchorTerm-#{arch}.dmg"
  name "AnchorTerm"
  desc "Multi-panel terminal for AI coding agents"
  homepage "https://github.com/alanperius/anchorterm-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "AnchorTerm.app"

  zap trash: "~/Library/Application Support/AnchorTerm"

  caveats <<~EOS
    If you turned on Settings > "Deep Claude integration", turn it off before
    `brew uninstall --zap`: it added hooks to ~/.claude/settings.json that point
    into the folder zap deletes.
  EOS
end
