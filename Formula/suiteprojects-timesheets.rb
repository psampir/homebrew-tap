class SuiteprojectsTimesheets < Formula
  desc "MCP server that fills SuiteProjects Pro timesheet drafts"
  homepage "https://github.com/psampir/suiteprojects-timesheets-mcp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.10/suiteprojects-timesheets-darwin-arm64"
      sha256 "58702ea3ccc0a50039b20b6d7ecbfd3d25a76a69ef8e1b19626c5a1e05ac9e03"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.10/suiteprojects-timesheets-darwin-amd64"
      sha256 "e9f2417015a638a87fdb4dde43bf590584106b577f2f90a2e04fcb92d5806f5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.10/suiteprojects-timesheets-linux-arm64"
      sha256 "264d911790c00d9131d90496174626a72285ec857c9d54ab4d5d302bc8de8afe"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.10/suiteprojects-timesheets-linux-amd64"
      sha256 "48913f80d5a6311ad33f0946e56a6c0b898b9f4eeae9bcf41428517bdef75412"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "suiteprojects-timesheets-#{os}-#{arch}" => "suiteprojects-timesheets"
  end

  def caveats
    <<~EOS
      Run suiteprojects-timesheets setup once. It extracts the browser extension to ~/.suiteprojects-mcp/extension and prints an MCP client snippet using this binary path.
      Load that folder as an unpacked extension in a Chromium based browser (Developer mode), pin it, sign in to SuiteProjects Pro, and open a weekly timesheet.
      Point your MCP client at the binary and restart it. See the homepage for the full setup steps.
      If you previously installed the cask with the same name, run `brew uninstall --cask suiteprojects-timesheets` first if brew complains about the name, then install this formula.
    EOS
  end
  test do
    output = shell_output("#{bin}/suiteprojects-timesheets not-a-command 2>&1", 1)
    assert_match "Unknown command", output
  end
end
