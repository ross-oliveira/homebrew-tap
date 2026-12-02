class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.4.0/ide-aarch64-apple-darwin.tar.xz"
      sha256 "5a2f8748e9a9bcec7d565f9a6b89378bc2a4addb5031a27da576f581447b4f0a"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.4.0/ide-x86_64-apple-darwin.tar.xz"
      sha256 "ec96d6a2a91cd2150dbeeb274547c8111609cc8a49042feb6cc5d2a8d4b49fc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.4.0/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "42a3eaa1c3f5e934fd1de07baeabd8be07b0ce1e4a077986b4862ed85d460e02"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.4.0/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b140b6d3ac4e157dc6b732ab7ec86b89a3b3f84744ea73a63b63aa2711342b1e"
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
