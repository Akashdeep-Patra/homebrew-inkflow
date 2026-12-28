class Inkflow < Formula
  desc "Local-first hand-drawn whiteboard with a local server and MCP"
  homepage "https://github.com/Akashdeep-Patra/inkflow"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.1.0/inkflow-darwin-arm64"
      sha256 "3d4d5d9562ed003b76ac1a62d0fe6b2eb257e4eb7c71250c98105ca94f11406b"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.1.0/inkflow-darwin-x64"
      sha256 "72570d10dd2db78995580fb40e2f077b8b2071c39084e7c9f2097ef647509827"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.1.0/inkflow-linux-arm64"
      sha256 "f3b986750b6006a21d608b9e700bb37b568eff730881b127272b834fe10d9e21"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.1.0/inkflow-linux-x64"
      sha256 "4897f22292430d1355f80cb5beb7c562d05a8420a7a63029038ff76bd1f4dd88"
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
