class Node9 < Formula
  desc "IAM for your AI agents: decide what each one may do, and keep the record"
  homepage "https://github.com/node9-ai/node9-proxy"
  url "https://registry.npmjs.org/@node9/proxy/-/proxy-2.104.1.tgz"
  sha256 "a74795c913603f7600f6472f0d37eae099fcef943b6ca327ff33cf0f18ed5103"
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
