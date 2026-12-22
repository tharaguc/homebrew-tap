class Sakki < Formula
  desc "Pick a recent command from your shell history"
  homepage "https://github.com/tharaguc/sakki"
  url "https://github.com/tharaguc/sakki/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "298fdd7590068e791ba26e7f48ab36f2dad395e9b14c61a4d64fed18ed67e8e9"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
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
