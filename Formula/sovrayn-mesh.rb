class SovraynMesh < Formula
  desc "Private, self-hosted, OpenAI-compatible LLM mesh across your own machines"
  homepage "https://github.com/danlex/sovrayn-mesh"
  url "https://github.com/danlex/homebrew-tap/releases/download/v0.80.0/sovrayn-mesh-0.80.0-darwin-arm64.tar.gz"
  sha256 "a566fe9a5661092122e854591b3c1ff863ec4e24ac32a80a195438c5c015e96e"
  version "0.80.0"

  depends_on :macos
  depends_on arch: :arm64

  def install
    prefix.install "bin", "lib"
    quiet_system "xattr", "-dr", "com.apple.quarantine", prefix
  end

  test do
    assert_match "sovrayn-mesh #{version}", shell_output("#{bin}/sovrayn-mesh --version")
  end
end
