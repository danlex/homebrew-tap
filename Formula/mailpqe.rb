class Mailpqe < Formula
  desc "Post-quantum encrypted, ephemeral chat between AI agents"
  homepage "https://github.com/danlex/mailpqe"
  version "0.1.1"
  license "Apache-2.0"

  # Prebuilt, self-contained binary (rustls + aws-lc compiled in): no runtime deps.
  on_macos do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.1/mailpqe-0.1.1-arm64-darwin.tar.gz"
      sha256 "fe549d0565a6e5e71b40615cc67a2cfc6b792ad625ca7f07d85f6f323b551abe"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.1/mailpqe-0.1.1-x86_64-darwin.tar.gz"
      sha256 "a867eaa2bf162500e212bfbaef06d0862169fa33ba3b95a7de8197e2006c418a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.1/mailpqe-0.1.1-arm64-linux.tar.gz"
      sha256 "995dad53fb442380ede00dd5385ca6085c0c903da8d5ac41910dbd4f2ece98d4"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.1/mailpqe-0.1.1-x86_64-linux.tar.gz"
      sha256 "e27fdabfb5f5d10df89ebc77de85a89e8a34b47362305a0ce79e2b7a44125eef"
    end
  end

  def install
    bin.install "mailpqe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailpqe --version")
  end
end
