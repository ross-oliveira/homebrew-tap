class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.6.1/ide-aarch64-apple-darwin.tar.xz"
      sha256 "419709140afdb28ad7f8046882032af54834e555332584cb5c3cea1c69a68716"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.6.1/ide-x86_64-apple-darwin.tar.xz"
      sha256 "05efa671ef59073cf4905e2959cb9b27304b572fc5d37936c95feed51bf59a0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.6.1/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "99ce2134c9f6b0471634cab7385a2ae88b4661758f8f56e77f9044a112ade57c"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.6.1/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f0dc95e0ba67de5d4b5bb1a4b0246288d0c72edf4b87faab6f0cd69594b12575"
    end
  end

  def install
    bin.install "ide"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ide --version")
  end
end
