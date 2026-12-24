# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.54"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.54/siti-cli_2.0.54_darwin_arm64.tar.gz"
      sha256 "62ea0f575ba727901df3ecfa44051ae136edbe8b0706732e76c99dfab3022012"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.54/siti-cli_2.0.54_darwin_amd64.tar.gz"
      sha256 "876aca7a0f66b5968481e6d3bab9974ad9a581a39dca17b42e5adaa7745209e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.54/siti-cli_2.0.54_linux_arm64.tar.gz"
      sha256 "dd5a8b89586da6df98096fd3998742661d99bf1f0ec74b8e5959e1c34ec04d9e"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.54/siti-cli_2.0.54_linux_amd64.tar.gz"
      sha256 "baf1144c8946c12ce665953a861cc67aa64d8c8e1fe24bb09e11f9811e159135"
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
