# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.58"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.58/siti-cli_2.0.58_darwin_arm64.tar.gz"
      sha256 "48f5a2fb8d8189757d36f0d898dcc2233bc8697ada0e1b6ca0e83549e5f8abb4"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.58/siti-cli_2.0.58_darwin_amd64.tar.gz"
      sha256 "c73574bfa153968773e460cd1f443cd69b05dacff38561c1ab728d007437887a"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.58/siti-cli_2.0.58_linux_arm64.tar.gz"
      sha256 "b2216eb11e8b5db96d0569b988696d0f7b3ec23b443d09012916e81a60106f4c"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.58/siti-cli_2.0.58_linux_amd64.tar.gz"
      sha256 "0666bfaceb885afe76b5190780b806a9ecd627edce019f4efcc73d94880afe8e"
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
