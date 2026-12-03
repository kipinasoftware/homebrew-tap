cask "isolagent" do
  version "1.11.1"
  sha256 "9f8aaebc3431f26d5a70bd39b354e5f58311dd05831398878945c60a14530301"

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
