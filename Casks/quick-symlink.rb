cask "quick-symlink" do
  version "0.10.5"
  sha256 "380c59e170a4d7170221b0d46646a82219f50788c21d643dba8e16c82742327e"

  url "https://github.com/ololx/quick-symlink/releases/download/v#{version}/quick-symlink.app.zip"
  name "Quick Symlink"
  desc "Finder extensions for creating symbolic links and hard links"
  homepage "https://github.com/ololx/quick-symlink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "quick-symlink.app"

  # PlugInKit needs the current user's session. Register each bundle independently.
  postflight do
    %w[soft hard].each do |kind|
      plugin = "#{appdir}/quick-symlink.app/Contents/PlugIns/#{kind}-link-actions-extension.appex"
      system_command "/usr/bin/pluginkit", args: ["-a", plugin], must_succeed: false
    end
  end

  # Unregister the old paths before Homebrew moves the app during removal or upgrade.
  uninstall_preflight do
    %w[soft hard].each do |kind|
      plugin = "#{appdir}/quick-symlink.app/Contents/PlugIns/#{kind}-link-actions-extension.appex"
      next unless File.directory?(plugin)

      system_command "/usr/bin/pluginkit", args: ["-r", plugin], must_succeed: false
    end
  end

  uninstall quit: "io.github.ololx.quick-symlink"

  caveats <<~EOS
    Open Quick Symlink, then enable "symlink actions" and "hard link actions"
    in the Finder extensions settings if needed.
    Version 0.10.5 is ad hoc signed. Gatekeeper may block the first launch.
  EOS
end
