class SuiteprojectsTimesheets < Formula
  desc "MCP server that fills SuiteProjects Pro timesheet drafts"
  homepage "https://github.com/psampir/suiteprojects-timesheets-mcp"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.8/suiteprojects-timesheets-darwin-arm64"
      sha256 "32acfd149d2d8480cd886981436b6b2d970e3d432887ffbda2aaf44e7877639d"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.8/suiteprojects-timesheets-darwin-amd64"
      sha256 "32e39fa95a25e487d2dcb00023ce0bf355a0e3e66f8e9f556fd895831f4f0322"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.8/suiteprojects-timesheets-linux-arm64"
      sha256 "f2c96898f7aee4a3451b9e2ddab230c3f39f7ffa6cba6f91e51bc79d5b93843b"
    end

    on_intel do
      url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v0.3.8/suiteprojects-timesheets-linux-amd64"
      sha256 "03b1c01b4df59d28b3cb1bd4f5480ec8dcc978a12a64d9fb0865cfa4283d51b6"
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
