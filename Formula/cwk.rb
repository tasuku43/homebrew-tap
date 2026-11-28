class Cwk < Formula
  desc "Chatworkをタスク単位で操作するCLI。"
  homepage "https://github.com/tasuku43/cwk"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tasuku43/cwk/releases/download/v0.5.0/cwk_v0.5.0_darwin_arm64.tar.gz"
      sha256 "2eb8ff703981b2c8c7268bdc31477dd552eb61055e2ed559e7968726f354653a"
    else
      url "https://github.com/tasuku43/cwk/releases/download/v0.5.0/cwk_v0.5.0_darwin_amd64.tar.gz"
      sha256 "5d5db18702194c6142a25a5ddbeb3631f8165c7b5556f816b9db11b18a5d5047"
    end
  end

  def install
    bin.install "cwk"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "cwk #{version}", shell_output("#{bin}/cwk version")
  end
end
