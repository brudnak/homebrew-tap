cask "rancher-runway" do
  version "2.0.0"
  sha256 "4dd7d206b4e1acf2bee92c3e4e0ff4d0cbf7ad65a13f2382127bea041ed10834"

  url "https://github.com/brudnak/rancher-runway/releases/download/v2.0.0/Rancher-Runway-2.0.0-macOS-universal.dmg"
  name "Rancher Runway"
  desc "Provision and validate disposable Rancher environments"
  homepage "https://github.com/brudnak/rancher-runway"

  depends_on macos: :monterey
  depends_on formula: ["hashicorp/tap/terraform", "helm", "kubernetes-cli", "gh"]

  app "Rancher Runway.app"

  zap trash: [
    "~/Library/Application Support/Rancher Runway",
    "~/Library/Caches/com.brudnak.rancher-runway",
    "~/Library/Preferences/com.brudnak.rancher-runway.plist",
    "~/Library/Saved Application State/com.brudnak.rancher-runway.savedState",
  ]
end
