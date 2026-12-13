class Syscall < Formula
  desc "Explore Linux system calls from your terminal"
  homepage "https://github.com/guitmz/syscall"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/guitmz/syscall/releases/download/v0.2.3/syscall_v0.2.3_darwin_arm64.tar.gz"
      sha256 "d0e43a353808cc17bd14e8135bae72c1db6704784ca1317ebda05383809363e4"
    end
    on_intel do
      url "https://github.com/guitmz/syscall/releases/download/v0.2.3/syscall_v0.2.3_darwin_amd64.tar.gz"
      sha256 "27f7bd499b77c908d911a8a0b03f5e782de9123605f825cf2135938c27b2daeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/guitmz/syscall/releases/download/v0.2.3/syscall_v0.2.3_linux_arm64.tar.gz"
      sha256 "53b8a190c2e92b09762da3bbb97094502348b2ca74920e93de1d2b8a396e7395"
    end
    on_intel do
      url "https://github.com/guitmz/syscall/releases/download/v0.2.3/syscall_v0.2.3_linux_amd64.tar.gz"
      sha256 "ac6183617b7ea3fe5f473889376e75460161abf8ab4be7d9f4b89229b598ff8a"
    end
  end

  def install
    bin.install "syscall"
    generate_completions_from_executable(bin/"syscall", "completion")
  end

  test do
    assert_match "memfd_create", shell_output("#{bin}/syscall memfd_create --color never")
  end
end
