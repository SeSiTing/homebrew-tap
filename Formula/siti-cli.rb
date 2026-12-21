# Generated from the verified GitHub Release archives.
class SitiCli < Formula
  desc "个人命令行工具集"
  homepage "https://github.com/SeSiTing/siti-cli"
  version "2.0.52"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.52/siti-cli_2.0.52_darwin_arm64.tar.gz"
      sha256 "90534b6bb4b4fdaa7aa634de4ac4fe7ef92be21367a51faf697f1584c83b9612"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.52/siti-cli_2.0.52_darwin_amd64.tar.gz"
      sha256 "b11f7e552b65b200398ead533b3ead27c55cabf5e2c2324d82e498472cf42081"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.52/siti-cli_2.0.52_linux_arm64.tar.gz"
      sha256 "0306bda157b85a370a46a5da3fdbe8fb0f0a388a4a3db101bb9e9b61b6176491"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/SeSiTing/siti-cli/releases/download/v2.0.52/siti-cli_2.0.52_linux_amd64.tar.gz"
      sha256 "2b25ce0b0d87df85fd610137e3f9a1fd9d43aff62493261b0bcb16230e9bf758"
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
