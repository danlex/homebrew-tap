class SovraynMesh < Formula
  desc "Private, self-hosted, OpenAI-compatible LLM mesh across your own machines"
  homepage "https://github.com/danlex/sovrayn-mesh"
  url "https://github.com/danlex/homebrew-tap/releases/download/v0.82.1/sovrayn-mesh-0.82.1-darwin-arm64.tar.gz"
  version "0.82.1"
  sha256 "e88997366c2b489c84292887d7660c80548579dbaa11119725d807f4d556fa3a"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/sovrayn-mesh"
    # Homebrew rewrites the install-name ID of every Mach-O dylib it installs,
    # which changes the bytes the native runtime's manifest checksums and makes
    # `sovrayn-mesh serve` fail with "native runtime file checksum mismatch".
    # Keep the runtime in a tar (opaque to Homebrew's relocation pass) and unpack
    # it in post_install, which runs after that pass.
    libexec.mkpath
    system "tar", "-cf", libexec/"native-runtimes.tar", "-C", "lib/sovrayn-mesh", "native-runtimes"
  end

  def post_install
    dest = lib/"sovrayn-mesh"
    rm_r dest/"native-runtimes" if (dest/"native-runtimes").exist?
    dest.mkpath
    system "tar", "-xf", libexec/"native-runtimes.tar", "-C", dest
    quiet_system "xattr", "-dr", "com.apple.quarantine", prefix
  end

  test do
    assert_match "sovrayn-mesh #{version}", shell_output("#{bin}/sovrayn-mesh --version")
  end
end
