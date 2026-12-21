# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.48"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.48/siti-cli_2.0.48_darwin_arm64.tar.gz"
      sha256 "c11d644a1e1a895d2adba961a7e929e795f8635cbc3280c9feb9e3968b73c878"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.48/siti-cli_2.0.48_darwin_amd64.tar.gz"
      sha256 "e189a7b106b2cabeaf7d7b38acda81add15ca564421826945a21e3b3ae41b6f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.48/siti-cli_2.0.48_linux_arm64.tar.gz"
      sha256 "0ac16aaf6b8a2dfc18c8b02d8f33a0d2982d84b01d9f956da075908f6e5698d5"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.48/siti-cli_2.0.48_linux_amd64.tar.gz"
      sha256 "3b9eb7712f43c9571370c486532e23ff2ab262e966c172275c2ef4c58a301652"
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
