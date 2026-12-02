class Mornigo < Formula
  desc "Mornigo read-only SD card synchronisation client"
  homepage "https://mornigo.com"
  url "https://github.com/fgrzelak/homebrew-mornigo/releases/download/v0.2.3/mornigo-0.2.3.mjs"
  sha256 "b69fc38c6bbb39923a88527fd59572cd159c85c9178bdc0939c8b8f5504c5cf7"
  version "0.2.3"
  depends_on :macos
  depends_on "node@24"
  def install
    libexec.install "mornigo-0.2.3.mjs" => "mornigo.mjs"
    (bin/"mornigo").write <<~SH
      #!/bin/sh
      exec "#{Formula["node@24"].opt_prefix}/bin/node" "#{libexec}/mornigo.mjs" --homebrew "#{HOMEBREW_PREFIX}/bin/brew" "$@"
    SH
    (bin/"mornigo").chmod 0755
  end
  service do
    run [opt_bin/"mornigo", "--service", "watch"]
    keep_alive false
    log_path var/"log/mornigo.log"
    error_log_path var/"log/mornigo.log"
    stop_timeout 15
  end
  test do
    assert_match "0.2.3", shell_output("#{bin}/mornigo --version")
  end
end
