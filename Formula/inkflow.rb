class Inkflow < Formula
  desc "Local-first hand-drawn whiteboard with a local server and MCP"
  homepage "https://github.com/Akashdeep-Patra/inkflow"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.0/inkflow-darwin-arm64"
      sha256 "93cbf335fa0afc28fb7a30148404540e3a6021668b97e7a24f6672e5b6bb24aa"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.0/inkflow-darwin-x64"
      sha256 "580bc0aba711928fcd76f91ef0daadb75f576ecc43ea8fa49c5383d44bbf7dee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.0/inkflow-linux-arm64"
      sha256 "8218e89822953bca97ac975fe7e5b80aa26930fa6ee018fea191a4141c3d6435"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.0/inkflow-linux-x64"
      sha256 "149c4e6eb1a9a357ff888f17b0375140f20345f3a187063d0413be4122207038"
    end
  end

  def install
    bin.install Dir["inkflow-*"].first => "inkflow"
    chmod 0755, bin/"inkflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inkflow --version")
  end
end
