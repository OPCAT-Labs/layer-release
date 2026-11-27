# layer-release

Run an OPCAT Layer node with Docker. Each network has its own compose file and
its own config file:

| Network | Compose file                 | Config file                 | P2P port | RPC port |
| ------- | ---------------------------- | --------------------------- | -------- | -------- |
| mainnet | `docker-compose.mainnet.yml` | `data/bitcoin.mainnet.conf` | 18444    | 18443    |
| testnet | `docker-compose.testnet.yml` | `data/bitcoin.testnet.conf` | 28444    | 28443    |

Before starting, change `rpcuser` and `rpcpassword` in the config file.

The RPC port is published on `127.0.0.1` only, so the RPC is reachable from
inside the container (`./cli.sh`) and from the host, not from other machines.
To reach it from elsewhere, change the port mapping in the compose file.

## Run

Mainnet:

```
docker compose -f docker-compose.mainnet.yml up -d

./cli.sh getblockchaininfo

docker compose -f docker-compose.mainnet.yml down
```

Testnet:

```
docker compose -f docker-compose.testnet.yml up -d

./cli.sh testnet getblockchaininfo

docker compose -f docker-compose.testnet.yml down
```

`./cli.sh` takes an optional network name as its first argument and defaults
to mainnet.

Both networks keep their chain data under `./data` (mainnet in the directory
root, testnet in `testnet3/`) and can run side by side.
