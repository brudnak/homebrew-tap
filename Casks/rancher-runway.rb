cask "rancher-runway" do
  version "2.0.4"
  sha256 "b9a1f46822d568fea848c9c4616ae6d336ab043ff9710453891ab8a7da806c88"

  url "https://github.com/brudnak/rancher-runway/releases/download/v2.0.4/Rancher-Runway-2.0.4-macOS-universal.dmg"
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
