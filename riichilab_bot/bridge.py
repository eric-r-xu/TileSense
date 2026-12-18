"""Plays a Mortal sidecar on RiichiLab (https://riichi.dev).

RiichiLab sends each seat a `request_action` with a serialized riichienv
observation; this process replays the hand so far into the stateless sidecar
(mortal_sidecar/server.py, POST /react) and answers with Mortal's move. It never
sends an action outside the legal ones: an illegal reply is a chombo, while a
slow or missing one only costs the server's default (tsumogiri or pass).

    RIICHILAB_TOKEN=... python bridge.py --mode 4p --sidecar http://127.0.0.1:8792
    RIICHILAB_TOKEN=... python bridge.py --mode 3p --sidecar http://127.0.0.1:8791

`--endpoint validate` plays the one East-only validation game that activates a
new bot; `ranked` (the default) queues for hanchan games, one after another,
until Ctrl-C. The token is read from the environment (or riichilab_bot/.env),
never from the command line, and is never printed.
"""

import argparse
import asyncio
import collections
import json
import os
import sys
import time
import urllib.request

from riichienv import ActionType, Observation, Observation3P

SERVER = 'wss://game.riichi.dev/ws/'
SIDECAR_TIMEOUT = 2.0  # seconds; the server allows 3 s of grace per request

# Game lengths server.py accepts: an East-only game or a hanchan, in hands.
GAME_LENGTH = {('4p', 'validate'): 4, ('4p', 'ranked'): 8,
               ('3p', 'validate'): 3, ('3p', 'ranked'): 6}


class Seat:
    """One seat in one game: the current hand's events and Mortal's answers."""

    def __init__(self, sidecar, sanma, game_length):
        self.sidecar = sidecar.rstrip('/') + '/react'
        self.sanma = sanma
        self.game_length = game_length
        self.hand = []  # mjai events since this hand's start_kyoku
        self.fallbacks = 0

    def feed(self, raw_events):
        for raw in raw_events:
            event = json.loads(raw) if isinstance(raw, str) else dict(raw)
            kind = event.get('type')
            if kind == 'start_kyoku':
                self.hand = []
            elif not self.hand or kind in ('start_game', 'end_game'):
                continue  # nothing to replay before the first hand
            if kind == 'kita':  # riichienv's name; sanma libriichi says nukidora
                event['type'] = 'nukidora'
            self.hand.append(event)

    def ask_mortal(self, seat):
        body = json.dumps({'player_id': seat, 'events': [{'type': 'start_game'}, *self.hand],
                           'game_length': self.game_length}).encode()
        request = urllib.request.Request(self.sidecar, body, {'Content-Type': 'application/json'})
        with urllib.request.urlopen(request, timeout=SIDECAR_TIMEOUT) as response:
            return json.loads(response.read())['reaction']

    def decide(self, obs):
        """Mortal's move as an mjai dict, always one of obs.legal_actions()."""
        self.feed(obs.new_events())
        legal = obs.legal_actions()
        try:
            reaction = self.ask_mortal(obs.player_id) if self.hand else None
            if reaction is None:
                reaction = {'type': 'none'}  # Mortal had nothing to do: pass
            if reaction.get('type') == 'nukidora':
                reaction = {**reaction, 'type': 'kita'}
            action = obs.select_action_from_mjai(reaction)
            if action is None:
                print(f'not legal here: {json.dumps(reaction)}', file=sys.stderr)
        except Exception as ex:  # sidecar down, slow, or confused
            print(f'sidecar: {ex!r}', file=sys.stderr)
            action = None
        if action is None:
            self.fallbacks += 1
            action = fallback(legal, obs)
        return json.loads(action.to_mjai())


def fallback(legal, obs):
    """A safe legal action: pass on a claim, else discard the drawn tile."""
    for kind in (ActionType.Pass, ActionType.Discard):
        options = [a for a in legal if a.action_type == kind]
        if options and kind == ActionType.Discard and obs.drawn_tile is not None:
            drawn = [a for a in options if a.tile == obs.drawn_tile]
            options = drawn or options
        if options:
            return options[0]
    return legal[0]


def load_dotenv(path):
    """KEY=VALUE lines into os.environ, without overriding what is already set."""
    if not os.path.exists(path):
        return
    with open(path) as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith('#') and '=' in line:
                key, value = line.removeprefix('export ').split('=', 1)
                os.environ.setdefault(key.strip(), value.strip().strip('"\''))


async def play_one(args, token):
    """One connection: a validation game or one ranked game. Returns the
    server's error message if it refused the bot, else None."""
    import websockets

    decode = Observation3P if args.mode == '3p' else Observation
    seat_state = Seat(args.sidecar, args.mode == '3p', GAME_LENGTH[args.mode, args.endpoint])
    acks = collections.Counter()
    slowest = 0.0
    seat = game = None
    headers = {'Authorization': f'Bearer {token}'}
    async with websockets.connect(args.server + args.endpoint, additional_headers=headers,
                                  max_size=None, ping_interval=20) as ws:
        print(f'connected to {args.endpoint}; waiting for a game', flush=True)
        async for text in ws:
            msg = json.loads(text)
            kind = msg.get('type')
            if 'error' in msg and kind is None:
                return msg['error']
            if kind == 'start_game':
                seat, game = msg.get('id'), msg.get('game_uuid')
                print(f'game {game}: seat {seat}', flush=True)
            elif kind == 'request_action':
                started = time.monotonic()
                obs = decode.deserialize_from_base64(msg['observation'])
                reply = await asyncio.to_thread(seat_state.decide, obs)
                if 'request_id' in msg:
                    reply['request_id'] = msg['request_id']
                await ws.send(json.dumps(reply))
                slowest = max(slowest, time.monotonic() - started)
            elif kind == 'action_ack':
                status = msg.get('status')
                acks[status] += 1
                if status != 'accepted':
                    print(f'action_ack {status}: {json.dumps(msg)}', file=sys.stderr, flush=True)
            elif kind == 'end_game':
                print(f'game {game} over: scores {msg.get("scores")}, acks {dict(acks)}, '
                      f'fallbacks {seat_state.fallbacks}, slowest {slowest * 1000:.0f} ms',
                      flush=True)
                if args.endpoint == 'ranked':
                    print(f'  https://riichi.dev/games/{game}', flush=True)
                    return None
            elif kind == 'validation_result':
                print(f'validation: {json.dumps(msg)}', flush=True)
                return None if msg.get('passed') else msg.get('reason', 'failed')
    return None


async def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    parser.add_argument('--mode', choices=('4p', '3p'), required=True)
    parser.add_argument('--endpoint', choices=('validate', 'ranked'), default='ranked')
    parser.add_argument('--sidecar', required=True, help='e.g. http://127.0.0.1:8792')
    parser.add_argument('--token-env', default='RIICHILAB_TOKEN',
                        help='environment variable holding the bot token')
    parser.add_argument('--games', type=int, default=0, help='ranked games to play; 0: until Ctrl-C')
    parser.add_argument('--server', default=SERVER, help=argparse.SUPPRESS)  # a local mock, in tests
    args = parser.parse_args()

    load_dotenv(os.path.join(os.path.dirname(os.path.abspath(__file__)), '.env'))
    token = os.environ.get(args.token_env)
    if not token:
        sys.exit(f'Set {args.token_env} (in the environment or riichilab_bot/.env).')

    played, backoff = 0, 5
    while True:
        try:
            error = await play_one(args, token)
        except (OSError, Exception) as ex:  # dropped connection: retry
            error = None
            print(f'connection: {ex!r}; retrying in {backoff} s', file=sys.stderr, flush=True)
            await asyncio.sleep(backoff)
            backoff = min(backoff * 2, 120)
            continue
        if error is not None and 'already connected' in error:
            # After a dropped connection the server keeps the game going (the
            # rest plays as defaults) and refuses a second connection until it
            # ends: wait it out, then queue again.
            print(f'server: {error}; retrying in 60 s', file=sys.stderr, flush=True)
            await asyncio.sleep(60)
            continue
        if error is not None:
            sys.exit(f'server: {error}')
        if args.endpoint == 'validate':
            return
        played, backoff = played + 1, 5
        if args.games and played >= args.games:
            return


if __name__ == '__main__':
    try:
        asyncio.run(main())
    except KeyboardInterrupt:
        pass
