class Ide < Formula
  desc "Keyboard-only terminal workspace: editor, git UI, dev servers and shells as tabs"
  homepage "https://github.com/ross-oliveira/ide"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.7.0/ide-aarch64-apple-darwin.tar.xz"
      sha256 "5286c28a25d3f31f8bd89c01570433d8188cb2810a7b4312afe736e8bee77a01"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.7.0/ide-x86_64-apple-darwin.tar.xz"
      sha256 "f3e12f61603c24b1a4d91139afbad2effef2aaa0143e9df0027f597cac7747d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.7.0/ide-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aed7c17af83093e6fb74a8e761699f7ec371f83c33f6a9a93483c9cf83adb31c"
    end
    on_intel do
      url "https://github.com/ross-oliveira/ide/releases/download/v0.7.0/ide-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "216fe7b689ff7c9a2b73eb2ccd75f21330e3674f2cfdaaa9a5d742057629e7f0"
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
