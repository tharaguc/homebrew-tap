# tharaguc/sakkiのリリース時に自動生成される。直接編集しない。
class Sakki < Formula
  desc "Pick a recent command from your shell history"
  homepage "https://github.com/tharaguc/sakki"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.2.0/sakki_0.2.0_darwin_arm64.tar.gz"
      sha256 "e8fb7f3e45d53297df7f45affdd1444ecb62b73b79a82fcf564dcb772b3044a6"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.2.0/sakki_0.2.0_darwin_amd64.tar.gz"
      sha256 "d44b252525de62c09d29d2971024d0514929cd422d6c7c43f84e0ac0d8ea60cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.2.0/sakki_0.2.0_linux_arm64.tar.gz"
      sha256 "25ca43ffeb2473204f8efe25af045d93e3be0f1cca8ae6997afb533ea6e6d28f"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.2.0/sakki_0.2.0_linux_amd64.tar.gz"
      sha256 "4e69b12c38a9dd87336be44b32607eb4408f81eb0559c69bfb14f2a7adfbe4e1"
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
