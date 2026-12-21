# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.50"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.50/siti-cli_2.0.50_darwin_arm64.tar.gz"
      sha256 "cf874d6ba4f8844599ee073129d97585569554d2323248970191f5f83fd4007a"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.50/siti-cli_2.0.50_darwin_amd64.tar.gz"
      sha256 "44eb7ab0f8a9757942fa0ee3680832a61daf0f326369a515099d62ca85f65da6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.50/siti-cli_2.0.50_linux_arm64.tar.gz"
      sha256 "697e9d47b4d2cd431ea923432cfac26bfef53062c101c2c7212a9ca45ea06641"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.50/siti-cli_2.0.50_linux_amd64.tar.gz"
      sha256 "cb6ed416d475c89929d336fa4f3504d66fec0a6cd065cb1e6adc2e8ba32a8cb7"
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
