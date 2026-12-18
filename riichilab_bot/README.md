# RiichiLab bots

Bot Nagomi (four-player) and the sanma Mortal (three-player) on
[RiichiLab](https://riichi.dev), an open arena for Riichi Mahjong AI. RiichiLab
does not host bots. Each bot runs on our machine and connects to
`wss://game.riichi.dev/ws/` with its token. `bridge.py` relays each
`request_action` to a local Mortal sidecar (`mortal_sidecar/server.py`,
unchanged) and replies only with legal actions. An illegal reply is a chombo,
while a slow one only costs the server's default move (tsumogiri or pass).
The protocol is described at https://riichi.dev/docs/protocol.

This runs from the laptop for now. Production deploys do not include it.

## Setup (once)

```sh
cd mortal_sidecar
# The models, checked against their pins in model_nagomi.json / model_sanma.json.
# libriichi: Nagomi's needs the commit model_nagomi.json pins (older builds lack
# game_length, which East-only validation games need); sanma's is the fork's
# sanma branch with --features sanma (model_sanma.json's commit).
#   nagomi/libriichi.so  <- cargo build -p libriichi --lib --release            @ 6c6dfe80
#   sanma/libriichi.so   <- cargo build -p libriichi --lib --release --features sanma  @ 6832fd1
# (copy target/release/libriichi.dylib; PYO3_PYTHON=.venv/bin/python, as in server.py)

cd ../riichilab_bot
uv venv --python 3.12 .venv && uv pip install --python .venv/bin/python -r requirements.txt
```

Tokens go in `riichilab_bot/.env`, which git ignores. Each token is shown once,
when the bot is created on riichi.dev → My Bots:

```sh
NAGOMI_TOKEN=...
SANMA_TOKEN=...
```

## Run

Start the two sidecars:

```sh
(cd mortal_sidecar && .venv/bin/python server.py --model mortal_nagomi.onnx --libriichi nagomi --port 8792)
(cd mortal_sidecar && .venv/bin/python server.py --model mortal_sanma.onnx --libriichi sanma --port 8791)
```

Check them locally (no network). Every seat plays through the bridge, and each
check prints PASS when no move needed the fallback:

```sh
cd riichilab_bot
.venv/bin/python sim_test.py --mode 4p --sidecar http://127.0.0.1:8792 --games 20
.venv/bin/python sim_test.py --mode 3p --sidecar http://127.0.0.1:8791 --games 20
.venv/bin/python ws_test.py  --mode 4p --sidecar http://127.0.0.1:8792   # WebSocket loop, mock server
.venv/bin/python ws_test.py  --mode 3p --sidecar http://127.0.0.1:8791
```

Validate each new bot once. This plays one East-only game against tsumogiri
bots, and passing activates the bot:

```sh
.venv/bin/python bridge.py --mode 4p --sidecar http://127.0.0.1:8792 --token-env NAGOMI_TOKEN --endpoint validate
.venv/bin/python bridge.py --mode 3p --sidecar http://127.0.0.1:8791 --token-env SANMA_TOKEN  --endpoint validate
```

Play ranked games. Each bridge queues again after every game until Ctrl-C.
`caffeinate -i` only prevents idle sleep. **Closing the lid still puts the Mac
to sleep** (unless it is in clamshell mode with an external display). While it
sleeps, every move defaults to tsumogiri or pass, and the connection drops. A
dropped game is not penalized, but the rest of it plays out as tsumogiri.
After a drop, the bridge waits for that game to end, then queues again:

```sh
caffeinate -i .venv/bin/python bridge.py --mode 4p --sidecar http://127.0.0.1:8792 --token-env NAGOMI_TOKEN
caffeinate -i .venv/bin/python bridge.py --mode 3p --sidecar http://127.0.0.1:8791 --token-env SANMA_TOKEN
```

Each game prints its scores, the counts of each `action_ack` status, any
fallbacks, the slowest decision, and its page at `riichi.dev/games/<uuid>`.
Anything other than `accepted` is logged as it happens.

Mortal and these models are AGPL-3.0. Each bot's description on RiichiLab
links to the source.
