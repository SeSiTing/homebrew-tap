# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.51"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.51/siti-cli_2.0.51_darwin_arm64.tar.gz"
      sha256 "8bb9e9bbf16bb420ce7e01d5042f505600203c9c34b9a882209a2aaefa1b8e9d"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.51/siti-cli_2.0.51_darwin_amd64.tar.gz"
      sha256 "42668691b45211fb1ea42fb6ec7cae92bce75a5486a8373a090d9cbe4f911cef"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.51/siti-cli_2.0.51_linux_arm64.tar.gz"
      sha256 "a50a2854a4bc132bc383e1b02c793d1412b3936d47a49ebd2e26318b81b21684"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.51/siti-cli_2.0.51_linux_amd64.tar.gz"
      sha256 "4a661935f61d890cce7a0ade4943b87eabfde1bc4fdd064e2bf54ed43d4ac1e4"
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
