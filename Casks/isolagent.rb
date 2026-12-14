cask "isolagent" do
  version "1.15.0"
  sha256 "74303b09f7b765f40161101d496ad9b84e45fbde35faef83761b53ce4293ebd2"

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
