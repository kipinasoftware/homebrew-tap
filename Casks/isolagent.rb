cask "isolagent" do
  version "1.10.0"
  sha256 "3c4f69f97ca9cc36cffa87a100732323a8601c86c59603a7e660681023b49189"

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
