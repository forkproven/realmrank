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
cost the endorsers something real. That is what this realm does.

## Live on Onyx testnet

- Realm: `gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank`
- Board (no wallet needed):
  https://onyx.testnets.gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank
- Deploy tx: `tC2FqDGPQlCnufpcU1E6WVMURoFtutc7gGVlrz43apM=` (Onyx
  height 1685625, 7 Dec 2026) — Render verified live on-chain.
- Seed txs (register/endorse loop executed live): **done 7 Dec 2026 —
  8 registrations + 7 endorsements, 15/15 confirmed on-chain.** The
  board now reads: #1 TavernTab 800000 (2 endorsers), #2 YuleCircle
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

> Status (7 Dec 2026): **DEPLOYED, LIVE AND SEEDED on Onyx.** The
> realm answers Render queries on-chain at the address above; the
> board shows 8 registered realms with a live, stake-ordered ranking
> (verified via `vm/qrender` after the seed). Code and tests complete
> (below); deploy executed via `scripts/deploy.sh` after the faucet
> claim landed (deployer funded 100 GNOT, confirmed on-chain); seed
> executed from the three project keys (endorser-b topped up by an
> internal transfer from the deployer after the faucet's per-IP claim
> limit refused its second claim).

## Tests

```
$ gno test -v .
=== RUN   TestRegisterAndCount
--- PASS: TestRegisterAndCount (0.01s)
=== RUN   TestRegisterValidation
--- PASS: TestRegisterValidation (0.00s)
=== RUN   TestEndorseStakeAndScore
--- PASS: TestEndorseStakeAndScore (0.05s)
=== RUN   TestEndorseTopUp
--- PASS: TestEndorseTopUp (0.00s)
=== RUN   TestEndorseGuards
--- PASS: TestEndorseGuards (0.00s)
=== RUN   TestDecayedWeight
--- PASS: TestDecayedWeight (0.00s)
=== RUN   TestScoreDecaysWithHeight
--- PASS: TestScoreDecaysWithHeight (0.00s)
=== RUN   TestTopPathsOrdering
--- PASS: TestTopPathsOrdering (0.00s)
=== RUN   TestWithdrawReturnsDeposit
--- PASS: TestWithdrawReturnsDeposit (0.00s)
=== RUN   ./loop_filetest.gno
--- PASS: ./loop_filetest.gno (gas: 3144914)
ok      . 	2.64s
```

**10/10 green**: 9 unit tests (validation, stake accounting, top-up,
guards, decay math, decay-over-height, ranking order, full withdraw
returning the deposit to the exact ugnot) + 1 filetest running the
complete register → endorse → withdraw loop in a fresh VM.

Run them yourself (toolchain v1.8.1): the prebuilt `gno` binary
resolves stdlib sources from a matching source checkout, and filetests
resolve the realm import inside the examples workspace — the same quirk
other Onyx realms document. Verified procedure:

```bash
curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh -s -- --version v1.8.1
curl -fsSL https://github.com/gnolang/gno/archive/refs/tags/v1.8.1.tar.gz | tar xz
cp -r realmrank gno-1.8.1/examples/gno.land/r/dev/realmrank
cd gno-1.8.1/examples/gno.land/r/dev/realmrank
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
  declaring-realm borrow, no cross call needed. Judges can also probe
  them live, e.g.:
  `gnokey query vm/qeval -remote https://rpc.onyx.testnets.gno.land:443 -data 'gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank.TopPaths(5)'`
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
realm seeded with each new notable realm weekly, ship the mainnet
deployment after the hackathon, and add a small reader package
(`gno.land/p/.../rankread`) so other realms can consume rankings
without importing the full registry.

## Layout

- `realmrank/` — the realm package (`realmrank.gno`, unit tests,
  `filetests/loop_filetest.gno`, `gnomod.toml`)
- `scripts/` — (in the project workspace) deploy + seed scripts used
  for the live Onyx deployment
- `DEMO-SCRIPT.md` — the demo video shot list, all live-testnet
- `CHECKLIST-SUBMIT.md` — submission checklist

Built for the **Gnome Tavern Hackathon** (Gno.land, on DoraHacks).
Solo builder. License: MIT.
