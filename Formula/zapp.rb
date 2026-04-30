class Zapp < Formula
  desc "Flash ZSA keyboards from your terminal"
  homepage "https://github.com/zsa/zapp"
  version "1.0.0"
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/zsa/zapp/releases/download/v1.0.0/zapp-macos-aarch64.tar.gz"
      sha256 "62a84af916b4689b79b41dd98cca4166feb4f4470ee9542f06f44137456f4577"
    end
    on_intel do
      url "https://github.com/zsa/zapp/releases/download/v1.0.0/zapp-macos-x86_64.tar.gz"
      sha256 "8d7723cb02045d189496cedf7d41a25309640d73beff47821fc3e6009ee44d85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zsa/zapp/releases/download/v1.0.0/zapp-linux-aarch64.tar.gz"
      sha256 "087b1a41768a1813ccb8e0a5ea079341ea01e139a248d95537f6b06ab29541d2"
    end
    on_intel do
      url "https://github.com/zsa/zapp/releases/download/v1.0.0/zapp-linux-x86_64.tar.gz"
      sha256 "695a2afef9477b685726d117686dc0c47526669581406bc9dc915dc91a6f79b2"
    end
  end

  def install
    bin.install "zapp"
  end

  def caveats
    on_linux do
      <<~EOS
        Linux users need udev rules to access ZSA USB devices without root.
        Download and install them with:
          curl -fsSLo /tmp/50-zsa.rules https://raw.githubusercontent.com/zsa/zapp/v#{version}/udev/50-zsa.rules
          sudo install -m 0644 /tmp/50-zsa.rules /etc/udev/rules.d/50-zsa.rules
          sudo udevadm control --reload-rules
          sudo udevadm trigger
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zapp --version")
  end
end
