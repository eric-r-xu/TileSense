# TileSense Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

No release has been cut, so nothing here has a version number. The dated
sections below were reconstructed from git history after the fact, purely so
this file can be navigated — they are not published releases, and a boundary is
approximate wherever a batch of work spanned more than a day.

## 2026-12-01 — Quiz: tsumogiri greying, goal label, smaller dora box

- Daily quiz: discards cut straight from the draw (tsumogiri) are greyed, as in
  Mahjong Soul, with a small legend under your hand. The ponds are random, so
  which discards are tsumogiri is made up (every cut after a riichi is
  tsumogiri, as forced); the marking is stored in `daily.json` and sent to
  Mortal, whose rankings were refreshed for the 717 existing puzzles. Live and
  online games are unchanged.
- Daily quiz: riichi puzzles say what you are going for (improve final
  placement, or maximize points) before you answer, not only in the reveal.
- The dora box shows only the flipped dora indicators (and the ura-dora once a
  riichi hand wins), at a smaller size, so it no longer reaches into the right
  player's tiles. Riichi and sanma.

## 2026-11-30 — Online score screen, call offers and four winds

- Online score screen: Continue now takes effect at once. The table deals the
  next hand when every connected human is Ready, or when the server's reading
  clock runs out. Pause freezes that clock for the whole table (up to one
  minute per result) instead of only hiding the local countdown. Older clients
  and servers keep the previous fixed Continue lock.
- Double or triple Ron: the winner pages are walked with "Next winner", and at
  game end the last page is reached before "Leave room" appears.
- A winning dealer's result states that the hand repeats and the honba count.
  The rule itself is unchanged (no automatic dealer-top stopping).
- Chi / pon / kan offers no longer flash back for an instant after Auto-pass
  or a button press: the server tags each offer with a decision id, and the
  client ignores a snapshot of an offer it has already answered. A late
  rejection for an expired decision no longer shows or undoes a newer move.
- "Illegal action" and "No action expected" now say what happened: the move
  is unavailable this turn, or the turn or call window has already closed.
- Four winds (suufon renda): when all four seats discard the same wind as
  their first discard, with no call or kan between, the hand is an abortive
  draw (dealer repeats, honba added, riichi sticks stay). A Ron on the fourth
  wind takes priority.
- Voice lines: calls are spoken ahead of queued reactions when many arrive at
  once, and the Chi, Pon, Kan and Riichi clips lose their leading silence.

## 2026-11-17 — Riichi kan and pao rules

- Suukaikan: when four kans are made by more than one seat, only ron is
  offered on the next discard; if nobody rons, the hand is an abortive draw
  (dealer repeats). Four kans by one seat still play on.
- Pao: feeding the third dragon set (Daisangen) or fourth wind set
  (Daisuushii) makes the discarder liable — the whole yakuman on a tsumo
  (with honba), half on another seat's ron. Results carry `paoPayers`.
- Open and added kans now reveal their dora indicator when their player
  discards, not on the replacement draw, so a rinshan win on that replacement
  does not count it. Closed kans still reveal at once.
- Kokushi Musou may rob a closed kan of a terminal or honour.

## 2026-11-16 — Riichi result payouts that add up

- Riichi and sanma results list what the winner was paid as Hand value, Honba
  payout and Riichi stick payout, which now sum to the winner's change.
- Each seat's before score and change leave out its own riichi deposit for the
  hand, which had already been taken at declaration and is paid out in the
  riichi sticks. Previously a riichi winner's change looked 1000 short of the
  itemized lines, and a riichi discarder's looked 1000 too large. The points
  themselves are unchanged.

## 2026-11-16 — Action buttons and localized suit names

- The shared action bar gives phone-scaled buttons enough height, grows when
  choices wrap, and keeps Undo clear of the call choices across all seven
  variants, in offline and online play.
- Tile, chi-run and kan labels use the selected language's suit names, including
  model suggestions. English uses Characters, Dots and Bamboo; Japanese and
  Chinese retain their own names. Saved tile codes are unchanged.

## 2026-11-16 — Saeko and Nagomi bots on Mortal in riichi and sanma

- Riichi and sanma bot seats now default to Saeko and Nagomi, offline (four-player:
  Saeko, Nagomi, Nagomi; sanma: two Saekos) and online (Saeko, then Nagomi, then
  whoever is left, as rooms keep characters unique).
- Every bot seat plays Mortal, whatever character it shows. Four-player: Saeko on
  the stock 298k, everyone else on the 298k fine-tuned on Tenhou Phoenix hanchan
  logs (Saeko's Mortal, then `SimpleBot`, if that fails). Sanma: the sanma Mortal.
  Before, only the Saeko seat (and Nagomi's) played Mortal; other bot characters
  played `SimpleBot`.

## 2026-11-16 — Honba and riichi-stick payout breakdown

- Riichi and Sanma results itemize honba and riichi-stick awards separately
  for the winner on each page, in all four languages. Sanma tsumo includes
  only the two active opponents' honba payments. Multiple ron awards both
  bonuses only to the nearest winner; nagashi awards neither.
- The result records the actual awards before deposits are cleared, and
  multiplayer snapshots preserve those amounts and remap their recipients.

## 2026-11-16 — Red fives on the result screen

- Riichi and Sanma winning-hand and tenpai reveals retain red fives in called
  melds and kans. The result screen now renders the physical meld tiles,
  preserving their red-five flags, with a fallback for posed melds that only
  know tile types. Aka dora scoring already counted these tiles correctly.

## 2026-11-16 — Nagashi mangan in riichi and Sanma

- A closed hand whose discards are all terminals/honors and were never called
  receives mangan tsumo payments at an exhaustive draw. Concealed kans are
  allowed; tenpai is not required. Multiple qualifiers settle independently.
  Sanma uses tsumo loss: only the two active opponents pay (8,000 total for
  the dealer, 6,000 for a non-dealer); kita does not disqualify the hand.
- These payments replace tenpai/noten payments, without honba bonuses or a
  riichi-stick award. Sticks carry forward and honba increases. Dealer tenpai
  determines continuation, including when another player receives nagashi.
- Offline and online results show the qualifying discards and point transfers,
  with rules and result text in all four supported languages.

## 2026-11-11 — Play out a hand in the Hand Builder

- **Play** in the Hand Builder plays the posed hand out. Press it once the table
  is legal (no tile on offer) and the builder deals real tiles to the three
  opponents from the tiles nobody has seen, builds a wall of the rest (as long as
  the Wall setting says), and starts at your seat. You draw, tap a tile to
  discard it, and answer calls (Ron, Pon, Kan, Chi with the run to take, Pass),
  Tsumo, Riichi, concealed and added Kan, Kita, Kyuushu and a flower win, as the
  rules allow. The opponents play as the same bots as single player, one move at
  a time (about 0.7 s apart, "Waiting for Right…") rather than all at once. It ends on a win, or when
  the wall runs out, and then shows the live game's own results screen: the
  winner's hand, the dora (and ura after a riichi win), each yaku with its
  value, and who paid whom (no character portrait: the builder has no
  characters). It has no auto-continue countdown. **New wall** deals
  another, **Same wall** replays this one, and **Edit hand** returns to the table
  you posed.
- **Every ruleset plays out**, not only Riichi: Sanma, Hong Kong, Taiwanese, MCR,
  Sichuan and Fuzhou each deal their own tile set, hand size and flowers (Sichuan
  names a void suit for any seat the builder left blank).
- **The guide stays on** while you play. Each of your turns is read as the builder
  reads a posed hand, so the panel shows the discard table, the call advice for a
  tile on offer, kan advice and the safety read against a riichi opponent, and the
  guide's best discard is marked green in your hand. Mortal is not asked.
- **Red fives and Sanma dora:** the red five of each suit that is not already on
  your table is among the tiles dealt, and a Sanma table starts with as many dora
  indicators showing as you posed (up to the three its dead wall holds).
- **Reset** deals the same wall again, so a line of play can be tried a second
  way; **Edit hand** goes back to the table you posed, untouched.
- Under the hood: `Wall.playable` and `Round.beginPosedPlay` in `mahjong_core`
  let a posed round be played on (the posed `Round` and its walls are unchanged);
  `ScenarioController.buildPlayRound` and `PlayOutSession`
  (`flutter_client/lib/scenario/play_out.dart`) deal and drive it, copying the
  live round into a `Scenario` for the guide at each decision.
- `ScoringView` takes three optional settings for this (`autoContinue`,
  `continueLabel`, `extraActions`); the live game's use of it is unchanged.
- **Languages and phones:** the play bar, its status line and the results screen
  are in English, Japanese and both Chinese forms, with the app's own call words
  and seat names. On a phone the choices scroll sideways if there are more than
  fit, with Reset and Edit hand always in reach.

## 2026-11-09 — Fuzhou mahjong

- **Fuzhou is the seventh ruleset**, on the welcome screen's rules picker, the
  character screen, the online lobby and the Hand Builder, with the city's 福
  logo as its flag. A 16-tile Fujian game on 144 tiles where every wind and
  dragon is a flower, one tile type is flipped as the **Gold** (wild: it stands
  in for any tile, scores a point, can't be called with, and locks a seat that
  discards one to self-draw wins), with **Robbing the Gold** on the flip. The
  score is flat and additive: `((5 + flowers + golds + dealer streak + kongs) x 2)
  + special hands`, with no minimum to win. Rules, and where the source guide is
  unclear: [`docs/FUZHOU_RULES.md`](docs/FUZHOU_RULES.md). Code:
  `packages/mahjong_core/lib/fuzhou/`, `flutter_client/lib/logic/fuzhou_guide.dart`.
- **Guide and bots** count Gold tiles as wilds (`wildShanten`); the guide's win
  chance is an uncalibrated estimate, noted as such.
- **Online play** works: the Gold indicator and "discarded a Gold" are public in
  the snapshot, and older clients are asked to update.
- **Tiles** that are Gold are drawn on a gold face wherever they show (hand,
  ponds, flower trays, the Gold indicator on the table).
- **Rules reader and glossary** have Fuzhou in English, Japanese and both Chinese
  scripts.

## 2026-11-06 — Quiz streak removed

- **The daily quiz no longer has a day streak.** The "N-day streak" badge on the
  Learn popup's quiz row and on the results page are gone, along with the stored
  streak and best-streak counts (old saved records are read as before), the
  `streak` field of the `quiz_answered` telemetry event, and the `streak` column
  of `fct_quiz_answers`. A day is still done after its fifth answer.
- **Sichuan no longer forces the void suit out first.** Any tile may be
  discarded; a note on the table (and in the rules, glossary and prompt) says you
  can't win with a void-suit tile in hand and any left after a draw incurs a large
  penalty. The scoring is unchanged, and the bots and guide still cut the suit
  first.

## 2026-11-03 — Bigger round scores and rules reader

- **Round score screen.** The panel is wider (up to 1380 px, was 880) with
  larger type and tiles (the winning hand is 1.75x, other rows 1.4x). A win's
  score is itemized: one row per yaku/faan/tai/fan with its value in its own
  column and the hand total beneath, beside a payments card that shows every
  seat's score before and after the hand and what it gained or lost. Sichuan's
  payment lines sit in the same card. Narrow panels stack the two cards.
  Code: `ui/scoring_view.dart`, `yakuValue` in `ui/score_text.dart`.
- **Rules reader.** Larger text, a wider dialog (up to 1080 px), and zoom like
  the table's: − / + / reset buttons with the level (100–300%), Ctrl/Cmd with
  `+` `-` `0` or the wheel, and pinch on touch. Zoom reflows the text and
  scales the tiles. Every catalogue example is a single row of larger tiles
  under its definition (shrunk to fit at 100%, scrolling sideways when zoomed),
  with the value on the pattern's name line. Code: `ui/rules_reader.dart`.

## 2026-11-02 — A finished game is not resumed

- **Menu > Single Player > Start no longer brings back a game that has ended.**
  Leaving a table for the welcome screen keeps the game so Start can pick it up
  again, which is right for a game under way. For one that had ended it showed
  that game's final scores under the characters just picked, until New Game.
  Start now deals a fresh game when the one left behind is over; a game still
  under way is resumed as before. Code: `_startOffline` in
  `flutter_client/lib/main.dart`; test: `restart_after_game_end_test.dart`.

## 2026-10-25 — Welcome screen rules switch

- The welcome tagline names the rules in play as a button ("Sharpen your
  🇭🇰 Hong Kong ▾ Mahjong decisions"), which opens the rules picker; the Rules
  box and its swap arrow are gone, leaving four boxes two by two.
- Full screen and Update sit under the boxes, larger and further apart for
  tapping on a phone, with the GitHub and Flutter links at the row's right end.
- Shorter box text: Single Player includes the TileSense guide, Hand Builder
  (now a 🀄 tile) has the guide score it, and Play Online and Learn / Train
  show their names only.
- The hand builder's Rules dial offers Sanma.
- Learn to play puts each sentence of a lesson on its own line, with a blank
  line between.

## 2026-10-25 — Native rules summaries

- **Read rules** opens a searchable, scrollable summary for each of the six
  variants. It is available beside the welcome screen's PDF/wiki links and from
  the offline game toolbar, phone menu, lesson and hand builder.
- The reader shows a configured Hong Kong/Taiwanese minimum when opened from
  a table, keeps Back and the external reference available while scrolling, and
  bundles the summaries for offline reading.
- Each summary ends with a catalogue of every pattern the scorer counts, with
  its value and a short definition. These include every riichi yaku (closed and
  open han), yakuman, fu and limit hands; every Hong Kong faan, Taiwanese tai
  and Sichuan fan; and all 81 MCR fan with their exclusions. Searching keeps
  only matching entries.
- The summaries and catalogues are translated into Japanese, Simplified Chinese
  and Traditional Chinese. MCR fan names are now translated on the score screen
  too, which had shown most of them in English.
- The Hong Kong and Taiwanese summaries said the last discard could not be
  claimed; it can be claimed to win, as the engine allows.
- Summary sections are shorter and list one point per bullet. Catalogues are
  tables of name (with its definition), value and a tile example.
  See `docs/NATIVE_RULES_UI.md`.

## 2026-10-24 — Bigger teaching tiles on phones, and a table tour

- **Tiles you can read on a phone.** The app is drawn at about half size on a
  phone held sideways; text was already boosted there, but tiles were not.
  Learn to Play, Practice and the daily quiz's choices now draw their tiles at the
  in-game hand's size, grown by the same phone boost as text (about 40pt wide on an
  iPhone 16). Learn to Play's tiles card splits into two rows (suits; honors and
  flowers) and its text is a little larger.
- **A clearer red index.** It no longer stops at 15px: it is about a quarter of
  the tile's height, grows with the phone boost (capped at 30% of the tile), is
  heavier, and has a cream edge so it reads over the artwork.
- **The table tour.** A four-step spotlight over a newcomer's first hand: your
  hand (tap to raise, tap again to discard; long-press and drag to rearrange), the
  four buttons beside it named and explained (on a phone they are icons alone),
  TileSensor and how it opens the guide, and where the menu and settings are.
  The game waits while it is up. Replay it from **Learn / Train > Table tour** or, on a
  phone, **Menu > How the table works**. Code: `flutter_client/lib/ui/table_tour.dart`.
  The tour explains all three Sort modes (Hand, Hand+draw, Off).
- **Title screen.** The More button is gone: full screen, update, GitHub and Flutter
  are small icons under the TileSense name. Learn is now **Learn / Train**, and
  **Rules** reads "Playing … · tap to switch" with a swap arrow and a tooltip
  listing the rulesets, so it is clear it changes the rules.

## 2026-10-24 — Sanma (three-player riichi)

- **A new ruleset, Sanma (三麻)**, after https://riichi.wiki/Sanma: three players
  (East, South, West, nobody across), 108 tiles without the 2–8 man, no chi, one red
  five in pin and sou, 35,000 points, 1m→9m dora, tsumo loss, and a 2,000 noten
  payment. **Kita**: set a North aside as a dora and draw a replacement from the dead
  wall (eight replacements, shared with kans); it can be ronned but is not chankan.
  Rules summary: `docs/SANMA_RULES.md`.
- **Flag**: Japan's with 三麻 in the disc (`flutter_client/assets/flags/sanma.png`).
  The flag, the rules badge, the Rules list, the game-length toggle and the empty seat
  across all say it is 3-player mahjong in their tooltips.
- **Everywhere**: single player (a KITA button, bots and Auto-Play declare it), the
  Custom Hand & Context Builder (per-seat kita, no 2–8 man, no seat across), online
  rooms that seat three (`supportedRulesets` gains `sanma`; older clients are asked to
  update), the guide (2–8 man out of play, kita as dora), the glossary (Sanma, Kita),
  and seven practice drills restated without the 2–8 man.
- `mahjong_core`: `Ruleset.sanma`, `isJapanese`, `activeSeats` / `nextSeat` /
  `relativeSeat` for three-seat turn order and online seating, `SanmaWall`,
  `Round.declareKita` / `canKita`, and `ScoreContext.kita` / `sanma`.
- **No daily quiz under sanma.** Riichi's four-player puzzles are not posed in
  its place: the Learn tile and popup say there is no quiz for Sanma yet.
- Test helpers scroll a popup's option into view before tapping it: the Rules popup
  now holds six rulesets and scrolls.

## 2026-10-24 — Five quiz questions a day, with kong

- **The daily quiz is five questions a day**, for riichi and for Hong Kong. Each
  day's five are different puzzles, taken in turn from the pool so none comes
  round again until the whole pool has been played. The page says "Question 2 of
  5", a pinned **Next question** button follows each answer, and a results page
  gives the score. The streak extends when the fifth is answered, so a day left
  half played is not done.
- **Kan (kong in Hong Kong) is a choice whenever it could be declared.** On a cut
  puzzle, holding all four of a tile adds a Kan/Kong button showing the four
  tiles; on a call puzzle, three held and the fourth offered gives kan, pon or
  pass. The guide's answer is the kan when it would declare one in a game, and
  under riichi Mortal must kan too. Earlier puzzles where a kan was possible but
  not offered were dropped from the pool.
- **A Hong Kong puzzle needs the same answer however the guide plays.** With no
  Mortal to agree with, the guide now has to answer a table the same aggressively,
  defensively and by default (`ScenarioController.overrideStyle`) for it to
  qualify. The pool was rebuilt to this bar: 431 riichi and 286 Hong Kong puzzles.
- `tools/build_quiz.dart` re-checks the puzzles already in the file on every run
  and drops any that no longer stand (`QUIZ_KEEP_STALE=1` keeps them), and
  numbers new ones from the highest id, so dropped puzzles leave no clashes.

## 2026-10-21 — Builder Sichuan, quiz labelling and Back

- **Sichuan in the Custom Hand & Context Builder.** Pick it in the Menu's Rules
  dial. The palette is the 108 suit tiles, each seat has a **void** chip to name
  the suit it gave up, opponents can be marked **out** (already won), and the
  guide scores the table with the Sichuan engine. No dora, flowers, riichi or
  chi, and no round wind.
- **The daily quiz says it is riichi only**, on the start-page card and on the
  quiz screen, whichever rules are selected.
- **Back is easier to hit on a phone.** The quiz's top bar was 50 tall, which
  squeezed its Back well under a thumb's 44pt; it now uses the same phone-height
  bar as the builder. The quiz and Practice also repeat Back as a full-width
  button at the bottom of the panel, where the thumb rests.

## 2026-10-20 — Daily quiz

- **A daily quiz, "What would TileSensor do?"**, from the start page: a card under
  the rules choice with the TileSensor mascot and your streak, and a **Daily quiz**
  link beside Practice. One puzzle a day, the same for everyone on the same date.
  It poses a riichi table and asks for a cut, or what to do with an opponent's
  discard. When the cut leaves you ready it asks a second question, riichi or
  dama, and both parts must be right.
- **Each puzzle is one TileSense and Mortal agree on**, with a clear lead over the
  next-best move. The answer explains itself: the situation (how late it is, your
  placement, dealer, any riichi), TileSense's shanten, ukeire, EV and risk for the
  best move and yours, and Mortal's rank for your pick. The pool is 360 puzzles in
  `flutter_client/assets/quiz/daily.json`, built by `flutter_client/tools/build_quiz.dart`
  against a Mortal sidecar; new puzzles are appended so a day's puzzle does not
  change. TileSense's side is worked out live, and a test fails if it stops
  matching the stored answer.
- **Posed tables can have scores.** With uneven scores the guide plays the last
  two hands for placement, as in a game, and Mortal sees the scores too. The
  Custom Hand & Context Builder is unchanged: it has no score inputs, so it
  still plays for points.
- **A day streak**, kept on the device; only a day's first answer counts.
- **Telemetry**: a `quiz_answered` event (puzzle, choice, whether it was right,
  the streak) stored as a generic `events` row, and a `fct_quiz_answers` dbt model.
  The dbt model has not been run against a database yet.
- **The welcome screen's header mascot is smaller** (140 to 96 px, with two gaps
  tightened) to make room for the quiz card without pushing the bottom buttons off
  small screens.
- New in `ScenarioController`: `askMortal: false` and `seatCharacters` options.
  New in `TableView`: `ownPortrait`.
- New tests: `daily_quiz_test.dart`, `daily_quiz_page_test.dart`,
  `daily_quiz_menu_test.dart`, and additions to `telemetry_test.dart`.

<<<<<<< HEAD
=======
<<<<<<< Updated upstream
=======
>>>>>>> 9bdd0776b1dc7f8ae692a17012b0cbe9e6be980c
## 2026-10-16 — Sichuan guide values

- **The Sichuan guide now prices what it recommends.** Discards, pungs and kongs
  are ranked by expected points: the chance the hand gets home before the wall
  ends, what that Hu pays (a self-draw from every seat still in, a Hu off a
  discard from the discarder), what an unwon hand settles for at the wall, and
  what a discard risks against seats that are ready, read from the rival's
  revealed void suit and what it has thrown. The value columns that read zero are
  filled in. Method and measured constants: `flutter_client/EXPECTED_VALUE.md`,
  "Under Sichuan rules".
- **The void-suit prompt's star and Auto-Play pick the suit by how the rest of the
  hand plays out**, not by which suit has fewest tiles. The bots keep the old rule.
- **It plays level with the bots, not better.** On 3000 fresh-seed games the
  guide is −0.16 ± 0.51 points a game against a SimpleBot (placement −0.003 ±
  0.051). An earlier +1.18 on the seeds the dials were tuned on did not replicate.
  The things that lost points are listed in `BOT_STRATEGY.md`; the panel does not
  quote a win chance for a hand two or more steps from ready, where the model
  understates it.
- New tests: `sichuan_value_test.dart`, and two measurement tools,
  `sichuan_calibration_test.dart` and `sichuan_tuning_sweep_test.dart`, that do
  nothing unless their environment variables are set.

## 2026-10-16 — Sichuan online

### Added
- **Sichuan can be played online.** The lobby offers it, the server runs the
  table, and every seat names its void suit at the start (a new `void_suit`
  action, timed like a discard, with the suit a bot would pick if time runs
  out). Another seat's suit stays hidden until its first discard; a seat that
  has gone out is skipped; each Hu is announced as it happens; and the score
  screen shows the Hu, kong, unready-pays-ready and void-suit lines. A client
  from before Sichuan is asked to update (`update_required`) instead of being
  dealt a table it cannot draw.

### Changed
- The online lobby no longer falls back to riichi when Sichuan was the table
  picked, and the server no longer refuses a Sichuan room.

## 2026-10-16 — Sichuan mahjong

### Added
- **Sichuan (Bloody Rules) joins the rulesets**, single player only for now: 108
  tiles in three suits, a void suit every seat names before the first draw,
  no chow calls, and a bloody battle in which a seat that declares Hu goes out
  while the others play on, until three have won or the wall runs out. Scoring
  is the sheet's fan table (Root, All Pungs, Full Flush, Seven Pairs, Golden
  Single Wait, kong and last-tile wins) turned into a hand value of 1, 2, 4 or
  8, with kong payments, unready-pays-ready at the end, and the dealer rule
  (the first winner deals next). Rules page: `docs/SICHUAN_RULES.md`.
- **Sichuan has its own flag**, an image rather than an emoji (`Ruleset.flagAsset`,
  drawn by `RulesetFlag`) on the welcome screen, the character screen and the
  table's badge.
- **The guide plays Sichuan on shanten and acceptance**, with your void suit
  counted as dead weight and the void suit always first; its expected-value
  columns are not there yet.
- **Sichuan's one-page rules sheet is hosted** at
  `https://app.ericrxu.com/static/Sichuan.pdf` (the Rules button and the README
  link to it), beside the other rulesets' PDFs.

### Changed
- The online lobby opens on riichi if Sichuan was the table you had picked,
  and the server refuses a Sichuan room outright instead of turning it into a
  riichi one.

<<<<<<< HEAD
=======
>>>>>>> Stashed changes
>>>>>>> 9bdd0776b1dc7f8ae692a17012b0cbe9e6be980c
## 2026-09-30 — Rejoin and smoother online play, bigger Back buttons, win pause

### Added
- **You can rejoin an online game you left while it is still going.** The
  main menu shows "Rejoin your online game · Room ABCD", the Play Online
  lobby shows a Rejoin banner once the server confirms the game is still on,
  and re-entering the room code works too. A bot plays your seat while you
  are away and hands it back when you return, even after the 30s grace. A
  table with no humans left now plays on for 5 minutes before it ends,
  instead of ending as soon as the last player's grace runs out. Only a seat
  that started with a human can be reclaimed.
- **On a phone, the single-player bar names the rules in play at its top
  right**: the style's flag, plus the table's minimum where it has one
  (🇭🇰 3 faan, 🇹🇼 5 tai). The online table's bar shows the same badge, top
  right, on a phone and on a desktop.

### Changed
- **Online play is smoother under lag.** Your discard leaves your hand and
  lands in your pond the moment you tap it, without waiting for the server;
  if the server turns it down, it goes back. When a lag ends and several
  updates arrive at once, the discards in them land one at a time, 0.42s
  apart (0.2s while catching up on a long backlog), instead of the table
  jumping straight to the newest. On a healthy connection nothing waits.
- **Online, a bot's chi / pon / kan no longer snatches the tile the moment it
  lands, or discards again mid-bubble.** The called tile now stays in the
  pond at least 0.6s before it is taken (it used to vanish ~1ms after it
  arrived), and a bot that has just called, or declared a kan of its own,
  waits ~2s rather than 0.9s before its next move: the PON / CHI / KAN
  bubble clears, then half a second more to take in the new meld.
- **The Play Online lobby no longer shows "unknown message type: room_status"**
  when it is talking to a multiplayer server older than the Rejoin feature.
  The lobby then just offers no Rejoin banner, and a Rejoin already under way
  from the main menu carries on instead of being reported as "That game has
  ended".
- **Online, Continue on the score panel is locked for its first 6 seconds**
  (it counts down on the button), so one player can't skip the scores before
  the others have read them; the server holds an early press until then.
  Single player is unchanged. Two players pressing Continue no longer makes
  the server answer "bad request".
- **The score panel waits another half second after a tsumo or ron**, so the
  winning hand can be seen before it is covered. The server's auto-continue
  waits the same extra time.
- **Every top-left Back is a labelled button**, the same one everywhere: the
  game bar's Menu, the lobby's Menu, the online table's Leave, the builder's
  Back and the character screen's Back. On a phone each clears 44pt. The
  builder's bar is taller on a phone to make room, and its title shortens to
  "Hand Builder" there.

## 2026-09-25 — Centre status pill, room for full ponds, taller tablet tables

### Changed
- **The round/wall/honba/riichi read-out (dealer repeat on Hong Kong and
  Taiwanese tables) is back in the middle of the table**, as one line in a
  wide, short pill with the ponds around it, and gone from the app bar.
  Online tables name the ruleset in it too.
- **Full ponds no longer paint over the seats.** The across seat's portrait
  and placard moved up into the app bar's empty middle, centred over the
  table. Their face-down hand runs along the top of the felt right under the
  portrait, with their open melds on the same line to its left.
  Your portrait and placard are back, centred under your pond, at the side
  seats' size. Pond tiles now size themselves to the room the table has:
  1.25× wherever they fit, and about 1.16× on the phone-shaped canvas. Two
  ponds with four full rows and a riichi stick, plus the pill, always fit
  with at least 5px to spare. Before this, a fourth row ran ~24px into the
  across hand and your placard. The builder, whose bar is full of its own
  controls, keeps the whole across seat on the felt, portrait centred.
- **All three opponents' face-down hands show the same size of tile.**
  A side seat's hand used to shrink when its calls left the column short
  of room; now the hand keeps its size and the melds shrink instead, which
  only happens with four kans.
- **An opponent's face-down hand re-centres when they call.** Its strip is
  sized to the tiles actually in hand (plus room for a draw), rather than
  always to a full 13.
- **Tablets and laptops get a taller table instead of letterbox bars.** The
  canvas keeps its 1600 width, and on screens squarer than 1600:820 it grows
  taller to match, up to 1200. For example, an iPad in landscape gains ~210–310px
  of table. Phones in landscape keep 1600×820. The welcome and character
  screens now centre vertically in whatever height they get.

### Added
- **Sessions record their approximate location.** The ingest looks each new
  session's network (the stored `/24` or `/48`, never the caller's own
  address) up in a new `geoip_city` table and fills `sessions.geo_country`
  and the new `geo_region` and `geo_city` columns. `geo_country` had always
  been empty: it read Cloudflare's `CF-IPCountry` header, and the site isn't
  behind Cloudflare. `./deploy.sh geoip` loads DB-IP's free "IP to City Lite"
  database (CC BY 4.0 — credit "IP Geolocation by DB-IP") and backfills
  existing sessions; re-run it monthly. The table is ~860 MB. A missing or
  empty table only leaves the location null; batches are still stored.

### Fixed
- **A client could forge its recorded IP.** The ingest took the *first*
  `X-Forwarded-For` entry, which is whatever the client sent; nginx appends
  the real peer address after it. It now takes the last entry, and ignores
  `CF-Connecting-IP`/`CF-IPCountry`, which only a client could set here.
  Ordinary visitors get the same `ip_hmac` as before, so grouping by it is
  unaffected.
- **Some IPv6 network prefixes were malformed.** The `/48` was built by
  splitting the address text, so a compressed address like `2601:647::1`
  became `2601:647:::/48`, which isn't valid CIDR. Addresses are now parsed,
  and IPv4-mapped IPv6 addresses are treated as IPv4. IPv4 prefixes are
  unchanged.
- **A triplet won off a discard counted as concealed, in Taiwanese and
  Riichi.** Winning by ron on a two-pair wait scored the completed triplet
  as concealed. In Taiwanese, two other concealed pungs scored Three
  Concealed Pungs (5) instead of Two (2), and likewise up the ladder. In
  Riichi, three other concealed triplets scored Suuankou (yakuman) instead
  of Sanankou + Toitoi, and the triplet took concealed fu. It now counts as
  open, unless the winning tile can instead be read as finishing a sequence
  or the pair. Hong Kong already had this right. Both scorers use one
  shared rule, `ronCompletedTriplet`.
- **New icons could render blank after a deploy.** Icon fonts are tree-shaken
  per build but cached for a day under a fixed URL, so a browser kept
  yesterday's subset (this is how the builder button's tool icon went
  missing). `deploy.sh` now content-hashes each font's name.

## 2026-09-24 — Taiwanese minimum tai

### Added
- **Taiwanese tables can require 1, 3 or 5 tai to win**, with the sheet's 5
  kept as the default. Single player picks it on the character screen,
  online hosts pick it when creating a room, and the app bar and room card
  show it. `Round` enforces it for every seat, bots included, and the guide
  scores waits and pre-ready hands against it. The 5 came from the San Diego
  club sheet and is a house rule, not a standard: in Taiwan any complete hand
  usually wins, and 1 or 3 tai are common house minimums (see
  `docs/TAIWANESE_RULES.md`).

## 2026-09-24 — Hong Kong guide: the bot's speed, the guide's judgement

### Changed
- **The Hong Kong guide now beats `SimpleBot` by 0.270 of a placement, up
  from 0.106**, on 6000 held-out East-only games (seeds 300000+; 0.163 ± 0.030
  better than the previous guide, p < 1e-6), and by 0.492 at a 3-faan
  minimum. Two rules, both only while no opponent is a threat
  (`HongKongGuideTuning.neverStepBack`, `takeShantenCalls`): never break a
  hand up to get further from ready, and take any pung or chow that brings it
  closer. The guide's own valuation still chooses among those lines, and its
  defence is unchanged. Wins per hand went from 0.254 to 0.314 (bot 0.258),
  backward steps from 0.78 to 0.04 per hand (bot 0.38).
- Measured and not adopted, each within ±0.013 of the old guide over 6000
  paired games: reading a threat's exposed sets for a flush (against the bots
  it's noise), rating a threat's own discards safer, pricing a deal-in at its
  measured 7.3 chips or from the threat's visible faan, a softer narrow-hand
  penalty, crediting value pairs and near-flushes before ready, and defending
  against two-set opponents. All stay behind switches that default off.
  Details: `flutter_client/BOT_STRATEGY.md`.

## 2026-09-24 — Riichi auto-discard always on, status line in the app bar

### Changed
- **Riichi auto-discard is no longer a toggle.** Once locked into riichi, the
  drawn tile is always cut on its own, now after a random 0.5–1.5 s pause
  rather than instantly, so it reads like a hand putting it down. It still
  stops for a self-kan or a win, and a tap during the pause still discards at
  once. The Auto-discard chip beside the hand is gone. Solo and online.
- **The round/wall status moved from the table's top-left box to one line in
  the centre of the app bar**, e.g. `東 East 1 · Wall 70 · Honba 0 · Riichi 0`
  (Hong Kong and Taiwanese show `Dealer repeat` instead; online also names the
  style, since that bar doesn't otherwise). It scales down rather than wrapping
  or covering the bar's controls, and the guide panel now starts at the top of
  the table where the box used to be.

## 2026-09-24 — Hong Kong minimum faan

### Added
- **Hong Kong tables can require 1, 2 or 3 faan to win**, besides the default
  0. Single player picks it on the character screen, online hosts pick it when
  creating a room, and the app bar and room card show it. `Round` enforces it
  for every seat, bots included; the guide treats a wait under it as no win,
  or as self-pick-only when Self-Pick's faan lifts it over, and floors its
  pre-ready estimate at it.

## 2026-09-24 — Multi-riichi pricing and a rinshan fix

### Fixed
- **The guide now prices every live riichi, not just the first.**
  `_threatOpponent()` returned the first threatening seat and stopped, so with
  two riichi out the second was invisible: its discards never entered the
  safety read, meaning a tile it had never seen could be ranked genbutsu off
  the first player's pond, and the deal-in cost charged was one opponent's when
  two were waiting. Each tile is now read against each threat separately (the
  most dangerous rating is shown, the summed expected cost is charged, each at
  its own seat), and the riichi lock composes the same way. Self-play measured
  the gap it closes: a discard made with two live riichi deals in 5.97% of the
  time against 2.62% with one — 2.27x — and two are live in 25.9% of hands.
  Paired over 2000 hanchan on identical seeds, deal-ins fell 0.0515 per hanchan
  (p = 5e-13) with wins unchanged. With a single threat every formula reduces
  exactly to the old one. (`ca4d8ee`)
- Rinshan kaihou is scored on a kan's replacement tile, and the replacement no
  longer counts as the last tile of the live wall. (`09a46bc`)

## 2026-09-23 — Taiwanese ruleset

### Added
- **A third ruleset: 🇹🇼 Taiwanese**, ported from the TileSenseTW fork and
  following the San Diego Mahjong Club's 16-tile cheat sheet: 16 tiles a seat,
  a 17-tile winning hand of 5 melds and a pair (or seven pairs and a pung),
  flat additive points with a 5-point minimum to declare hu, no dealer premium
  on the hand's own value but a separate 2/4/6 dealer win-streak bonus, and
  temporary-only furiten. It's in the welcome-screen picker, app-bar toggle,
  online lobby and builder, with a write-up at
  [`docs/TAIWANESE_RULES.md`](docs/TAIWANESE_RULES.md). The Taiwanese-only
  pieces live under `packages/mahjong_core/lib/taiwanese/`;
  `Ruleset.isChineseStyle` covers the table flow it shares with Hong Kong
  (flowers, no riichi, nothing callable off the last discard).
  - `hand_parse.dart` and `efficiency_calc.dart` take a `totalMelds` (4, or 5
    for Taiwanese, from `Ruleset.totalMelds`) instead of a hard-coded 4. The
    guide passes it through too, so its shanten, acceptance, waits and
    call acceptance count a Taiwanese hand against 5 melds rather than
    reading 16 tiles as a finished 4-meld hand.
  - The builder poses 16-tile hands (17 with the draw) under Taiwanese, and
    lists its waits at an exhaustive draw through the new `Round.waitsFor`.
  - A concealed kong is laid down completely face down (`Ruleset
    .hidesConcealedKongs`, Taiwanese only): other seats see four backs until
    the hand ends, the guide doesn't count its tiles as seen, and the
    multiplayer snapshot sends them to other players as blanks. Riichi and
    Hong Kong still show the middle two tiles.
  - **The guide now beats the bots under Taiwanese rules** — 0.146 of a
    placement ahead of `SimpleBot` in your seat over 800 held-out paired
    hanchan (p = 0.008), where it had been 0.26 behind (p = 0.001). It had
    been valuing every Taiwanese line at 0 (`_assessValue` checked for a
    13-tile hand), mixed Hong Kong chips with Taiwanese points, counted a
    self-draw's payment once, and scored every wait as an early win. It now
    prices everything in Taiwanese points, runs a call-aware win model
    (`WinModel.taiwanese`, chosen by `test/taiwanese_tuning_sweep_test.dart`),
    treats 4 exposed sets as a threat and charges a 7-point deal-in. Riichi
    and Hong Kong simulations reproduce their previous results exactly.
    Details in `flutter_client/BOT_STRATEGY.md`.
  - `guide_vs_bots_sim_test.dart` takes `SIM_RULESET` (riichi, hongKong or
    taiwanese).
  - Kyuushu kyuuhai is now gated on `isRiichi` rather than `!isHongKong`, so
    Taiwanese doesn't inherit it.
  - Unselected rulesets in the builder's chip row show just their flag (named
    on hover), so three options fit the tool bar two used to fill.

## 2026-09-22 — Riichi rule fixes, auto-discard, deploy tooling

### Fixed
- **Pinfu was missed on a two-sided wait that finishes on a terminal, and
  wrongly given to edge waits.** `_isRyanmenWait` had its terminal cases
  inverted: 1 completing 123 from 23 and 9 completing 789 from 78 (both
  two-sided) counted as edge waits, while 3 completing 123 from 12 and 7
  completing 789 from 89 (the real penchan waits) counted as two-sided. It now
  matches the wait-fu rule beside it, and a wait that reads as two-sided as well
  as kanchan takes the two-sided reading and its 0 fu.
- **A riichi player could kan their way out of tenpai, then pay noten.**
  `_kanKeepsWait` compared the hand after a closed kan with itself, so every
  riichi kan passed. A kan that broke the wait left a riichi hand that was no
  longer tenpai — and it then paid the noten penalty at an exhaustive draw on
  top of its riichi stick. A riichi closed kan is now offered only for the tile
  just drawn, and only when the hand waits on exactly the same tiles before and
  after. This is the one place bots, the human player and the multiplayer server
  all get their closed-kan options.
- With auto-sort on, the just-drawn tile is no longer filed in among the sorted
  tiles: it stays at the far right, slightly spaced from the rest, exactly as it
  does with auto-sort off.
- **A riichi tsumo showed its winning tile twice on the result screen.**
  Every drawn tile is added to `seat.hand` on draw, win or not, so the
  self-drawn winning tile was already sitting in the hand `ScoringView`
  loops over — and then rendered *again*, highlighted, in the separate
  "winning tile" slot right after. The main loop's filter (`w.hand.where((t)
  => t != winTile)`) already existed for Hong Kong self-picks but was
  wrongly scoped to `hk` only; it now always applies, which is also a no-op
  for a ron (whose winning tile is never part of `w.hand` to begin with, so
  nothing to filter). New test: `flutter_client/test/scoring_view_test.dart`.
- **Hong Kong wins spoke a generic "win" line instead of ron/tsumo, offline
  and online.** `GameController._playRoundEndSfx` and `OnlineGameController
  .playRoundEndVoice` deliberately swapped in `VoiceKind.win` for Hong Kong,
  reasoning the ron/tsumo clips say the Japanese terms out loud. Riichi and
  Hong Kong now voice the same line for the same win kind — a discard win
  plays ron, a self-draw plays tsumo — even though Hong Kong's own button
  labels for the two stay "Win" / "Self-pick" (`Ruleset.ronLabel`/
  `tsumoLabel`, unchanged). The plain ron/tsumo blip (`SfxKind`) already
  played under both rulesets; only the spoken character line was gated.
  Updated `flutter_client/test/online_win_voice_test.dart`'s two Hong Kong
  cases; new `flutter_client/test/hong_kong/hk_win_voice_test.dart` covers
  the offline path.
- **Hong Kong hands almost never got the winner's celebratory "yeah" or the
  discarder's resigned acquiescement, offline or online.** Both
  `GameController._playRoundEndSfx` and `OnlineGameController
  .playRoundEndVoice` gated that chain on `HandScore.limitName` being
  non-empty — for riichi that means mangan+, exactly as intended, but Hong
  Kong's own `limitName` only flags the payment table's 13-faan cap, which
  an ordinary game essentially never reaches. Any Hong Kong win under that
  cap, however large, silently played only the plain win line. New
  `Ruleset.isBigHand(HandScore)` (`packages/mahjong_core/lib/ruleset.dart`)
  gives Hong Kong its own, actually-reachable threshold — 5+ faan, the same
  "scale stops just doubling" position mangan occupies among riichi hands —
  and both call sites now go through it. New test:
  `packages/mahjong_core/test/ruleset_test.dart`; extended
  `flutter_client/test/online_win_voice_test.dart` with a 5-faan case.
- **Multiplayer chi/pon/kan only ever played the plain call blip — no
  character voice line, unlike offline.** `OnlineGameController
  ._playCallSfx` detected the call (via `newMeldKind`) and played its `SfxKind`
  but never looked up the caller's character to voice it, the way
  `GameController._playCallSfx` always has. Pulled the caller-voicing logic
  into a new testable `OnlineGameController.playCallVoice`, mirroring
  `playRoundEndVoice`. New tests in
  `flutter_client/test/online_call_sfx_test.dart`.
- **Multiplayer always dealt in join order — the room's creator was always
  East and dealt first, guests always seated in the order they joined.**
  `TableLoop.start` now randomizes who sits where (`_shuffleSeats`) before
  filling any still-empty seat with a bot. Since a live connection's
  message handler used to cache its own seat number as an int at
  `join_room`/`create_room` time, reseating players out from under an
  already-open socket would have stranded it on the wrong index —
  `server.dart`'s handler now resolves a connection's current seat by guest
  ID on every message instead of caching it, so the reindexing needs no
  coordination with already-connected clients. New test:
  `server/mp/test/seat_shuffle_test.dart`; updated
  `room_flow_test.dart`'s disconnect/bot-takeover test, which had hardcoded
  the pre-shuffle join-order seat.
- **Multiplayer: whoever wasn't dealt server seat 0 saw the wrong player at
  their own "you" spot, and the wrong character controlling their
  neighbors.** `buildRoundFromSnapshot` deliberately rotates every seat
  index so the local `Round` always has "me" at local seat 0 — the
  assumption `TableView`/`HandView` are built on — but
  `OnlineGameController.seatLabel`/`characterForSeat` still compared that
  local seat number directly against `lobbySeats`, which is a plain,
  unrotated copy of the server's seat roster. The two only happened to
  agree when a player's real server seat *was* 0, which is why this went
  unnoticed until someone was dealt into a different one: they'd see
  whoever the server calls seat 0 labeled "(you)" and controlling their own
  portrait, with everyone else's positions similarly offset. Both methods
  now convert the local seat back to the real server seat
  (`(localSeat + mySeat) % 4`) before looking it up; `lastBotTakeoverSeat`
  (set straight from the server's own absolute seat number) is converted
  the other way when a `bot_takeover` message arrives, so it stays in the
  same local frame every other seat number this controller exposes uses.
  New test: `test/online_seat_rotation_test.dart`.
- **Multiplayer round-ends only ever played a plain chime — no character
  voice acting on a win, and nothing at all for a mangan+ deal-in.**
  `OnlineGameController._playRoundEndSfx` had intentionally dropped every
  voice line, reasoned as "the fixed bot-persona voice lines don't make
  sense once other seats are real people" — but every seat online already
  has a real, displayed persona (the lobby character picker, portraits at
  the table), so there was nothing mismatched about voicing it. It now
  chains the same way `GameController` does: the winner's line, a mangan+
  win adds their celebratory "yeah", and a mangan+ ron adds the discarder's
  resigned "acquiescement" — sourcing each seat's character from the
  server's assignment. Chi/pon/kan still only get the plain call blip (not
  yet their spoken line) — narrower scope, not a different rationale. New
  tests: `test/online_win_voice_test.dart`.
- **Multiplayer never played a sound for chi/pon/kan, in either ruleset.**
  `OnlineGameController`'s sound handling only ever covered discards and
  round-end wins (`_playTurnSfx`/`_playRoundEndSfx`) — calls had no path to
  `Sfx.i.play` at all. The protocol has no "seat N just called" signal the
  way it has `discardSerial`/`lastDiscardSeat` for a discard, so the new
  `OnlineGameController.newMeldKind` detects one the same way a reconnecting
  client would have to: comparing meld counts between the last snapshot and
  this one, per seat. Character voice lines remain intentionally dropped
  online (see the comment above `_playTurnSfx`) — this only restores the
  plain call blip every other action already had. New tests:
  `test/online_call_sfx_test.dart`.
- **Multiplayer: your own character could silently not match what you were
  actually assigned.** `Room.resolveCharacter` substitutes a different
  persona when the one you request is already taken by an earlier seat in
  the room, but `OnlineGameController.myCharacter` (and so the lobby's "you
  are ___" picker) kept showing the request rather than the assignment —
  every other seat's roster row, and the table once the game started, showed
  the real one, so the two visibly disagreed. `_applyRoomState` now
  reconciles the local guest identity to match `room_state`'s actual
  assignment for your own seat as soon as it arrives. New server-side
  regression test: `server/mp/test/room_flow_test.dart`.
- **A stalled audio fetch could permanently silence voice lines for the rest
  of the session.** `AudioBackend._load` (web) awaited `fetch` +
  `decodeAudioData` with no timeout. `Sfx._pumpVoice`'s watchdog only arms
  once a clip has *loaded*, so a request that never settled (a flaky
  connection, a backgrounded tab throttling network requests) never armed it
  either: `_voiceBusy` stayed `true` forever and every later line queued up
  silently behind it. `_load` now bounds the fetch/decode at 5s, turning a
  hang into an ordinary, already-handled failure that unblocks the queue.

## 2026-09-21 — Chi run choice

### Added
- Chi now lets you choose the run when a discard could make several (3456m
  offered 5m gives 345m, 456m and 567m): one button per run, with the guide's
  pick starred while it is on. Previously the guide's choice was made for you.
- "Riichi available" now shows in the hand bar whenever riichi is legal, not
  only when the guide would declare it; it adds "recommended" only while the
  guide is on.
- The mascot now sits to the left of **Single Player** on the start screen, as a
  hint that the guide is part of offline play.
- The character-select screen has a **Game length** choice: hanchan (半庄,
  default) or East only (东风战).
- The mascot art is replaced everywhere it is used (in-app, favicon, PWA icons —
  now `-v3` to bust caches, README).
- **A third guide dial, Strategy: Points or Placement, riichi only.** Points
  is the reference model this whole engine was built and tuned against, and
  is unchanged. Placement (opt-in, `kDefaultStrategy` stays Points) runs
  every points-flavoured term — payout, riichi deposit, deal-in cost,
  commitment cost — through a new closed-form heuristic,
  `PlacementUtility.placementValue` (`lib/logic/placement_utility.dart`): a
  logistic in each opponent's score gap, scaled by hands left in the game, no
  simulation or opponent-hand modelling. `DiscardLine.placementExpectedValue`
  is always computed alongside `expectedValue` so the panel can show both;
  only the active dial's figure drives sorting and the recommendation. Riichi
  vs damaten is compared directly on placement value when the dial is on
  Placement, instead of the fixed points threshold Points uses. Hidden and
  pinned to Points under Hong Kong, same treatment as Style, for a different
  reason — see `flutter_client/BOT_STRATEGY.md` and
  `flutter_client/EXPECTED_VALUE.md#strategy--points-or-placement-riichi-only`.
  New tests: `flutter_client/test/placement_strategy_test.dart`.
- **An "EV (HMR)" comparison column beside Expected Value.**
  `DiscardLine.expectedValueHmr` is `winProbability × averagePoints` and
  nothing else — no honba/riichi-stick bonus, no risk, lock-in, commitment
  or Style/Focus term. It mirrors the "E.V." stat in HMR (Hitori Mahjong
  Renshuuki), a closed-source solo tsumo-only trainer with no code or data
  ties to this project: its E.V. was worked out empirically from its own
  simulation log as total points scored ÷ hands played, which is exactly
  win rate × average winning score, and it has no other terms because it
  has no other seats to add a bonus from or a deal-in to price. The column
  is purely informational — it never drives the recommendation — and both
  the header and each cell carry a tooltip working through the arithmetic,
  same as Expected Value's.
- **Tapping an EV (HMR) number opens charts of how it was made.** The cell
  is underlined and clickable; the tooltip stays on hover / long-press. The
  page (`lib/ui/ev_explainer_dialog.dart`, hand-drawn with `CustomPainter`
  so there is no new dependency) shows the chance of finishing turn by turn
  — cumulative line plus a per-turn bar chart, with the reached-tenpai line
  before tenpai — the inputs the estimator was given, what the win pays, and
  a waterfall carrying EV (HMR) up to the Expected Value column through
  honba/sticks, the Focus tilt, and each cost. Touch, drag or hover a chart
  for any turn's numbers. To feed it, `DiscardLine.winBreakdown`
  (`WinBreakdown` / `WinTurn` / `WinEstimator`) now records the per-turn
  series `_winChanceOverTurns`, `_winProbabilityFromShanten` and the
  tenpai lookahead were already computing and discarding; no number the
  guide produces changes. New tests:
  `flutter_client/test/ev_explainer_test.dart` (each line's series ends on
  its table win probability, the waterfall lands on Expected Value, tap →
  dialog).

## 2026-09-21 — Guide panel tooltips and tables

### Changed
- **The STYLE, FOCUS, STRATEGY and PLACEMENT tooltips are bulleted, with real
  tables, and the Safety section is always in the guide.** Every heading
  tooltip now follows one layout — a one-line answer, bullets, a table where a
  reference table is in play, then the formula. New tables: typical ukeire by
  shanten (Ukeire / Accepts); deal-in chance by safety rating with what earns
  each rating (Safety, riichi and Hong Kong's own scale); risk weight, damaten
  bar and the payout each Style stays quiet from; what Speed counts a payout
  and a chance as (FOCUS, in chips under Hong Kong); and what ±8,000 points is
  worth at an even table, with a big lead, far behind, and on the last hand
  (PLACEMENT). The tables are real `Table` widgets inside the tooltip, so
  columns line up in any font, and every value is read from the engine. The
  Safety, Risk and Detail columns are no longer hidden until a riichi is out:
  they always show, with "—" when there is nothing to defend against, so their
  tooltips are reachable on any turn under either ruleset (Detail is 80px wide,
  down from 92, to keep the table inside the panel). New tests in
  `flutter_client/test/guide_tooltips_test.dart`.
- **The guide's glossary under the table is gone; every heading and dial
  that names a concept explains itself on hover instead.** Shanten / Away,
  Ukeire / Accepts, Safety, Risk, Detail, Placement, and the STYLE / FOCUS /
  STRATEGY dial names each carry a tooltip, and the GUIDE title keeps the
  legend with no heading of its own (green / yellow tile, the pause key — not
  shown in the scenario builder, which has none). The tooltips hold the
  heuristics behind each concept — the Speed payout and chance curves, the
  Style risk weights and damaten bars, the placement model with a worked
  example, the deal-in rate by rating, the commitment charge, the
  typical-ukeire table — read live from the engine through a new read-only
  `GuideConstants` (and `HandFocus` / `PlayStyle` / `PlacementUtility`), so
  retuning a constant cannot leave the text stale. Each section of the
  Expected Value tooltip now ends with a pointer to where its working lives.
  The pre-tenpai payout placeholders (3,900 / 5,800 closed, 2,000 / 2,900
  open) are named constants instead of inline literals, and the tap-through
  chart page states them. Also fixed a stale mention of the removed Value
  focus setting. New tests: `flutter_client/test/guide_tooltips_test.dart`;
  `safety_test.dart` and the two scenario tests now assert on the tooltips
  instead of the deleted bullets.
- **The Expected Value and EV (HMR) tooltips are shorter and quote the chance
  of finishing to two decimals.** Each general explainer is a few one-line
  parts instead of paragraphs (formula, then chance / payout / risk / focus),
  and the worked "THIS CUT" block now shows the multiplication behind its
  "so on average" row — `= 33.10% x (11,740 + 300)` — so the number can be
  checked by eye. The chance reads `33.10%` rather than `33%` (and the
  explainer dialog's headline matches). The HMR tooltip drops its long URL
  paragraph for a one-line description of what HMR's E.V. is; the link stays
  in `EXPECTED_VALUE.md`. No number changes. Tests:
  `flutter_client/test/ev_explainer_test.dart`.
- **The Style dial is hidden under Hong Kong rules and pinned to Balanced.**
  Style has no riichi or damaten left to weigh there — two of its three terms
  were already dead code — and a 14,000-game sweep (`_dialEffects` in
  `test/policy_sweep_test.dart`) found no placement effect from the third
  either (every pairwise style comparison Holm p = 1.0), while Speed still
  beat Balanced focus at every style (p ≤ 4e-5). `GameController` and
  `ScenarioController` now pin `playStyle` to Balanced on switching to Hong
  Kong and restore the prior riichi style on switching back; the app bar,
  builder toolbar and guide panel all hide the chip while Hong Kong is
  active. Riichi is unaffected. Details:
  `flutter_client/BOT_STRATEGY.md#style-does-nothing-under-hong-kong`.
- **Measured, and not adopted: a call-aware, self-play-calibrated Hong Kong
  win model.** `TileEfficiencyCalculator.callAcceptance` counts tiles a hand
  could pung or chow forward; the win model's constants now live in
  `WinModel` (riichi's are unchanged and pinned by a test); and
  `test/hong_kong/hk_calibration_data_test.dart` plus
  `tools/fit_hk_win_model.py` fit them to self-play. The fit predicted far
  better (held-out log loss 0.5575 → 0.5246) but played no better: 0.014 of a
  placement ahead of the shipped guide over 6000 paired games, p = 0.40.
  Calibration without calls played worse than the bot. The shipped model is
  unchanged. A 6000-game held-out run also revised the shipped guide's lead
  over the bot: **0.062 of a placement pooled over 10,000 held-out games**
  (±0.029, p = 2.6e-5), not the 0.116 first measured.
- **The Hong Kong guide now beats the bots.** It placed 0.063 behind
  `SimpleBot`; it now places ahead — 0.116 on its first 2000 held-out
  games, 0.062 pooled over later runs — 0.179 ahead of its old self. Two
  Hong Kong-only settings in `HongKongGuideTuning`: the pre-ready penalty on
  narrow hands is halved (a narrow hand can pung or chow forward), and a
  threat needs three exposed sets, not two. Per hand, steps away from ready
  fell from 1.84 to 0.76, hands reaching ready rose from 41% to 51%, turns
  defending fell from 2.96 to 0.58, and wins rose from 0.216 to 0.247 (the
  bot: 0.249) with 15% fewer deal-ins than the bot. New opt-in harnesses:
  `test/hong_kong/hk_guide_diag_test.dart` and
  `test/hong_kong/hk_tuning_sweep_test.dart`. Riichi is unaffected.
- **The guide starts on Aggressive / Speed under riichi, and Speed under Hong
  Kong** (Style is hidden there — see above). New games and the builder open
  on those defaults; switching rulesets restores whatever riichi's Style was
  set to. `EfficiencyValueContext` keeps Balanced / Balanced as its reference
  default. Evidence, in `flutter_client/BOT_STRATEGY.md`: in riichi every
  Speed and Balanced pairing beats the control bot (0.11–0.26 placement,
  Holm-corrected); in Hong Kong Speed beats Balanced focus at every style
  (p ≤ 4e-5, `_dialEffects`).
- `policy_sweep_test.dart` gained `SWEEP_RULESET` and Holm-corrected,
  best-arm comparisons.
- **Flowers and seasons are real tiles** — 梅 蘭 菊 竹 / 春 夏 秋 冬 with their
  pictures, in colour, and the seat number 1–4 in red top-right like the suit
  tiles. `tools/render_tiles.py` now renders them (plus a character layer);
  the 34 existing tile images are unchanged.
- **🇯🇵 Riichi / 🇭🇰 Hong Kong** flags on every ruleset toggle, with links to
  each ruleset's rules PDF on the welcome screen and a rules button in the
  game's app bar.

## 2026-09-14 — Hong Kong ruleset

### Added
- **Hong Kong rules, alongside riichi.** A Riichi / Hong Kong toggle on the
  welcome screen, in the game's app bar (switching deals a new game) and in the
  builder. Hong Kong follows *HKMJ Cheat Sheet 1.0* with a 0-faan minimum:
  144 tiles with flowers and seasons, the sheet's faan patterns and New Style
  discarder-pays-all table, four-wind games, and no riichi, dora, furiten,
  honba or draw payments (`docs/HONG_KONG_RULES.md`). One shared engine
  branches on `Ruleset`; Hong Kong-only scoring, wall and safety live in
  `lib/logic/hong_kong/` (now `packages/mahjong_core/lib/hong_kong/`). Riichi defaults and behaviour are unchanged: the
  178 existing riichi tests give identical results, with 101 Hong Kong tests
  and 4 toggle tests added.
- **Gameplay telemetry.** A new `server/` Dart service ingests
  match / round / decision batches into Postgres; the client
  (`lib/telemetry/`) buffers them and sends with `navigator.sendBeacon`
  (fire-and-forget, batched — a dead endpoint never touches gameplay). **On by
  default in release web builds**, pointed at `https://app.ericrxu.com/ingest`;
  debug builds, `flutter run`, and every VM test are inert. Opt out with
  `--dart-define=TELEMETRY=false`; repoint with `--dart-define=TELEMETRY_ENDPOINT`.
  Records whether the guide's recommended action was taken (`followed_guide`)
  and whether autoplay was on (`auto`). No raw IP is stored — only a keyed hash
  and a `/24`–`/48` prefix. Deploy runbook: `server/DEPLOYMENT.md`.
- **Chi is now part of the game.** The round offers it to the seat immediately
  after the discarder (and only that seat), bars it during riichi, and ranks it
  below pon, kan and ron. Where a discard could complete more than one run
  (holding 34567p and offered 5p), the guide scores each and takes the best, so
  the CHI button stays a single tap — `resolveCalls` gained an optional
  `chiLow` map naming the run a caller wants. The opponents still never chi:
  `SimpleBot` intentionally has no chi logic.
- The guide now advises on **calls**, not just discards: ron, chi, pon and
  closed / open kan. Every option is scored through the same expected-value model the
  discard table uses — the state it leaves you in once melds are counted — and
  then has to clear three hard rules: it must advance the hand, leave a yaku to
  finish on, and not commit you while a riichi is out and you are still behind.
  Kan must preserve the shape and a valid yaku path; its payoff (a fresh dora
  indicator) still helps the opponents too. The call prompt shows the verdict
  *and* the reasoning.
- Full riichi furiten rules on the Flutter client: own-discard furiten,
  temporary furiten from a passed-up winning discard (cleared on the next draw),
  and permanent riichi furiten. No seat — human or bot — can ron on a furiten
  wait, and the human seat shows a FURITEN marker on its placard and hand bar.
- On an exhaustive draw the score screen now opens every tenpai seat's hand and
  spells out its waits, as at a real ryuukyoku.
- `BOT_STRATEGY.md`: a plain-language comparison of the opponents' `SimpleBot`
  heuristic against the guide that plays your seat.
- `EXPECTED_VALUE.md`: a walkthrough of the expected-value model — the inputs,
  the pre-tenpai vs. tenpai estimators and their formulas, the riichi/damaten
  plan selection, the riichi-danger discount, and how calls are scored on the
  same scale.

## 2026-09-05 — Flutter-only, and Autoplay plays from the guide

### Changed
- The repository is Flutter-only; the retired desktop client and its build
  assets have been removed, along with stale documentation references.
- Unused voice source recordings now live under `tools/audio_sources/` instead
  of shipping in the Flutter asset bundle.
- **Autoplay now plays your seat from the guide**, not from the opponents'
  heuristic. It follows the recommended discard, the riichi/damaten verdict,
  the call advice and the concealed-kan verdict. Previously `_botOrAutoTurn`
  handed your seat to `SimpleBot` like any other, so the analysis on screen was
  display-only and Autoplay ignored it — despite the README documenting the
  opposite.
- The efficiency/EV guide and hand auto-sort are now both **off** by default, so
  a new game starts on the plain table with tiles in draw order. The clefairy
  button and the sort button (both in the hand bar) still turn them on
  per-session.
- The guide panel is now titled "GUIDE" (was "TILE SENSE GUIDE"), and its
  Expected Value column is narrower — it was the one column left unconstrained
  and ran far wider than it needed to.
- The clefairy guide-toggle now lives once, in the bottom bar just left of the
  GitHub link and sized to match it. Removed the duplicate clefairy marks from
  the app bar and the guide panel header.
- Flutter web: the browser tab icon is now clefairy instead of the default
  Flutter mark.
- Flutter client: a small "Built with Flutter" credit (the stock `FlutterLogo`
  widget, linking to flutter.dev) sits bottom-right of the hand bar, after the
  GitHub link.
- The Flutter client is now landscape-only on every target: `main()` locks
  orientation via `SystemChrome`, and the Android manifest, iOS `Info.plist`,
  and `web/manifest.json` are all pinned to landscape (bringing Android/iOS to
  parity with the web build's landscape gate). The web PWA manifest's
  background/theme colours now match the app's letterbox instead of the Flutter
  default blue.

## 2026-09-04 — Web audio latency and kan guidance

### Fixed
- Guided kan advice now rejects a kan that would leave an open hand without a
  yaku, matching the existing pon/chi minimum.
- Web audio latency. Every voice line is a separate file that `audioplayers`
  fetches at the moment it wants to play it, and the bundle carried no
  `Cache-Control`, so each sound made a `304` round trip before it could start
  — barely noticeable on desktop, audible lag on mobile. `Sfx.preload()` now
  warms every clip through the browser's HTTP cache on the first gesture (in
  small batches, evicting the bytes so they aren't held in Dart memory too),
  and `DEPLOYMENT.md` documents the nginx side: media cached for a day, app
  shell still `no-cache` so deploys land.
- Dora sitting inside a **called meld** was never counted. `scoreHand` built its
  tile list from the concealed hand plus the winning tile only, so a ponned dora
  scored nothing and the honitsu/chinitsu suit check couldn't see a meld in a
  second suit. Every open hand was undervalued — a yakuhai pon carrying three
  dora was priced at ~770 points instead of ~5800.
- The pre-tenpai expected-value model spent the *whole* remaining wall on every
  step toward tenpai, so a wide 3-shanten hand scored higher than a narrow
  1-shanten one. The draws left are now shared across the steps still needed,
  which is what makes "call vs. stay put" comparable at all.
- A voice line's stall watchdog was armed before playback had even started, so
  a call whose audio failed outright (no plugin, or a blocked autoplay) left an
  8-second timer running with nothing to cancel it. It is now armed only once
  the clip is actually playing, which is the case it exists to cover.
- The guide panel's call recommendation ("Recommended: PON / PASS") was
  `SimpleBot`'s output presented as guide advice; it now comes from the
  expected-value advisor, as does the Autoplay discard hint.
- Flutter web: tiles no longer render blank on Chrome for mobile. Tile faces
  were drawn as Unicode Mahjong Tiles glyphs via `Text`, which depends on the
  browser having — and having already *loaded* — a font covering that block:
  missing on stock Android fonts entirely, and (even after bundling a subset
  font directly) still a race against asynchronous web font loading relative
  to first paint. Tile faces are now bundled PNGs (rasterized once at build
  time — see `tools/render_tiles.py`), which has no such dependency and
  renders identically everywhere.
- Flutter web: sound now plays reliably on mobile Safari and mobile Chrome, not
  just desktop. Each `Sfx` player drives its own `AudioContext`, which starts
  suspended until resumed from a user gesture; the unlock/prime now happens via
  a native DOM listener attached directly to `window` (`lib/game/
  gesture_unlock_web.dart`) instead of through Flutter's own pointer-event
  pipeline, which on strict mobile browsers was one hop too many for the
  eventual `resume()` call to still count as gesture-linked — and it keeps
  priming on every gesture rather than only the first, since mobile Safari in
  particular can need more than one attempt, or a context can be re-suspended
  later. Every play call also dropped its redundant `stop()`-before-`play()`
  (`AudioPlayer.play()` already restarts from the beginning on its own),
  removing another `await` between a tap and the actual native `play()`. The
  voice channel still runs a serial queue so overlapping lines (e.g. a call
  line into the round-end chain) can't abort each other's `play()`.
- Flutter client: layout no longer varies by browser — a tap-heavy centre
  status block rendered taller and the rotate-to-landscape prompt's line
  spacing looked looser on some mobile browsers (Chrome in particular) than
  others (Safari, Firefox). Every browser sets its own default text-scale
  factor independently of the page's own layout, and this app is authored
  entirely in fixed logical pixels scaled as one unit — so the fix pins
  `MediaQuery.textScaler` to `TextScaler.noScaling` app-wide, matching the
  fixed-canvas design instead of at the mercy of each browser's default.
- Flutter client: ura dora is now actually revealed. The dead-wall's ura row was
  wired up but never shown (its `revealUra` flag was never set), so a riichi win
  never displayed which tiles counted; it now reveals once a riichi hand wins
  the round. The score screen also lists the dora (and, on a riichi win, ura
  dora) indicator tiles themselves next to the han count, not just the "Dora N"
  line.
- Flutter client: an opponent's hand and everything centred around it (portrait,
  placard, melds) no longer visibly shifts every time that seat draws then
  discards. The concealed-hand strip now reserves a fixed footprint for the
  largest case (13 resting tiles + the drawn tile) instead of growing and
  shrinking with the tile count, so the seat only settles once the discard-cut
  animation shows whether it was the drawn tile or one from the hand.
