class RelayInstaller < Formula
  desc "Build and manage the Relay Mac app locally"
  homepage "https://github.com/optimelv/relay"
  url "https://github.com/optimelv/relay/releases/download/v0.1.0/optimelv-relay-0.1.0.tgz"
  sha256 "c8a0f67a484fe10a3a125c9245acd961d0890f62a00d8c1150744d06431118bc"
  license "MIT"

  depends_on "node@24"
  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "cli.mjs", "lifecycle.mjs", "package.json", "source"
    node = Formula["node@24"].opt_bin
    (bin/"relay-installer").write_env_script node/"node", libexec/"cli.mjs", PATH: "#{node}:$PATH"
  end

  def caveats
    <<~EOS
      Run relay-installer install to build Relay on this Mac.
      Use relay-installer update after upgrading this formula.
      To remove the app, run relay-installer uninstall before removing this formula.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/relay-installer --version").strip
    assert_path_exists libexec/"source/relay.lock.json"
  end
end
