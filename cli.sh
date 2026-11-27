#!/bin/sh
# Usage: ./cli.sh [mainnet|testnet] <bitcoin-cli arguments...>
# The network defaults to mainnet when omitted.

NETWORK=mainnet
case "$1" in
  mainnet|testnet)
    NETWORK="$1"
    shift
    ;;
esac

cd "$(dirname "$0")" || exit 1

if [ -t 0 ]; then
  docker compose -f "docker-compose.$NETWORK.yml" exec opcatlayer \
    bitcoin-cli -datadir=/data/ -conf="/data/bitcoin.$NETWORK.conf" "$@"
else
  docker compose -f "docker-compose.$NETWORK.yml" exec -T opcatlayer \
    bitcoin-cli -datadir=/data/ -conf="/data/bitcoin.$NETWORK.conf" "$@"
fi
