class Inkflow < Formula
  desc "Local-first hand-drawn whiteboard with a local server and MCP"
  homepage "https://github.com/Akashdeep-Patra/inkflow"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.1/inkflow-darwin-arm64"
      sha256 "b73ca131616fd5b50f007d15f1703ddae762f90f7558020c33b6a720d9d7f814"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.1/inkflow-darwin-x64"
      sha256 "995884e54bcdcd26e04833795bebb676fc9fba0058914e19b703df9299abf1cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.1/inkflow-linux-arm64"
      sha256 "2b128b6b6ff8277452aeeef56e478e525ac8154f16558d94151c03899d5b4a07"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.2.1/inkflow-linux-x64"
      sha256 "865c604bc7b70d1b66b2843ff69d007bb67e818a23e9680ce5f55fd44f63d978"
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
