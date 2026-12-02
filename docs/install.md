# Installing Secrets Engine

| Channel | Install | Uninstall |
|---|---|---|
| Docker Desktop | Included with Docker Desktop, together with `docker pass`. | Uninstall Docker Desktop. |
| Homebrew (macOS) | `brew install docker/tap/secrets-engine@<version>` | `brew uninstall docker/tap/secrets-engine@<version>` |
| winget (Windows) | `winget install -h -v <version> Docker.SecretsEngine` | `winget uninstall Docker.SecretsEngine` |
| apt (Debian, Ubuntu) | `sudo apt-get install docker-secrets-engine docker-secrets-engine-plugins` | `sudo apt-get remove docker-secrets-engine-plugins docker-secrets-engine` |
| dnf (Fedora) | `sudo dnf install docker-secrets-engine docker-secrets-engine-plugins` | `sudo dnf remove docker-secrets-engine-plugins docker-secrets-engine` |

With Docker CE (Docker Engine 29.2.0 or later), enable the user service after installing:

```console
systemctl --user daemon-reload
systemctl --user enable --now docker-secrets-engine.service
```

Disable it before uninstalling:

```console
systemctl --user disable --now docker-secrets-engine.service
```

See the README for details and known limitations.
