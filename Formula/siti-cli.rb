# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.47"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.47/siti-cli_2.0.47_darwin_arm64.tar.gz"
      sha256 "65cafd04b9dbb9cd0da7ba966428c15125e5e218a8119ed194d4785d45130139"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.47/siti-cli_2.0.47_darwin_amd64.tar.gz"
      sha256 "a3b41d319abd4d5b3be800030b2eaf84a3e062b075b37e813a9a288ae194c033"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.47/siti-cli_2.0.47_linux_arm64.tar.gz"
      sha256 "659f6926812c5dd18b007288c87684a451dbcd045a9c29fb0e8fc5497fcfc443"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.47/siti-cli_2.0.47_linux_amd64.tar.gz"
      sha256 "f597b8f1fafca360884a1b1d7f511c69cf4d0d7dd682e654356b7da980dd2db1"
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
