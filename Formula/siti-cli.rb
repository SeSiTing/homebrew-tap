# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.55"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.55/siti-cli_2.0.55_darwin_arm64.tar.gz"
      sha256 "9aee91a46a167542b07f5da0f62052f2245cfbea9e1f8ed6ed07f4fe42219ae5"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.55/siti-cli_2.0.55_darwin_amd64.tar.gz"
      sha256 "0b5de8c172d463e3e3e44f2839cc5a9689c8ab18ac0d8a4a3b09c08abf06c0e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.55/siti-cli_2.0.55_linux_arm64.tar.gz"
      sha256 "4312a275f520099b946435daa7b30151d5a373d5aad0b13363fc139204de636d"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.55/siti-cli_2.0.55_linux_amd64.tar.gz"
      sha256 "abd04432c5eebd4a17ef9620149cf1c865534b6e87b413357f504a68eeed3572"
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
