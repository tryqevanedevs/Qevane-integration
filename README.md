# Qevane integration

Cross-repository integration harness exercising real Qevane API, SDK, Archive and Node worker against a synthetic local RPC fixture.

Part of [Qevane Engineering](https://github.com/tryqevanedevs), targeting [@Enter_Elysium](https://x.com/Enter_Elysium).

## Run locally

```sh
bash scripts/prepare.sh
bash scripts/run.sh
```

## Boundaries

Runs a synthetic local chain only. No Elysium connectivity or real chain authentication is asserted. Dependency checkouts are commit pinned. Requires Node 22, Go 1.22+, Git and Bash.

[Design notes](docs/ARCHITECTURE.md) · [Security](SECURITY.md)
