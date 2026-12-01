# 🇯🇵 Japanese riichi rules

Choose riichi before play on the welcome or character screen,
in the online lobby, or through the builder’s Rules dial. One-page reference:
[Riichi.pdf](https://app.ericrxu.com/static/Riichi.pdf).

The engine is adapted from [OpenRiichi](https://github.com/FluffyStuff/OpenRiichi)
(`packages/mahjong_core/lib/round.dart`, `scoring.dart`, `wall.dart`). It covers
the common yaku, the standard fu table and the yakuman set; a few rare rules are
simplified or left out, as listed below. This is a trainer, not a ruleset arbiter.

## Table

- Four players, 136 tiles: four of each of 34 types, with **one red five per suit** (aka dora). No flowers.
- Everyone starts on **25,000 points**. A full game is a **hanchan** — East and South, 8 dealerships — or East only as an option.
- 14 tiles form the dead wall: four kan replacements and the dora / ura-dora indicators. The other 122 are the live wall. A kan's replacement comes from the dead wall and shortens the live wall by one. At most four kans are made per hand.
- Chi only from the player on your left. Ron takes priority over pon/kan, then chi. Added kans can be robbed (chankan); a closed kan of a terminal or honour can be robbed only by a Kokushi Musou ron. A Kokushi hand that passes on that kan is furiten like any missed ron.
- **Kuikae is forbidden.** Immediately after chi or pon, you cannot discard the called tile type, including a red or ordinary copy. After chi, you also cannot discard the other tile that completes a sequence with the same two tiles used from your hand (for example, call 1p with 2p–3p, then discard 4p). The restriction ends after one legal discard; you must discard before declaring another kan. Calls that leave no legal discard are not offered.
- **Multiple ron** is allowed: every seat that can ron wins, each paid separately by the discarder. There is no head bump.
- A hanchan extends into **West** if nobody has **30,000 points** when South 4 passes the dealership. In West, it ends when a hand passes the dealership with someone at 30,000 or more, or when West 4 passes the dealership regardless of scores. Dealer repeats take priority, including at West 4; there is no automatic dealer-top stopping. East-only games retain their four-dealership schedule. Any game ends at once when anyone falls **below zero** (tobi). There is no uma or oka.

## Riichi and furiten

- **Riichi** needs a closed hand that is tenpai after the declaring discard, at least 1,000 points, and at least four tiles left in the live wall. It costs a 1,000-point stick.
- A hand in riichi is frozen: it must discard what it draws. It may make a closed kan only of the tile just drawn, and only if that leaves the wait unchanged; added kans are blocked. (Real rules allow some added kans; the trainer keeps riichi hands fixed.)
- **Double riichi** is a riichi on your first discard with no call or kan at the table yet. **Ippatsu** lasts until your next discard or any call or kan.
- **Furiten** bars ron, never tsumo, in three cases: a wait is in your own discards (including tiles later called away); you passed a winning tile since your last draw (temporary); or you passed one while in riichi (permanent for the hand).
- Avoiding furiten: check your waits against your own discards before each discard (called-away tiles still count); ron a winning tile when you can, and hold a yaku before waiting, since a pass for lack of a yaku still counts; before riichi, check the wait, because the hand is locked afterwards. The in-app manual's Furiten table gives one example of each type.
- **Minimum**: one yaku, with no further han or point floor; the smallest win is 1 han, 1,000 points at 30 fu on a ron (1,500 for the dealer).
- **Kyuushu kyuuhai**: any seat may abort the hand on its first discard, before any call or kan, with nine or more different terminals and honours. The dealer repeats and a honba is added.
- **Suufon renda (four winds)** occurs when all four players discard the same wind on their first discard without an intervening call or kan. Ron on the fourth wind takes priority. Otherwise the hand ends without a payment, the dealer repeats with one more honba, and riichi sticks carry over.
- **Suukaikan (four-kan abortive draw)**: once four kans are on the table and more than one seat made them, the discard after the fourth kan can only be ronned — no pon, chi or kan. If nobody rons it, the hand is aborted: no payments, riichi sticks stay on the table, the dealer repeats and a honba is added. Four kans by one seat play on (no fifth kan is allowed), as in Mahjong Soul and Riichi City.

## Yaku

A hand needs at least one yaku to win; dora alone never count. Open values are shown where a yaku is allowed open.

| Yaku | Closed | Open | Notes |
|---|---:|---:|---|
| Riichi | 1 | — | Double Riichi: 2 |
| Ippatsu | 1 | — | |
| Menzen Tsumo | 1 | — | Self-draw with a closed hand |
| Haitei Raoyue / Houtei Raoyui | 1 | 1 | Last live-wall tile / last discard; not on a kan replacement |
| Rinshan Kaihou | 1 | 1 | Win on a kan replacement |
| Chankan | 1 | 1 | Robbing an added kan |
| Tanyao | 1 | 1 | All simples; open tanyao allowed |
| Yakuhai | 1 each | 1 each | Dragon triplet, round wind, seat wind; a double wind earns 2 |
| Pinfu | 1 | — | All sequences, non-yakuhai pair, two-sided wait |
| Iipeiko | 1 | — | Two identical sequences |
| Ryanpeikou | 3 | — | Replaces Iipeiko |
| Sanshoku Doujun | 2 | 1 | Same sequence in all three suits |
| Sanshoku Doukou | 2 | 2 | Same triplet in all three suits |
| Ittsu | 2 | 1 | 123-456-789 in one suit |
| Chanta | 2 | 1 | Every set and the pair hold a terminal or honour |
| Junchan | 3 | 2 | As Chanta with no honours; replaces it |
| Toitoi | 2 | 2 | Four triplets or kans |
| Sanankou | 2 | 2 | Three concealed triplets; a triplet completed by ron counts as open |
| Sankantsu | 2 | 2 | |
| Honroutou | 2 | 2 | All terminals and honours, four triplets (so always with Toitoi) |
| Shousangen | 2 | 2 | Two dragon triplets and a dragon pair |
| Honitsu | 3 | 2 | One suit plus honours |
| Chinitsu | 6 | 5 | One suit only; replaces Honitsu |
| Chiitoitsu | 2 | — | Seven pairs, always 25 fu |

**Yakuman** (8,000 basic points each; they stack): Kokushi Musou, Suuankou,
Daisangen, Shousuushii, Daisuushii (double), Tsuuiisou, Chinroutou, Ryuuiisou
(2, 3, 4, 6, 8 sou and green dragon; the dragon is not required) and Chuuren
Poutou (closed). 13 or more han is **kazoe yakuman**. Suuankou tanki and the
nine-sided Chuuren are not doubled.

**Pao (responsibility payment)**: a seat that discards the tile a player pons
or open-kans for their third dragon set, or fourth wind set, is liable for that
Daisangen or Daisuushii. On a tsumo the liable seat pays the whole of that
yakuman as if it had dealt in, plus all honba; on a ron off another seat, the
liable seat and the discarder pay half each, and the discarder pays the honba.
Any other yakuman in the hand is paid as usual. Added kans never create
liability.

**Not implemented:** Tenhou, Chiihou, Renhou and Suukantsu; the
four-riichi abortive draw.

**Seven pairs** currently scores only its own 2 han plus dora: it does not add
Riichi, Menzen Tsumo, Tanyao, Honroutou or the flushes (Tsuuiisou is the one
exception).

## Dora

- One dora indicator shows at the start. A closed kan reveals another at once, before its replacement draw. An open or added kan reveals its indicator only when the kan's player discards (or declares another kan first), so a rinshan win on an open or added kan's replacement does not count that new dora; a ron on the discard does. The dora is the next tile in sequence (9 → 1, winds E → S → W → N → E, dragons white → green → red → white).
- **Ura-dora** under each revealed indicator count only on a riichi win.
- Each red five is one more han. Dora of every kind count only on a hand that already has a yaku, and are not added to yakuman.

## Fu and points

- 20 fu base, +10 for a closed ron, +2 for a tsumo. Pinfu is 30 fu on ron and 20 on tsumo. Chiitoitsu is 25.
- Triplets: 2 open simple, 4 closed simple or open terminal/honour, 8 closed terminal/honour; kans ×4. A yakuhai pair +2 (a double-wind pair +4). A kanchan, penchan or tanki wait +2 — unless the winning tile can also be read as a two-sided wait.
- Fu round up to the next 10; an open hand winning by ron with nothing beyond base fu scores **30 fu**, not 20. Seven pairs remains fixed at 25 fu.
- Basic points = fu × 2^(han + 2), then limits: **mangan** 2,000 at 5 han or once basic reaches 2,000 (no kiriage mangan), **haneman** 3,000 at 6–7, **baiman** 4,000 at 8–10, **sanbaiman** 6,000 at 11–12, **kazoe yakuman** 8,000 at 13+.
- **Ron**: the discarder pays 4× basic, or 6× to the dealer. **Tsumo**: a dealer collects 2× basic from each seat; a non-dealer collects 2× from the dealer and 1× from the others. Each payment rounds up to 100.

## Honba, sticks and draws

- **Honba** add 300 to a ron (from the discarder) or 100 from each payer on a tsumo. On a multiple ron, only the winner nearest the discarder in turn order receives the honba payment; every winner still receives their hand's points. A honba is added when the dealer repeats or on an exhaustive draw, and reset when the dealership passes after a win.
- **Riichi sticks** on the table go to the winner — on a multiple ron, the winner nearest the discarder in turn order. After a draw they carry to the next hand.
- **Exhaustive draw**: tenpai seats share 3,000 points from the noten seats (1,000 / 1,500 / 3,000 each, depending on the split); nothing moves if everyone or no one is tenpai. The dealer repeats if tenpai.
- **Nagashi mangan (riichi and Sanma)**: at an exhaustive draw, a closed hand with at least one discard qualifies if every discard is a terminal or honor and none was called away. Concealed kans are allowed; tenpai is not required. Each qualifier receives an independent mangan tsumo payment (dealer: 4,000 from each opponent; non-dealer: 4,000 from the dealer and 2,000 from each other opponent), including payments from other qualifiers. These replace all tenpai/noten payments. There is no honba bonus; riichi sticks carry forward and honba increases by one. The dealer repeats exactly when tenpai, even if someone else qualifies; a noten dealer passes the deal even if they qualify. This is a draw settlement, not a completed-hand yaku, and uses tsumo loss in Sanma: only the two active opponents pay (see [SANMA_RULES.md](SANMA_RULES.md)).
- Pon and chi are still offered on the last discard of the hand.

## Guide

The guide grades every discard on shanten, ukeire, probability-weighted point
value (including honba and sticks) and, once an opponent threatens, safety. It is
offline-only: multiplayer hides it, so no seat gets an assist the others lack.
For how it compares with the shipped bots, see
[`BOT_STRATEGY.md`](../flutter_client/BOT_STRATEGY.md#riichi--the-guide-beats-the-bots).
