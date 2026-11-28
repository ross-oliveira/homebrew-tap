class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.1.1/ide-aarch64-apple-darwin.tar.xz"
      sha256 "1b54726a73d1fc6734f943eed9d832dee1434895cd7af1440df7008c26acab9c"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.1.1/ide-x86_64-apple-darwin.tar.xz"
      sha256 "d279db71b801ad99a8db148a0b25d5d1d191e704d7354b42ee5c9600a6cf7b9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.1.1/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "efe9d2d9092a17346d21b3420cee7d6b88b127c4952c08783c8e4c6e0987156b"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.1.1/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "01d181c61ada80dc4fd8b153a15bd6342142a9c75ffdeda68d8f7e9cbe4cf7df"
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
