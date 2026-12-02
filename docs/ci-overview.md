# CI overview

| Workflow | What it checks | When it runs |
|---|---|---|
| Unit Tests | Unit tests with `-race` on Linux, macOS and Windows | Push and pull request |
| Lint | Formatting, license headers and static analysis | Push and pull request |
| govulncheck | Known vulnerabilities in Go and dependencies | Push and pull request |
| gomodguard | Allowed dependencies per module | Push and pull request |
| Fuzz | Fuzz targets | Push and pull request |
| Go Work Check | `go.work` and `vendor/` are in sync | Push and pull request |
| Proto Check / Proto Lint | Protobuf files are valid and up to date | Push and pull request |
| AI Review | Copilot review comment on the diff | Pull request |
| Test Image | Builds, publishes and runs the test image | Push to `main` |
