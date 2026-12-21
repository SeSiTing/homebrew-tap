# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.46"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.46/siti-cli_2.0.46_darwin_arm64.tar.gz"
      sha256 "34d232a5bc342a64d9565fc30367376793ba61f64deba90964acbb76e7a52c13"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.46/siti-cli_2.0.46_darwin_amd64.tar.gz"
      sha256 "d12a8f4ce946fa4d67464af078cdd0890e0e200a27bfdca0ef68403649a3e21a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.46/siti-cli_2.0.46_linux_arm64.tar.gz"
      sha256 "a4a1ea87357cd6badb8629048602931d794718d67a57e6a767785c7806cb3396"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.46/siti-cli_2.0.46_linux_amd64.tar.gz"
      sha256 "eb90c3451657271825c35ed614624199be1961c898ed795864ff0d4a17acf0a6"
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
