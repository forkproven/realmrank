# RealmRank — Demo Video Script (target ≤ 3 minutes)

Rule for every shot: **live Onyx testnet only** — gnoweb pages and real
`gnokey` transactions against
`gno.land/r/g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6/realmrank`.
No localhost, no mocked terminal output. Tx hashes from `seed-log.txt`
stay on screen long enough to be typed into an explorer.

## Shot list

1. **The problem (0:00–0:25)** — Screen: gnoweb realm index / a pile of
   realm paths. Voiceover: "gno.land is filling up with realms, and
   there is no front page. If you want to reuse a realm today, you
   guess." Cut to the RealmRank board, already seeded: 8 real realms,
   ranked.
2. **The board (0:25–0:50)** — Pan the Render() table: rank, name,
   decayed score, staked ugnot, endorser count. "Every row is a real
   realm. Every number is computed on-chain from deposits — not from a
   database I control."
3. **Register (0:50–1:20)** — Terminal: `gnokey maketx call … Register`
   for one new realm (use a fresh demo realm path). Refresh the board:
   it appears at the bottom with score 0. "Anyone can list a realm.
   Listing is free — ranking is not."
4. **Endorse, ranking moves (1:20–1:55)** — From a second key,
   `Endorse` with `-send 500000ugnot`. Refresh: the realm climbs.
   "Endorsing costs a deposit. It is not a payment — watch it come
   back." Point at the score column vs the staked column: "Score is
   stake after decay. This endorsement's weight halves every 50,000
   blocks, so today's conviction outranks last month's."
5. **Withdraw (1:55–2:20)** — `Withdraw` from the same key; show the
   balance query before/after (deposit returned in full) and the board
   dropping the endorsement. "Full refund, on-chain, no admin key."
6. **Cross-realm read (2:20–2:45)** — Terminal: `gnokey query vm/qeval`
   calling `realmrank.TopPaths(5)` against the Onyx RPC. "This is why
   it has to be on-chain: any other realm can read this ranking inside
   its own logic. A website can't do that."
7. **Close (2:45–3:00)** — Board full-screen. "RealmRank: every realm
   on gno.land, ranked by the builders who stake on them. Code, tests
   and this board are public — link below."

## Recording notes

- Record after `scripts/deploy.sh` + `scripts/seed.sh` have run; keep
  `seed-log.txt` open in a second window for the tx hashes.
- The Register/Endorse/Withdraw shots use the endorser keys, never the
  deployer, so the endorser count visibly changes.
- If Onyx is slow, cut on the broadcast hash, not on confirmation —
  but show the refreshed board state in the next shot as proof it
  landed.
