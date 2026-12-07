# RealmRank — the front page of gno.land

**Every realm on gno.land, ranked by the builders who stake on them.**

RealmRank is an on-chain curation registry for gno.land realms. Builders
register a realm (path + name + one-line purpose). Anyone can endorse a
registered realm by staking a small GNOT deposit with the call — the
deposit is returned in full when the endorsement is withdrawn.
Endorsements are stake-weighted and **decay**: their weight halves every
50,000 blocks, so the ranking reflects current conviction, not ancient
stake, and new realms can rise.

## Why this must be on-chain

A ranking in a web2 database is just an opinion a website shows you.
RealmRank's ranking is **state other realms can read and react to**:
any realm can import RealmRank and call `TopPaths(n)` / `GetScore(path)`
in its own logic — a launchpad can feature the top-ranked realms, a
wallet can warn on unranked ones, a DAO can gate on score. That only
works if the ranking itself lives on-chain, computed from deposits that
cost the endorsers something real. That is what this realm does — and
it is not just a claim: the companion realm **RealmRank Reader**
(deployed below) holds no registry of its own and renders this exact
ranking purely by cross-realm call, the way any consumer realm would.

## Live on Onyx testnet

- Realm: `gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank`
- Board (no wallet needed):
  https://onyx.testnets.gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank
- Deploy tx: `tC2FqDGPQlCnufpcU1E6WVMURoFtutc7gGVlrz43apM=` (Onyx
  height 1685625, 7 Dec 2026) — Render verified live on-chain.
- Seed txs (register/endorse loop executed live): **done 7 Dec 2026 —
  8 registrations + 7 endorsements, 15/15 confirmed on-chain.** The
  board then read: #1 TavernTab 800000 (2 endorsers), #2 YuleCircle
  450000, #3 BagiDuit 400000, #4 RealmRank 250000, #5 Quester 200000,
  #6 TavernBets 150000, plus OracleBoard and ShiftCover registered at
  0 stake. Register txs: `g5LQTvVs6XXoBrIO+28Pu/t+iqy/PGcJ6iKlMIffTUE=`,
  `CXyKoG+yoaV1afb3A4/beu1rTEDJTnRvxMX94i+rLe4=`,
  `m02fickUkVH4l9dLFYbFi95ruLC8dSMOIMlRNwgjhu4=`,
  `90H2YRIBf0vItiGAebUOtO3k9ErtvSB6n0+WSrJTWDA=`,
  `QVZroZQIA0wOHtiP0m5z+hIW9opsRWt8u7ExOGlRFQw=`,
  `m5f7+5fEFb1c/VK2gLPFg4wfijhKB2jTdysh0uKyVww=`,
  `e6cpXqZSaliu6lnkNb7DrRtuTF7nKwQjqzk/nUPegys=`,
  `rcsW0NjS62072BhR0WKom+NnATYT6DPwt/dCBnfzNC4=`. Endorse txs:
  `h3NlUaCOQ4wtoBP8OPVXUb8q8t8xNhw380raen0gTRQ=`,
  `Sb8PeYEXkgap1t3HKL/8sumB8dFpS66zw2andBZvZ7Y=`,
  `E2mxlJI3BO9ytuGYb254z6HwSMc9n169p+/1QfA+JGg=`,
  `nTignujIeXC/ICkVKcwK5uOuUytMpjIROTLGKgL5784=`,
  `C5/i8pHeRvLryWd6HEjt5sMhEG/HCrUU0puLQ+7QHo8=`,
  `iQb4nSfweRjW0WGiTmKkKQ5qGMkQXqPSQlq15v471hw=`,
  `OCD1MGnuLAIi1cS8y9G46MQWyKxO78p9j8IIduWSB28=`.
- **Reader realm (the cross-realm proof)**: `gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrankreader`
  — browse it at
  https://onyx.testnets.gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrankreader
  Deploy tx: `G7vTxV2WldMFVjkMWk1SAmbbw4bVly7D89kswUKw2PE=` (Onyx
  height 1686438, 7 Dec 2026). It imports RealmRank and renders the
  top-5 purely from cross-realm calls; its `Featured()` /
  `FeaturedScore()` answers are queryable the same way.
- **Full loop, closed live (7 Dec 2026)**: the reader realm itself was
  registered in RealmRank (tx
  `Ut6MO5hXdNtu09bHSfMu7Q9M/sW4tL0sCs9hYSiHPgc=`, height 1686468),
  endorsed with 500000ugnot from a second key (tx
  `+30FNRx3WaDdzCoKAx64NUub+n3Lq9u054xtz3/Uu9A=`, height 1686476 — it
  climbed straight to #2), then the endorsement was withdrawn (tx
  `GgmeUM/5IA7QnHJed6RXl3zCI7LALfCT61IgrlOBEMY=`, height 1686490):
  the tx event shows the full 500000ugnot moving back to the endorser.
  The registry now holds **9 realms**.

The board as read live from chain (`vm/qrender`, height 1686493,
after the withdraw — scores are decayed, stake is raw ugnot):

```
8 realms registered at seed time; 9 now. Top of the current board:
| # | Realm        | Score  | Staked | Endorsers |
| 1 | TavernTab    | 800000 | 800000 | 2 |
| 2 | YuleCircle   | 450000 | 450000 | 1 |
| 3 | BagiDuit     | 400000 | 400000 | 1 |
| 4 | RealmRank    | 250000 | 250000 | 1 |
| 5 | Quester      | 200000 | 200000 | 1 |
| 6 | TavernBets   | 150000 | 150000 | 1 |
| 7–9 | OracleBoard, RealmRank Reader, ShiftCover | 0 | 0 | 0 |
```

And the same board as rendered **by the reader realm** (cross-realm
read at height 1686482, while its own endorsement was live — it lists
itself at #2):

```
RealmRank registry size: 9 realms. Top of the board, as read by this realm:
| 1 | …/taverntab       | 800000 | 800000 | 2 |
| 2 | …/realmrankreader | 500000 | 500000 | 1 |
| 3 | …/yulecircle      | 450000 | 450000 | 1 |
| 4 | …/bagiduit        | 400000 | 400000 | 1 |
| 5 | …/realmrank       | 250000 | 250000 | 1 |
Featured realm: gno.land/r/g1u70h54xphw9qgkzzwn6jujeegxqtdfqvzc9dec/taverntab
```

> Status (7 Dec 2026): **DEPLOYED, LIVE AND SEEDED on Onyx — and
> consumed cross-realm by a second deployed realm.** The registry
> holds 9 realms with a live, stake-ordered ranking (verified via
> `vm/qrender`); the full register → endorse → withdraw loop has been
> executed on the live deployment, deposit returned in full. The
> reader realm renders the same ranking from cross-realm calls alone.
> Code and tests complete (below); deploy executed via
> `scripts/deploy.sh` after the faucet claim landed (deployer funded
> 100 GNOT, confirmed on-chain); seed executed from the three project
> keys (endorser-b topped up by an internal transfer from the deployer
> after the faucet's per-IP claim limit refused its second claim).

## Tests

RealmRank suite (`gno test -v .` in `realmrank/`):

```
=== RUN   TestRegisterAndCount
--- PASS: TestRegisterAndCount (0.00s)
=== RUN   TestRegisterValidation
--- PASS: TestRegisterValidation (0.00s)
=== RUN   TestEndorseStakeAndScore
--- PASS: TestEndorseStakeAndScore (0.00s)
=== RUN   TestEndorseTopUp
--- PASS: TestEndorseTopUp (0.00s)
=== RUN   TestEndorseGuards
--- PASS: TestEndorseGuards (0.00s)
=== RUN   TestDecayedWeight
--- PASS: TestDecayedWeight (0.00s)
=== RUN   TestScoreDecaysWithHeight
--- PASS: TestScoreDecaysWithHeight (0.00s)
=== RUN   TestTopPathsOrdering
--- PASS: TestTopPathsOrdering (0.04s)
=== RUN   TestWithdrawReturnsDeposit
--- PASS: TestWithdrawReturnsDeposit (0.00s)
=== RUN   TestRenderBoard
--- PASS: TestRenderBoard (0.01s)
=== RUN   TestRenderRealmDetail
--- PASS: TestRenderRealmDetail (0.00s)
=== RUN   TestReadsOnUnregistered
--- PASS: TestReadsOnUnregistered (0.00s)
=== RUN   TestTopPathsTieBreak
--- PASS: TestTopPathsTieBreak (0.00s)
=== RUN   TestMixedAgeDecayScore
--- PASS: TestMixedAgeDecayScore (0.00s)
=== RUN   TestRegistryCap
--- PASS: TestRegistryCap (0.01s)
=== RUN   ./loop_filetest.gno
--- PASS: ./loop_filetest.gno (gas: 3144914)
ok      . 	2.02s
```

Reader suite (`gno test -v .` in `realmrankreader/`):

```
=== RUN   TestReaderEmptyRegistry
--- PASS: TestReaderEmptyRegistry (0.00s)
=== RUN   ./reader_filetest.gno
--- PASS: ./reader_filetest.gno (gas: 3285318)
ok      . 	1.76s
```

**18/18 green across both packages** (re-run 7 Dec 2026): RealmRank
carries 15 unit tests (validation, stake accounting, top-up, guards,
decay math, decay-over-height, mixed-age decay across endorsers,
ranking order incl. stake and path tie-breaks, Render board + detail
renders, reads on unregistered paths, the 500-realm registry cap, and
a full withdraw returning the deposit to the exact ugnot) + 1 filetest
running the complete register → endorse → withdraw loop in a fresh VM.
The reader suite adds an empty-registry unit test and a filetest that
populates RealmRank and reads the ranking back **through the reader
realm** — the cross-realm consumption, tested as well as deployed.

Run them yourself (toolchain v1.8.1): the prebuilt `gno` binary
resolves stdlib sources from a matching source checkout, and filetests
resolve the realm import inside the examples workspace — the same quirk
other Onyx realms document. Verified procedure:

```bash
curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh -s -- --version v1.8.1
curl -fsSL https://github.com/gnolang/gno/archive/refs/tags/v1.8.1.tar.gz | tar xz
cp -r realmrank gno-1.8.1/examples/gno.land/r/dev/realmrank
cp -r realmrankreader gno-1.8.1/examples/gno.land/r/dev/realmrankreader
cd gno-1.8.1/examples/gno.land/r/dev/realmrank
GNOROOT=$PWD/../../.. ~/.gno/bin/gno test -v .
cd ../realmrankreader
GNOROOT=$PWD/../../.. ~/.gno/bin/gno test -v .
```

## What / Why / Who / How (3W1H)

- **What**: an on-chain registry + ranking of gno.land realms.
  `Register` a realm, `Endorse` it with a refundable deposit,
  `Withdraw` to take the deposit back; rankings decay over time.
- **Why**: gno.land has no discovery layer. Builders choosing a realm to
  reuse have only GitHub stars and word of mouth — neither readable
  on-chain, neither costly to fake. A stake-weighted, decaying,
  cross-realm-readable ranking is the missing primitive.
- **Who**: every gno.land builder (choosing what to reuse), every realm
  author (wanting to be found), and every realm that wants to consume
  rankings in its own logic.
- **How**: one realm, `realmrank`, holding the registry and the
  endorsement ledger; scores computed on read from stored endorsements
  (amount + height), so the ranking is always current and any caller —
  human via Render, realm via import — sees the same numbers.

## How Gno is used

- **Realm**: `gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank`
  (package `realmrank`, this repo's `realmrank/` directory; developed
  under the dev path `gno.land/r/dev/realmrank`, deployed under the
  deployer-address namespace).
- **Crossing functions** (interrealm v2, `cur realm`):
  `Register(cur, path, name, purpose)`,
  `Endorse(cur, path)` — payable, reads the origin-send envelope,
  `Withdraw(cur, path)` — returns the deposit via a realm banker.
- **Caller identity** comes from `cur.Previous()`; payment functions
  additionally require `cur.Previous().IsUserCall()` so an ephemeral
  `maketx run` realm cannot consume someone else's send envelope
  (the pattern the official `disperse` example guards against).
- **Decay** uses `chain/runtime.ChainHeight()`; scores are computed at
  read time from stored (amount, height) pairs — no cron, no keeper.
- **Cross-realm readability**: `TopPaths(n)`, `GetScore(path)`,
  `GetRawStake(path)`, `GetEndorserCount(path)`, `Count()` are plain
  exported functions; importing realms get the ranking with the
  declaring-realm borrow, no cross call needed. This is demonstrated,
  not just documented: **`realmrankreader`** (this repo's
  `realmrankreader/`, deployed at
  `gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrankreader`)
  imports RealmRank and renders the live top-5 from cross-realm calls
  alone — open its gnoweb page and every number on it was produced by
  one realm reading another. Judges can also probe the API live, e.g.:
  `gnokey query vm/qeval -remote https://rpc.onyx.testnets.gno.land:443 -data 'gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank.TopPaths(5)'`
  or through the reader:
  `… -data 'gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrankreader.Featured()'`
- **Render()** draws the ranked board as markdown for gnoweb — the
  whole registry is judge-readable in a browser with no wallet.
  Registration rejects markdown-breaking characters in names at write
  time, so the board cannot be vandalized through a crafted name.

## Security notes (honest limits)

- Endorsements are **not** a measure of code safety — they measure
  stake-weighted community conviction, and the README/demo say so.
- Deposits are held by the realm's own address and returned 1:1 on
  withdraw; state is updated before coins move.
- One address can endorse with arbitrary weight by staking more; the
  decay + endorser-count display make whale dominance visible rather
  than hidden. Sybil resistance beyond stake cost is out of scope for
  this version and stated as such.

## Path to mainnet & the retention milestones

A registry accrues unique addresses by design — every registration and
endorsement is a new address interacting on-chain — which maps directly
onto the Gnome Tavern retention checks (mainnet-live, monthly releases,
50 unique addresses by month 3 / 100 by month 6). Plan: keep the Onyx
realm seeded with each new notable realm weekly, and ship the mainnet
deployment after the hackathon. The first consumer already exists: the
RealmRank Reader realm is deployed alongside the registry (above), so
the month-3 release work is about growing real consumers and
registrations, not about proving the consumption pattern — that part
is done and live.

## Layout

- `realmrank/` — the realm package (`realmrank.gno`, unit tests,
  `filetests/loop_filetest.gno`, `gnomod.toml`)
- `realmrankreader/` — the companion consumer realm
  (`realmrankreader.gno`, unit test, `filetests/reader_filetest.gno`,
  `gnomod.toml`), deployed under the same namespace
- `scripts/` — (in the project workspace) deploy + seed scripts used
  for the live Onyx deployment
- `DEMO-SCRIPT.md` — the demo video shot list, all live-testnet
- `CHECKLIST-SUBMIT.md` — submission checklist

Built for the **Gnome Tavern Hackathon** (Gno.land, on DoraHacks).
Solo builder. License: MIT.
