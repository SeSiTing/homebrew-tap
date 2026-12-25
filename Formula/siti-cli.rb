# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.57"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.57/siti-cli_2.0.57_darwin_arm64.tar.gz"
      sha256 "8f1c848770b13bcbd357a6cdf1889ca7b1cdfb5cc66fb3189fc078bee6345f86"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.57/siti-cli_2.0.57_darwin_amd64.tar.gz"
      sha256 "52df6d75b253db6ffee4aae7b75c9aaf18cf478a7720f8d076f195d32510ccef"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.57/siti-cli_2.0.57_linux_arm64.tar.gz"
      sha256 "d3b2e140fe22a1beeb75cd2c5e07eb7986450e29393a0ec8111312aaa0e31c72"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.57/siti-cli_2.0.57_linux_amd64.tar.gz"
      sha256 "3ae0816071046f2ba1cf81730008fc29bd543cbb79053b0565d7ce37b1ca1b87"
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
