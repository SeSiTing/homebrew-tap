# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.53"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.53/siti-cli_2.0.53_darwin_arm64.tar.gz"
      sha256 "a01ecbe6f6a98816cf19c028c45647a91640d2724aa79065425767d9f558e3b0"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.53/siti-cli_2.0.53_darwin_amd64.tar.gz"
      sha256 "04893a34777162dd67bcddc354da75d0fd00c3b69f14d38b963054b34ed7c95a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.53/siti-cli_2.0.53_linux_arm64.tar.gz"
      sha256 "d8f1b7b7593d232b1c8e741a65dbc590899cdddd2f774fa7de96871060331f8a"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.53/siti-cli_2.0.53_linux_amd64.tar.gz"
      sha256 "fea3588873516037d0e56cc4c4bea2f33d93f2f04ae3733b49a3a3f6ed625eed"
    end
  end

  def install
    bin.install "siti"
    zsh_completion.install "completions/_siti"
    bash_completion.install "completions/siti.bash" => "siti"
    fish_completion.install "completions/siti.fish" if File.exist?("completions/siti.fish")
  end

  def caveats
    "首次安装后运行 siti init zsh --auto 并重新加载 shell 配置。"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/siti --version")
  end
end
