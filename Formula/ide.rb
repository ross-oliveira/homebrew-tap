class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.2.0/ide-aarch64-apple-darwin.tar.xz"
      sha256 "6e3354483654d4e86a57ff695083a6555d6256c923821fec01cff79ec5bf3781"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.2.0/ide-x86_64-apple-darwin.tar.xz"
      sha256 "405db8b90ed2c430219191b4a222d524ab054e09c696b358dbe084e53dca3f0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.2.0/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f69063c51c223db36d1ae26d6d6b81b78ca927917c1cdbbb883ab911ba89a952"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.2.0/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cae14d1e753bd25f51ce097fef819880e29ac6a0af304eaaf40be80f68a250f0"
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
