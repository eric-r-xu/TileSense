"""Local games, every seat played through the bridge, before going online.

RiichiLab's server runs riichienv's engine, so this plays the same rules on the
laptop. Each observation is serialized and decoded like the server's, and
every decision goes through bridge.Seat to the sidecar:

    python sim_test.py --mode 4p --sidecar http://127.0.0.1:8792 --games 20
    python sim_test.py --mode 3p --sidecar http://127.0.0.1:8791 --games 20

Passes when no decision needed the fallback (an illegal or failed Mortal move)
and the 99th-percentile decision time is under 500 ms.
"""

import argparse
import collections
import json
import sys
import time

from riichienv import Observation, Observation3P, RiichiEnv

from bridge import GAME_LENGTH, Seat


def play(mode, sidecar, seed, length):
    players = 3 if mode == '3p' else 4
    game_mode = {('4p', 'ranked'): 2, ('4p', 'validate'): 1,
                 ('3p', 'ranked'): 5, ('3p', 'validate'): 4}[mode, length]
    decode = Observation3P if mode == '3p' else Observation
    env = RiichiEnv(game_mode=game_mode, seed=seed)
    seats = {pid: Seat(sidecar, mode == '3p', GAME_LENGTH[mode, length]) for pid in range(players)}
    times = []
    obs = env.get_observations()
    while not env.done():
        actions = {}
        for pid, o in obs.items():
            o = decode.deserialize_from_base64(o.serialize_to_base64())  # as the server sends it
            if not o.legal_actions():
                seats[pid].feed(o.new_events())
                continue
            started = time.monotonic()
            reply = seats[pid].decide(o)
            times.append(time.monotonic() - started)
            action = o.select_action_from_mjai(reply)
            assert action is not None, f'bridge sent an illegal action: {reply}'
            actions[pid] = action
        obs = env.step(actions)
    kinds = collections.Counter(e['type'] for e in env.mjai_log)
    return env.scores(), sum(s.fallbacks for s in seats.values()), times, kinds


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--mode', choices=('4p', '3p'), required=True)
    parser.add_argument('--sidecar', required=True)
    parser.add_argument('--games', type=int, default=20)
    parser.add_argument('--length', choices=('ranked', 'validate'), default='ranked',
                        help='ranked: hanchan; validate: East only')
    args = parser.parse_args()

    fallbacks, times, kinds = 0, [], collections.Counter()
    for seed in range(args.games):
        scores, fb, t, k = play(args.mode, args.sidecar, seed, args.length)
        fallbacks, kinds = fallbacks + fb, kinds + k
        times += t
        print(f'game {seed}: scores {scores}, fallbacks {fb}, decisions {len(t)}', flush=True)
    times.sort()
    p99 = times[int(len(times) * 0.99)] * 1000
    print(f'{args.games} games, {len(times)} decisions: fallbacks {fallbacks}, '
          f'p50 {times[len(times) // 2] * 1000:.0f} ms, p99 {p99:.0f} ms, max {times[-1] * 1000:.0f} ms')
    print('events:', json.dumps(dict(sorted(kinds.items()))))
    ok = fallbacks == 0 and p99 < 500
    print('PASS' if ok else 'FAIL')
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
