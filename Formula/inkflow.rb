class Inkflow < Formula
  desc "Local-first hand-drawn whiteboard with a local server and MCP"
  homepage "https://github.com/Akashdeep-Patra/inkflow"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.5.0/inkflow-darwin-arm64"
      sha256 "e27786ca94e716aff47b3e327379f2452996716a94e2b109d697ca2f60bb9b48"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.5.0/inkflow-darwin-x64"
      sha256 "cf27e1909545039406e699c0d834c9636fadc387d41f413385b5f1fdd35cc408"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.5.0/inkflow-linux-arm64"
      sha256 "da69eb766ed0784359313732f1a9a9f702ace3569ccd18b14a644eea999afc3a"
    else
      url "https://github.com/Akashdeep-Patra/inkflow/releases/download/v1.5.0/inkflow-linux-x64"
      sha256 "0e0aa73b2b84989f3ec3fb541d1821832f8f7b4d240642eef7ad82d0d65869b3"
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
