class Kra < Formula
  desc "Workspace orchestration CLI with state-first guardrails"
  homepage "https://github.com/tasuku43/kra"
  license "MIT"

  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tasuku43/kra/releases/download/v0.8.0/kra_v0.8.0_macos_arm64.tar.gz"
      sha256 "f945401287e3fe250d234bea83cc1150a246fbed4309c1e052df1b6366d97ba5"
    else
      url "https://github.com/tasuku43/kra/releases/download/v0.8.0/kra_v0.8.0_macos_x64.tar.gz"
      sha256 "28128227d60316bd65c586de7051c3d1b27aae9d55c2333fc1df69e09d69a697"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tasuku43/kra/releases/download/v0.8.0/kra_v0.8.0_linux_arm64.tar.gz"
      sha256 "9718c4d5227c8190575015c44664cae2e0ec5dff7c303cdea7a0bfb39ac8d515"
    else
      url "https://github.com/tasuku43/kra/releases/download/v0.8.0/kra_v0.8.0_linux_x64.tar.gz"
      sha256 "3dfacfed1685071c2a2287c2ddb02ab8c0fa9e4fa388b241fabb1e357af66b59"
    end
  end

  def install
    bin.install "kra"
  end

  test do
    system "#{bin}/kra", "version"
  end
end
