# kirby-toml

An example TOML parser written in [Kirby](https://github.com/kirbylang/kirbylang).

## Setup

1. Install the Kirby CLI [krb](https://kirbylang.github.io/kirbylang/cli.html#installation)

## Running

```shell
krb run -- kirby.project.toml
krb run bin/main.krb kirby.project.toml
cat kirby.project.toml | krb run
```

## Examples

```shell
krb example krb-project-config
```

## Tests

Tests are located in [`tests/`](./tests/).

### Scripts

- `just test [filter]` Run tests
- `just test-update [filter]` Update test snapshot/s
- `just new-test path/to/name-of-test` Create a new test
- `just find-tests-valid` Find tests that are valid test cases (exit code == 0)
- `just find-tests-invalid` Find tests that are invalid/error test cases (exit code != 0)
