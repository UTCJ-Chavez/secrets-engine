# Demo

## Run the unit tests from the published image

The `Test Image` workflow builds the unit tests of the SDK into a container
image and publishes it to GitHub Container Registry on every merge to `main`.

```console
docker run --rm ghcr.io/utcj-chavez/secrets-engine-tests:latest
```

Each package prints `ok` when its tests pass.

## Use a secret reference

Store a secret and pass it to a container with an `se://` reference. The
value never appears in the `docker run` command.

```console
docker pass set foo=Hello-from-Secrets-Engine
docker run --rm -e FOO=se://foo alpine sh -c 'echo $FOO'
```

On Windows CMD, use double quotes: `sh -c "echo $FOO"`.
