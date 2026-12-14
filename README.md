# scripts

Random assortment of scripts.

- `bin/cheat` — cheat.sh lookup.
- `bin/colors` — colour palette (256) dump.
- `bin/crypto` — btc/eth/ltc prices.
- `bin/myip` — ip information.
- `bin/notify` — notifications test.
- `bin/qr` — text or url to terminal qr code.
- `bin/wiki` — wikipedia summary.

## Install

```nix
inputs.scripts.url = "github:goon/scripts";
inputs.scripts.inputs.nixpkgs.follows = "nixpkgs";
# then: inputs.scripts.packages.${system}.default
```
