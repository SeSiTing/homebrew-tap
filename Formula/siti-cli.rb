# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.56"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.56/siti-cli_2.0.56_darwin_arm64.tar.gz"
      sha256 "4f4f8ff1cdc9f6d5e541805100c3ba3bb7ab34050d4a0a31dd7c39f612c16cd0"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.56/siti-cli_2.0.56_darwin_amd64.tar.gz"
      sha256 "4e5479a31d764217cacb223675fb17b3d05c7439db6ead208203d9fc1e2372b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.56/siti-cli_2.0.56_linux_arm64.tar.gz"
      sha256 "149c2ba9ff213085491bdae0cf472630cacc626d243f041cb3c5a5c75c4b18dd"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.56/siti-cli_2.0.56_linux_amd64.tar.gz"
      sha256 "8708a875edae80a6600b71e572d7ae66b87e62e8381f9f8b45b0e53effa070ba"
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
