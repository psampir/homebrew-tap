cask "suiteprojects-timesheets" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.7"
  sha256 arm:   "887c40c4751e2878548ad212cf9a3ae9b3996d79cae15bac9a5ee1bde6acf4e1",
         intel: "4ed22f9bc0ef943f0b6d9c57a74908a62381a912cd061467d2822f5e834d1dbb"

  url "https://github.com/psampir/suiteprojects-timesheets-mcp/releases/download/v#{version}/suiteprojects-timesheets-darwin-#{arch}"
  name "SuiteProjects Timesheets MCP"
  desc "MCP server that fills SuiteProjects Pro timesheet drafts"
  homepage "https://github.com/psampir/suiteprojects-timesheets-mcp"

  depends_on :macos

  # The download is a bare executable, not an archive.
  container type: :naked

  # The staged file carries the platform suffix. Link it under the plain command name.
  binary "suiteprojects-timesheets-darwin-#{arch}", target: "suiteprojects-timesheets"

  zap trash: "~/.suiteprojects-mcp"

  caveats <<~EOS
    Run suiteprojects-timesheets setup once. It extracts the browser extension to ~/.suiteprojects-mcp/extension and prints an MCP client snippet using this binary path.
    Load that folder as an unpacked extension in a Chromium based browser (Developer mode), pin it, sign in to SuiteProjects Pro, and open a weekly timesheet.
    Point your MCP client at the binary and restart it. See the homepage for the full setup steps.
  EOS
end
