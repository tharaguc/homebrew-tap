# tharaguc/sakkiのリリース時に自動生成される。直接編集しない。
class Sakki < Formula
  desc "Pick a recent command from your shell history"
  homepage "https://github.com/tharaguc/sakki"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.3.0/sakki_0.3.0_darwin_arm64.tar.gz"
      sha256 "ef7ff4080c20fcd3b422e6e3e45b26503046c485c705470e02a85fad9c4b7a41"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.3.0/sakki_0.3.0_darwin_amd64.tar.gz"
      sha256 "bf6266c2de2fb0c65629986a6e92e128ce54e2cb3a0e849a3bf4a923a7598b37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.3.0/sakki_0.3.0_linux_arm64.tar.gz"
      sha256 "49ff03e8a1f45bb0a29b388c915bc4d86e5b7424453c12d2ecf60d4203a78608"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.3.0/sakki_0.3.0_linux_amd64.tar.gz"
      sha256 "c0eefe9068e3598cd4783250c00c8a3dc6c8954ee68bbdd492d5e33b6a0f6913"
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
