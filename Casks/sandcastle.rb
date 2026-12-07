cask "sandcastle" do
  version "0.4.2"
  sha256 "8c267a7b4e474630037307d4597a620d7c84dacfbf441e46c805f0cbca0e91ae"

  url "https://github.com/cburkhal/sandcastle/releases/download/v#{version}/sandcastle_#{version}_aarch64.dmg"
  name "sandcastle"
  desc "One OpenCode instance per Git repo, each in its own Apple container VM"
  homepage "https://github.com/cburkhal/sandcastle"

  depends_on arch: :arm64
  depends_on formula: "bitwarden-cli"
  depends_on macos: :tahoe

  app "sandcastle.app"
  binary "#{appdir}/sandcastle.app/Contents/MacOS/sandcastle"

  zap trash: [
    "~/.config/sandcastle",
    "~/Library/Application Support/sandcastle",
  ]

  caveats <<~EOS
    sandcastle also needs Apple's `container`, which is not in Homebrew:
      https://github.com/apple/container/releases
    Then run `sandcastle init` once and `sandcastle doctor` to check the setup.
    Do not also install the formula cburkhal/tap/sandcastle: both provide the
    `sandcastle` command.
    `brew uninstall` leaves the box image, networks and volumes in `container`,
    and the line `anchor "sandcastle/*"` in /etc/pf.conf.
  EOS
end
