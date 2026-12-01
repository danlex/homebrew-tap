class SovraynMesh < Formula
  desc "Private, self-hosted, OpenAI-compatible LLM mesh across your own machines"
  homepage "https://github.com/danlex/sovrayn-mesh"
  url "https://github.com/danlex/homebrew-tap/releases/download/v0.81.0/sovrayn-mesh-0.81.0-darwin-arm64.tar.gz"
  sha256 "15362bb766230ec11c431a3de20fc287d921b67b8aedc5b9ac5e5e4c4986c79a"
  version "0.81.0"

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
