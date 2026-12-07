cask "rancher-runway" do
  version "2.0.1"
  sha256 "fdc83c0d5728caaf76ace6b642a3643fe247b370788007c3213a5861bc4e60bc"

  url "https://github.com/brudnak/rancher-runway/releases/download/v2.0.1/Rancher-Runway-2.0.1-macOS-universal.dmg"
  name "Rancher Runway"
  desc "Provision and validate disposable Rancher environments"
  homepage "https://github.com/brudnak/rancher-runway"

  depends_on macos: :monterey
  depends_on formula: ["hashicorp/tap/terraform", "helm", "kubernetes-cli", "gh"]

  preflight_steps do
    if_path_exists "Rancher Runway.app/Contents/Info.plist", base: :appdir do
      run "/bin/bash", args: ["{{staged_path}}/Rancher Runway.app/Contents/Resources/app-bundle-utils.sh",
                              "verify", "{{appdir}}/Rancher Runway.app"]
      move "Rancher Runway.app", "previous-runway", source_base: :appdir, target_base: :temp, overwrite: false
    end
  end

  app "Rancher Runway.app"

  postflight_steps do
    run "/bin/bash", args: ["{{appdir}}/Rancher Runway.app/Contents/Resources/app-bundle-utils.sh",
                            "cleanup", "{{appdir}}/Rancher Runway.app", "{{temp}}"]
  end

  zap trash: [
    "~/Library/Application Support/Rancher Runway",
    "~/Library/Caches/com.brudnak.rancher-runway",
    "~/Library/Preferences/com.brudnak.rancher-runway.plist",
    "~/Library/Saved Application State/com.brudnak.rancher-runway.savedState",
  ]
end
