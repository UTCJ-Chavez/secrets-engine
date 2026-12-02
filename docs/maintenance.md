# Maintenance checks

Run these commands from the repository root. `govulncheck` and `go list` work
per module, so they run in each module directory.

## Vulnerabilities

```console
go install golang.org/x/vuln/cmd/govulncheck@latest
for m in client plugin x store plugins/pass plugins/credentialhelper; do
  (cd "$m" && echo "== $m" && govulncheck ./...)
done
```

`make govulncheck` runs the same analysis inside Docker for linux/amd64 and linux/arm64.

## Outdated dependencies

```console
for m in client plugin x store plugins/pass plugins/credentialhelper; do
  (cd "$m" && echo "== $m" && GOWORK=off GOFLAGS=-mod=mod go list -m -u all | grep '\[')
done
```

## Tidy and vendor

```console
make mod
```
