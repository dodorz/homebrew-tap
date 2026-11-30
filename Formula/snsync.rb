class Snsync < Formula
  desc "Two-way sync between a Simplenote account and a local Markdown directory"
  homepage "https://github.com/dodorz/snsync"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/dodorz/snsync/releases/download/0.2.2/snsync-0.2.2-darwin-arm64"
      sha256 "f7e69cbe31bbdb26ffe593e5a25fb14b1b78f9794ca701bc1362a8f1d2440758"
    end
    on_intel do
      url "https://github.com/dodorz/snsync/releases/download/0.2.2/snsync-0.2.2-darwin-amd64"
      sha256 "70e523296e051bf3ade916509e3f2ff6c73347ba9bfcd0cd96c00b0db80b13d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dodorz/snsync/releases/download/0.2.2/snsync-0.2.2-linux-arm64"
      sha256 "b36978d60e828cd45fa133adbd52c84fdcd8ce77d1bb1914289e32d961eaeda1"
    end
    on_intel do
      url "https://github.com/dodorz/snsync/releases/download/0.2.2/snsync-0.2.2-linux-amd64"
      sha256 "253395791b9f7d773e39eb55bca5593be5d2023cd68b827c436ae8f8cc5cb305"
    end
  end

  def install
    # The release assets are the bare binaries, named after the platform.
    bin.install Dir["snsync-*"].first => "snsync"
  end

  def caveats
    <<~EOS
      Configuration lives in ~/.config/snsync/config.json. To get started:
        snsync init
        snsync login

      This copy is managed by Homebrew: update it with `brew upgrade snsync`
      rather than `snsync upgrade`, which would replace the Cellar binary.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snsync version")
  end
end
