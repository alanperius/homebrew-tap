cask "anchorterm" do
  arch arm: "arm64", intel: "x64"

  version "1.5.6"
  sha256 arm:   "0919a1954fc04cbbaf8918d599d0432051cfa814214922d812c8f21c7c765e10",
         intel: "54d41409a456ef64efc44f29da733403970d5ffc97164128f95d9893052db6fb"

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
