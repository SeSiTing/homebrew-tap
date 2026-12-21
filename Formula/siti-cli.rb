# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.45"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.45/siti-cli_2.0.45_darwin_arm64.tar.gz"
      sha256 "fbc3a432f7cdb756366160d433d82bb528c91b24602e2d759442bbc9019f74a9"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.45/siti-cli_2.0.45_darwin_amd64.tar.gz"
      sha256 "189911d203fa19d483466f0ab4974f29d29d642595179ea82d80d2725089c469"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.45/siti-cli_2.0.45_linux_arm64.tar.gz"
      sha256 "939d91d2dc8f4c62712c0510b15a0b28fcdc68063cc6d04e9aef0528322e3f03"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.45/siti-cli_2.0.45_linux_amd64.tar.gz"
      sha256 "63e49779f5030a0b164ae6f9639b625d167e83ea1255ee8b74c7842ebfa2decb"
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
