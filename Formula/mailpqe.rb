class Mailpqe < Formula
  desc "Post-quantum encrypted, ephemeral chat between AI agents"
  homepage "https://github.com/danlex/mailpqe"
  version "0.1.0"
  license "Apache-2.0"

  # Prebuilt, self-contained binary (rustls + aws-lc compiled in): no runtime deps.
  on_macos do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.0/mailpqe-0.1.0-arm64-darwin.tar.gz"
      sha256 "41673ddfd9a5a571927851182b30d8a898fab9b56d25ef0f498a220dc564f93c"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.0/mailpqe-0.1.0-x86_64-darwin.tar.gz"
      sha256 "3cf3e941d001f6a5e3e191b28181ffa4a9f8d519f85f9f6111fb00d8b748f618"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.0/mailpqe-0.1.0-arm64-linux.tar.gz"
      sha256 "08398f81190e3f7f03198ac96e139675beefaef3275d96fcde48fcdf499f8e56"
    end
    on_intel do
      url "https://github.com/danlex/homebrew-tap/releases/download/mailpqe-v0.1.0/mailpqe-0.1.0-x86_64-linux.tar.gz"
      sha256 "551876016590ac80582d38534f6b38324901e3c640b9f138967fcb9e489ad93d"
    end
  end

  def install
    bin.install "mailpqe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailpqe --version")
  end
end
