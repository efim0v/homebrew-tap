cask "brow" do
  version "0.6.0"
  sha256 "0a9bd4c380cb4dc12256145edb560149f9567ab6988f12b103272a1ebaf6c17a"

  url "https://github.com/efim0v/brow/releases/download/#{version}/Brow.zip"
  name "Brow"
  desc "Claude Code questions, limits and messages of every session, in the notch"
  homepage "https://efimov.page/brow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Brow.app"

  uninstall quit: "dev.artemefimov.brow"

  # Workspaces keeps its files in Grove's folder, where Grove.app kept them, and Brow its
  # request-pacing ledger. Its bin/ holds the status-line wrappers that captured accounts'
  # settings.json run, so zap leaves bin/ alone; rmdir removes it, and the folder, only empty.
  zap trash: [
        "~/Library/Application Support/Brow",
        "~/Library/Application Support/Grove/config.json",
        "~/Library/Application Support/Grove/config.json.bak",
        "~/Library/Application Support/Grove/oauth-usage-ledger.json",
        "~/Library/Application Support/Grove/stats",
        "~/Library/Application Support/Grove/workspaces.lock",
        "~/Library/Caches/dev.artemefimov.brow",
        "~/Library/HTTPStorages/dev.artemefimov.brow",
        "~/Library/Preferences/dev.artemefimov.brow.plist",
      ],
      rmdir: "~/Library/Application Support/Grove"

  caveats <<~EOS
    Brow is signed ad hoc and not notarized by Apple yet, so macOS blocks
    the first launch. To allow it once, open Brow, then in
    System Settings → Privacy & Security scroll down to Security,
    click Open Anyway and confirm with your login password.

    Before you uninstall, turn off Let Claude use Brow in Brow's
    Settings → Claude: it takes Brow's plugin out of your accounts.

    `brew uninstall --zap` leaves Workspaces' status-line wrappers in
    ~/Library/Application Support/Grove/bin, which captured accounts'
    settings.json run. To remove them, first turn off Capture the status
    line for every account in Brow's Settings → Accounts; Brow's README
    has the steps: https://github.com/efim0v/brow#uninstall
  EOS
end
