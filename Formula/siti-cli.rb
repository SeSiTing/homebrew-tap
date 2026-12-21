# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.49"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.49/siti-cli_2.0.49_darwin_arm64.tar.gz"
      sha256 "e1595aa72cbb933ed050a686acab157480506b067ec0f49c81ffdb79f8024297"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.49/siti-cli_2.0.49_darwin_amd64.tar.gz"
      sha256 "c57f1875c24ade2a8cc19e31e1e3583436f7f2e2738b79ec9807b0de30b8e5d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.49/siti-cli_2.0.49_linux_arm64.tar.gz"
      sha256 "b882b868e85c45fffedd7e645d33fb174f5f0d573f081eb492b3930e4f5c4900"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.49/siti-cli_2.0.49_linux_amd64.tar.gz"
      sha256 "255c603dc5f5de4fcda0f20875038f27c4bf9519e294d17e25c4c1a86c363cf2"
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
