# Written by tinhthanh/shipyard's scripts/homebrew-cask.py for each release
# (fork-release.yml); edits here are overwritten by the next one.
cask "vetgo-app" do
  version "0.3.31-fork.14"
  sha256 "831db0a1ff2925318d3816e8e5ed5c6968fc2664f6dec5a58a7f2502bbb19b3b"

  url "https://github.com/tinhthanh/shipyard/releases/download/v#{version}/Vetgo-macos-universal.zip"
  name "Vetgo"
  desc "Run coding agents on your own boxes (a fork of Shipyard)"
  homepage "https://github.com/tinhthanh/shipyard"

  depends_on :macos

  app "Vetgo.app"

  # Signed for development, not notarized: Gatekeeper would refuse the app as
  # downloaded. Taken off once releases are notarized.
  postflight_steps default_base: :appdir do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Vetgo.app"],
        chdir:          ".",
        writable_paths: ["Vetgo.app"]
  end

  caveats <<~EOS
    Vetgo carries its own berth CLI and laptop agent. Open the app and start
    the agent there (Start at login keeps it running); `brew install
    tinhthanh/tap/vetgo` adds berth to your PATH, the same version.
    Update the app with `brew upgrade --cask vetgo-app`.
  EOS
end
