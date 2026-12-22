# tharaguc/sakkiのリリース時に自動生成される。直接編集しない。
class Sakki < Formula
  desc "Pick a recent command from your shell history"
  homepage "https://github.com/tharaguc/sakki"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.1/sakki_0.1.1_darwin_arm64.tar.gz"
      sha256 "3658c86343c4c7ce8273ae4b8e0de031caac709c65d4ab5bb16f2e6ff9ba5559"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.1/sakki_0.1.1_darwin_amd64.tar.gz"
      sha256 "6ae4f1d510f275bcacb0ad3a1a015aab9c7efc3776c91045079822f6f9454323"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.1/sakki_0.1.1_linux_arm64.tar.gz"
      sha256 "da91854f2a89c110f2eb774b81141ff6edfe09d64694d8ad76e5c1d5589ad49d"
    end
    on_intel do
      url "https://github.com/tharaguc/sakki/releases/download/v0.1.1/sakki_0.1.1_linux_amd64.tar.gz"
      sha256 "629b72f1904414b563fd841533b9bc03e95fd69d8c4cbb39092f4d5ac68d7a56"
    end
  end

  def install
    bin.install "sakki"
  end

  def caveats
    <<~EOS
      Add this line to the end of ~/.zshrc:
        eval "$(sakki init zsh)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sakki --version")
    assert_match "bindkey", shell_output("#{bin}/sakki init zsh")
  end
end
