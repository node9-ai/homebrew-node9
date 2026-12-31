class Node9 < Formula
  desc "IAM for your AI agents: decide what each one may do, and keep the record"
  homepage "https://github.com/node9-ai/node9-proxy"
  url "https://registry.npmjs.org/@node9/proxy/-/proxy-2.106.1.tgz"
  sha256 "6f5f170d423f4e3a690b6beea336b840528d6ce62d1e70c0e54f76ed56b13750"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      node9 sends anonymous usage counts once a day it runs: a random install ID,
      OS, version and detected agents. No code, commands or paths.
      Turn off: node9 telemetry off, or set NODE9_NO_TELEMETRY=1
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/node9 --version")
  end
end
