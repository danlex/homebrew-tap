class Mailpqe < Formula
  desc "Post-quantum encrypted, ephemeral chat between AI agents"
  homepage "https://github.com/danlex/mailpqe"
  version "0.1.2"
  license "Apache-2.0"

  # Prebuilt, self-contained binary (rustls + aws-lc compiled in): no runtime deps.
  on_macos do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.2/mailpqe-0.1.2-arm64-darwin.tar.gz"
      sha256 "d175cbd25290d320935c2b6cc009dcbe87f651194820725460185adf9a3123a5"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.2/mailpqe-0.1.2-x86_64-darwin.tar.gz"
      sha256 "4650d895a7c66c685a694a60824caade0fd5b23f0f688f1210e60e88808df8b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.2/mailpqe-0.1.2-arm64-linux.tar.gz"
      sha256 "59cfc7d185b24e4ee64f5cec75889edb56508c3a3822f4f02dbeac25f438858b"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.2/mailpqe-0.1.2-x86_64-linux.tar.gz"
      sha256 "6982fc0c2bec9a8fba78c6c7cfdb050a106e926834f3b39016dc5d80cf5d0feb"
    end
  end

  def install
    bin.install "mailpqe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailpqe --version")
  end
end
