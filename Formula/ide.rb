class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.5.0/ide-aarch64-apple-darwin.tar.xz"
      sha256 "63c5fa9d0ee0720052fe2fd6fd782aa6671629760a71e69f6c741c5146bd0e11"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.5.0/ide-x86_64-apple-darwin.tar.xz"
      sha256 "7206e1b70a5fa286bd0cf6613fc7ff62e1c1d57a117887e6b2487e2fa5fb1213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.5.0/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bd040094160812f33fa75f204aa6b06bc0a05b4035ee206506a1a3f37578650e"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.5.0/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "335262df0117a485abc7010a31b1d227f5cd6856a3c3dcf3a6725e4bbfa54614"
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
