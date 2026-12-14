cask "relay" do
  version "0.1.0"
  sha256 "55fda990e8814ef7ea61eeedcfac4c0531f7240ec6a5a585df3a59da331e0b7f"

  url "https://github.com/optimelv/relay/releases/download/v#{version}/Relay-#{version}-macos-arm64.dmg"
  name "Relay"
  desc "Local hub for agent skills"
  homepage "https://github.com/optimelv/relay"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Relay.app"

  caveats <<~EOS
    This build is not notarized by Apple. Review the first-open instructions at
    https://github.com/optimelv/relay#run-on-your-mac
  EOS
end
