# typed: false
# frozen_string_literal: true

# Open protocol and client for coding agent sessions.
class Sessionpipe < Formula
  desc "Open protocol and client for what your coding agents are doing"
  homepage "https://sessionpipe.org"
  url "https://registry.npmjs.org/sessionpipe/-/sessionpipe-0.20.0.tgz"
  sha256 "70e6ef1c4aa736e42c91a16bcaaa8154ece29c8148b501494e54bab3537ed7d2"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sessionpipe").write <<~EOS
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{opt_libexec}/dist/cli.js" "$@"
    EOS
    chmod 0755, bin/"sessionpipe"
  end

  def caveats
    <<~EOS
      To hook your coding agents locally (nothing sent anywhere):
        sessionpipe install

      Or pair with a receiver in one step:
        sessionpipe connect your-receiver.example

      After `brew upgrade sessionpipe`, refresh hooks and restart the daemon:
        sessionpipe update
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessionpipe --version")
  end
end
