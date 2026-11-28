class Cwk < Formula
  desc "Chatworkをタスク単位で操作するCLI。"
  homepage "https://github.com/tasuku43/cwk"
  if Hardware::CPU.arm?
    url "https://github.com/tasuku43/cwk/releases/download/v0.5.1/cwk_v0.5.1_darwin_arm64.tar.gz"
    sha256 "7361a469669a1d76f9ef265bc49eb070ecbd0683eaebd9a7ba2f716d99d61e5c"
  else
    url "https://github.com/tasuku43/cwk/releases/download/v0.5.1/cwk_v0.5.1_darwin_amd64.tar.gz"
    sha256 "6ba34f445d32e0ea150808f0bd0c8fc9852c3fc1aab83edd8f8cc3ee7c170e4c"
  end

  license "MIT"
  depends_on :macos

  def install
    bin.install "cwk"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "cwk #{version}", shell_output("#{bin}/cwk version")
  end
end
