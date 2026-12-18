"""The bridge's WebSocket loop against a local stand-in for RiichiLab.

The mock follows riichi.dev/docs/protocol and /docs/validation: it checks the
bearer token, seats the bridge at 0 against tsumogiri bots in riichienv, sends
request_action with a serialized observation, requires the request_id echo and
a legal reply, answers with action_ack, and ends with end_game (and, on
validate, validation_result). Needs the sidecars running:

    python ws_test.py --mode 4p --sidecar http://127.0.0.1:8792
    python ws_test.py --mode 3p --sidecar http://127.0.0.1:8791
"""

import argparse
import asyncio
import json
import os
import subprocess
import sys

from riichienv import ActionType, RiichiEnv
from websockets.asyncio.server import serve

TOKEN = 'local-test-token'
HERE = os.path.dirname(os.path.abspath(__file__))


def tsumogiri(obs):
    legal = obs.legal_actions()
    for a in legal:
        if a.action_type == ActionType.Pass:
            return a
    drawn = [a for a in legal if a.action_type == ActionType.Discard and a.tile == obs.drawn_tile]
    return (drawn or [a for a in legal if a.action_type == ActionType.Discard] or legal)[0]


async def game(ws, mode, endpoint):
    players = 3 if mode == '3p' else 4
    env = RiichiEnv(game_mode={'4p': 1, '3p': 4}[mode] if endpoint == 'validate'
                    else {'4p': 2, '3p': 5}[mode], seed=7)
    await ws.send(json.dumps({'type': 'start_game', 'id': 0, 'game_uuid': 'mock'}))
    request_id, problems, replies = 0, [], 0
    obs = env.get_observations()
    while not env.done():
        actions = {}
        for pid, o in obs.items():
            if not o.legal_actions():
                continue
            if pid != 0:
                actions[pid] = tsumogiri(o)
                continue
            request_id += 1
            await ws.send(json.dumps({
                'type': 'request_action', 'request_id': request_id,
                'time': {'grace_ms': 3000, 'bank_ms': 15000, 'deadline_ms': 18000},
                'possible_actions': [json.loads(a.to_mjai()) for a in o.legal_actions()],
                'observation': o.serialize_to_base64()}))
            reply = json.loads(await asyncio.wait_for(ws.recv(), 18))
            replies += 1
            action = o.select_action_from_mjai({k: v for k, v in reply.items() if k != 'request_id'})
            if reply.get('request_id') != request_id:
                problems.append(f'request_id {reply.get("request_id")} for {request_id}')
            if action is None:
                problems.append(f'illegal {reply}')
                action = tsumogiri(o)
            await ws.send(json.dumps({'type': 'action_ack', 'request_id': request_id,
                                      'status': 'accepted' if not problems else 'rejected',
                                      'elapsed_ms': 10, 'bank_consumed_ms': 0, 'bank_ms': 15000}))
            actions[pid] = action
        obs = env.step(actions)
    await ws.send(json.dumps({'type': 'end_game', 'scores': env.scores()}))
    if endpoint == 'validate':
        await ws.send(json.dumps({'type': 'validation_result', 'passed': not problems}))
    return problems, replies, players


async def run(mode, sidecar, endpoint):
    results = []

    async def handler(ws):
        if ws.request.headers.get('Authorization') != f'Bearer {TOKEN}':
            await ws.send(json.dumps({'error': 'Token verification failed'}))
            return
        results.append(await game(ws, mode, endpoint))
        await ws.wait_closed()

    async with serve(handler, '127.0.0.1', 0) as server:
        port = server.sockets[0].getsockname()[1]
        env = {**os.environ, 'RIICHILAB_TOKEN': TOKEN}
        cmd = [sys.executable, os.path.join(HERE, 'bridge.py'), '--mode', mode, '--sidecar', sidecar,
               '--endpoint', endpoint, '--server', f'ws://127.0.0.1:{port}/ws/']
        if endpoint == 'ranked':
            cmd += ['--games', '1']
        proc = await asyncio.create_subprocess_exec(*cmd, env=env, stdout=subprocess.PIPE,
                                                    stderr=subprocess.STDOUT)
        out, _ = await asyncio.wait_for(proc.communicate(), 600)
    text = out.decode()
    problems, replies, _ = results[0] if results else (['no game'], 0, 0)
    ok = proc.returncode == 0 and not problems and replies > 0 and TOKEN not in text
    print(f'{mode} {endpoint}: exit {proc.returncode}, {replies} replies, problems {problems[:3]}')
    print('  ' + text.strip().replace('\n', '\n  '))
    return ok


async def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--mode', choices=('4p', '3p'), required=True)
    parser.add_argument('--sidecar', required=True)
    args = parser.parse_args()
    ok = all([await run(args.mode, args.sidecar, 'validate'),
              await run(args.mode, args.sidecar, 'ranked')])
    print('PASS' if ok else 'FAIL')
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    asyncio.run(main())
