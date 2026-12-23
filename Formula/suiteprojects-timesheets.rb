class SuiteprojectsTimesheets < Formula
  desc "MCP server that fills SuiteProjects Pro timesheet drafts"
  homepage "https://github.com/psampir/suiteprojects-timesheets-mcp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.11/suiteprojects-timesheets-darwin-arm64"
      sha256 "1bc1a46ad78fe72f2758bd14f8b6088d2d335b0e8359e30b19019dd067581e49"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.11/suiteprojects-timesheets-darwin-amd64"
      sha256 "1275945e0875594d157cd7521b93eaf727e56d44abb24126c03b617b8ebec202"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.11/suiteprojects-timesheets-linux-arm64"
      sha256 "7b2ee264a59079e7918f64ea93679a0cde535d109253fb8e561d10379b228436"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.11/suiteprojects-timesheets-linux-amd64"
      sha256 "706b4a5fa284097c2f6a9f42f4b84f02dee555d77a2fe1abab37f5817e3269fb"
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
