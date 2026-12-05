#!/usr/bin/env bash
set -euxo pipefail


target="${1:-dry-activate}"
cmd='nixos-rebuild --flake . --sudo'

deploy() {
	$cmd --target-host "$1" "$target"
}

hosts=(
	taiyi.home.nevi.network
	athebyne.inf.nevi.network
	giausar.prx.nevi.network
	alrakis.prx.nevi.network
	fafnir.priv.nevi.network
)

for host in "${hosts[@]}"; do
	deploy "$host" &
done

wait
