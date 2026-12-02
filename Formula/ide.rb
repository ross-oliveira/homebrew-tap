class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.3.0/ide-aarch64-apple-darwin.tar.xz"
      sha256 "24e9e22705d635f15f82c3f0b6b8e177cafb33992be64e798d9f7803fcf10723"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.3.0/ide-x86_64-apple-darwin.tar.xz"
      sha256 "dcd46c19bc14deffacac5b93aba270cc8dff09816dd0a51f5ff3dab590d7c57a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.3.0/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1d38c1640dfa94ae83aeda4db29d162867031e1789863804db6c045bdb62084"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.3.0/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "942310feb6d9182494b5988ff1cf0eddaf268a9a9e344032551b1a9e323edf2f"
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
