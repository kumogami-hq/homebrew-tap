cask "tobira" do
  version "1.0.0"
  sha256 "e49f50b726e9ec52d58848124461eae202749bf801732e6637deec1581db9345"

  url "https://github.com/kumogami-hq/tobira-releases/releases/download/v#{version}/Tobira-#{version}-arm64.zip"
  name "Tobira"
  desc "Editor for KeePass databases"
  homepage "https://github.com/kumogami-hq/tobira-releases"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Tobira.app"

  uninstall quit: "it.kumogami.tobira"

  # Settings, recent files, nuri.py and caches. Never a database: databases
  # live where you put them and are not touched.
  zap trash: [
    "~/Library/Application Support/Tobira",
    "~/Library/Caches/it.kumogami.tobira",
    "~/Library/HTTPStorages/it.kumogami.tobira",
    "~/Library/Preferences/it.kumogami.tobira.plist",
    "~/Library/Saved Application State/it.kumogami.tobira.savedState",
    "~/Library/WebKit/it.kumogami.tobira",
  ]

  caveats <<~EOS
    This build is not notarized yet. macOS blocks it at the first launch and
    after every upgrade: open System Settings > Privacy & Security and click
    "Open Anyway" for Tobira.
  EOS
end
