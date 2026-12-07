# RealmRank — Submission Checklist (Gnome Tavern, DoraHacks)

**Submission slot: 17 Dec 2026, 19:34 WIB** (hard close: 18 Dec 2026
08:00 WIB / 01:00 UTC). Judging 18–21 Dec · winners 21 Dec ·
**KYC deadline 22 Dec** · prizes paid 23–24 Dec in GNOT.

## Done (7 Dec 2026)
- [x] Registered solo on DoraHacks (5 Dec 2026).
- [x] Winner study + concept sharpening (`WINNER-STUDY.md`).
- [x] Realm implemented: Register / Endorse / Withdraw + decay +
  cross-realm-readable ranking + Render board.
- [x] `gno test`: 9 unit tests + full-loop filetest, 10/10 PASS
  (output in README + `test-output.txt`).
- [x] Project wallet created (deployer + 2 endorsers, keys chmod 600).
- [x] RPC path from this VM proven (gnokey → local shim → Onyx RPC,
  live query answered).
- [x] Deploy + seed scripts written and reviewed (`scripts/`).
- [x] Public repo created by coordinator:
  https://github.com/forkproven/realmrank (contents pushed by
  coordinator from this package).

## Blocked — needs one browser session
- [ ] **Faucet claim.** The Onyx drip endpoint
  (`faucet.onyx.testnets.gno.land`, JSON-RPC `drip`) now answers
  `invalid captcha request`: claims require an hCaptcha token from
  https://faucet.gno.land (select Onyx). Claim for all three:
  deployer `g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6`,
  endorser-a `g1qsrqay73mx79yles5vkp54hum0uh9u442tv8d8`,
  endorser-b `g1tpx56y6u5rxgxg9nf076gdsqf00hfqmhg9z0sz`.
  (Fallback: ask in #gnome-tavern-hackathon on the Gno Discord.)
- [ ] Verify balances on-chain (`gnokey query bank/balances/...` via
  the shim) — deployer should hold enough for addpkg + gas
  (deploy script prints all three balances and this is the go/no-go).

## After the claim lands (same day, ~30 min)
- [ ] `scripts/deploy.sh` → addpkg lands; record the deploy tx hash.
- [ ] `scripts/seed.sh` → 8 registrations + 7 endorsements live;
  `seed-log.txt` holds every tx hash.
- [ ] Open the board on gnoweb; screenshot the ranked table.
- [ ] Update README: fill deploy tx + seed tx hashes; remove the
  "pending" status note.
- [ ] Record the demo video per `DEMO-SCRIPT.md` (live txs only);
  upload (YouTube unlisted is fine) and put the link in README + BUIDL.

## Submit (17 Dec 19:34 WIB)
- [ ] BUIDL page fields: name **RealmRank** (no "Gno" prefix ✓),
  tagline, description from README (3W1H + "How Gno is used" with the
  exact realm path), live deployment link (gnoweb board), public repo
  link https://github.com/forkproven/realmrank, demo video link.
- [ ] Final re-read of the BUIDL page against the hard requirements:
  live testnet deployment link ✓ public repo ✓ README ✓ demo video ✓.
- [ ] Submit. Screenshot the confirmation.
- [ ] STOP conditions: any pay/card field on the submit path → do not
  proceed, escalate to Muhammad.

## After submit
- [ ] 21 Dec: check winners announcement.
- [ ] If placed: **KYC before 22 Dec** (Muhammad's own step — flag it
  to him the moment results land; prizes are paid 23–24 Dec in GNOT).
