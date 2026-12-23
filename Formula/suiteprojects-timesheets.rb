class SuiteprojectsTimesheets < Formula
  desc "MCP server that fills SuiteProjects Pro timesheet drafts"
  homepage "https://github.com/psampir/suiteprojects-timesheets-mcp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.9/suiteprojects-timesheets-darwin-arm64"
      sha256 "619466504de903ca77d6cdfce8baa30aeac1189025f6aa0167188df648102e01"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.9/suiteprojects-timesheets-darwin-amd64"
      sha256 "c6ca3a28663f162812d5b12d3380732d1ebb06f1b8be570c3d16425d27c1ef50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.9/suiteprojects-timesheets-linux-arm64"
      sha256 "56498ab537ed6b594861ec9ab7ee2afe6588a87fa6ed699c110927266071fbff"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.9/suiteprojects-timesheets-linux-amd64"
      sha256 "15d084d0839ca54bf08dc2c6d24ddacdaf5017cbe0c13531973952e5adbd30d0"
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
