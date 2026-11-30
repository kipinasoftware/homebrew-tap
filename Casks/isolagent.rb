cask "isolagent" do
  version "1.8.0"
  sha256 "12862953e1e92e4a2517a6626372dd89fbf909a7c164b1ca0e391b7e3672ca03"

  url "https://github.com/kipinasoftware/isolagent/releases/download/v#{version}/isolagent-v#{version}-darwin-arm64.tar.gz"
  name "isolagent"
  desc "Runs coding agents in microVMs behind an egress allowlist"
  homepage "https://github.com/kipinasoftware/isolagent"

  depends_on arch: :arm64

  # isolagent finds its kernel and initrd next to the real binary, through the symlink.
  binary "isolagent-v#{version}-darwin-arm64/bin/isolagent"

  zap trash: [
    "~/.config/isolagent",
    "~/Library/Application Support/isolagent",
  ]
end
