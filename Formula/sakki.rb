# tharaguc/sakkiのリリース時に自動生成される。直接編集しない。
class Sakki < Formula
  desc "Pick a recent command from your shell history"
  homepage "https://github.com/tharaguc/sakki"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.2/sakki_0.1.2_darwin_arm64.tar.gz"
      sha256 "d7079162b2ca3f460210bf5fd756daf3bccc27eb4e5298c1e85b210c52e0e3d4"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.2/sakki_0.1.2_darwin_amd64.tar.gz"
      sha256 "0c8d8c8c84e753e2d2fe8a17a7ac2c0a43be8380c2bd46f2062e4dc0a39ec497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.2/sakki_0.1.2_linux_arm64.tar.gz"
      sha256 "df65be1066a2813c0d0aee119c9a2d1ca4693884fd8846a6c47597af19e6faeb"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.2/sakki_0.1.2_linux_amd64.tar.gz"
      sha256 "59c4251cb65cebb16925fbb6c1b05bbba00fadea33a7eed31860ba0828943803"
    end
  end

  def install
    bin.install "sakki"
  end

  def caveats
    <<~EOS
      ==================================================
        あと1ステップ / One more step:

            sakki setup

        Ctrl+R で使えるようになります / Enables Ctrl+R
      ==================================================
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sakki --version")
    assert_match "bindkey", shell_output("#{bin}/sakki init zsh")
  end
end
