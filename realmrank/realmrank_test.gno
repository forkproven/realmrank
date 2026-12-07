package realmrank

import (
	"chain"
	"chain/banker"
	"testing"

	"gno.land/p/nt/uassert/v0"
)

var (
	alice = address("g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6")
	bob   = address("g1qsrqay73mx79yles5vkp54hum0uh9u442tv8d8")
	carol = address("g1tpx56y6u5rxgxg9nf076gdsqf00hfqmhg9z0sz")
)

const widgets = "gno.land/r/demo/widgets"

func pkgAddr() address {
	return chain.PackageAddress("gno.land/r/dev/realmrank")
}

func reset() {
	realms = nil
	realmIndex = map[string]int{}
	endorsements = nil
	endorsementK = map[string]*Endorsement{}
	testing.SetHeight(0)
}

// expectAbort asserts that f aborts the (simulated) transaction with
// exactly the realm's panic message. Crossing-call panics cannot be
// caught with recover — they abort at the realm boundary — so this
// uses uassert's sub-machine dispatch, the pattern used by the
// official gno.land example realms' tests.
func expectAbort(cur realm, t *testing.T, msg string, f func()) {
	t.Helper()
	uassert.AbortsWithMessage(t, cur, msg, f)
}

func registerAs(cur realm, who address, path, name, purpose string) {
	testing.SetRealm(testing.NewUserRealm(who))
	Register(cross(cur), path, name, purpose)
}

func endorseAs(cur realm, who address, path string, amount int64) {
	// Back the origin-send envelope with real realm balance, the way a
	// delivered MsgCall would.
	testing.IssueCoins(pkgAddr(), chain.NewCoins(chain.NewCoin("ugnot", amount)))
	testing.SetRealm(testing.NewUserRealm(who))
	testing.SetOriginSend(chain.NewCoins(chain.NewCoin("ugnot", amount)))
	Endorse(cross(cur), path)
	testing.SetOriginSend(chain.Coins{})
}

func TestRegisterAndCount(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	registerAs(cur, alice, "gno.land/r/demo/boards", "Boards", "Message boards")
	if Count() != 2 {
		t.Fatalf("Count = %d, want 2", Count())
	}
	if realms[0].Registrant != alice {
		t.Fatalf("registrant not recorded")
	}
}

func TestRegisterValidation(cur realm, t *testing.T) {
	reset()
	// NOTE: caller context must be set OUTSIDE uassert callbacks —
	// the sub-machine snapshots the realm context at dispatch.
	testing.SetRealm(testing.NewUserRealm(alice))
	expectAbort(cur, t, "realmrank: path must start with gno.land/r/",
		func() { Register(cross(cur), "example.com/x", "X", "nope") })
	expectAbort(cur, t, "realmrank: bad name/purpose length",
		func() { Register(cross(cur), "gno.land/r/demo/x", "", "nope") })
	expectAbort(cur, t, "realmrank: name/purpose contain markdown-breaking characters",
		func() { Register(cross(cur), "gno.land/r/demo/x", "Bad|Name", "nope") })
	Register(cross(cur), "gno.land/r/demo/dup", "Dup", "first")
	expectAbort(cur, t, "realmrank: realm already registered",
		func() { Register(cross(cur), "gno.land/r/demo/dup", "Dup2", "second") })
}

func TestEndorseStakeAndScore(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	endorseAs(cur, bob, widgets, 1_000_000)
	endorseAs(cur, carol, widgets, 500_000)
	if got := GetRawStake(widgets); got != 1_500_000 {
		t.Fatalf("raw stake = %d, want 1500000", got)
	}
	// all endorsements are fresh (age 0) so decayed score == raw stake
	if got := GetScore(widgets); got != 1_500_000 {
		t.Fatalf("score = %d, want 1500000", got)
	}
	if got := GetEndorserCount(widgets); got != 2 {
		t.Fatalf("endorsers = %d, want 2", got)
	}
}

func TestEndorseTopUp(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	endorseAs(cur, bob, widgets, 300_000)
	endorseAs(cur, bob, widgets, 200_000)
	if got := GetRawStake(widgets); got != 500_000 {
		t.Fatalf("raw stake after top-up = %d, want 500000", got)
	}
	if got := GetEndorserCount(widgets); got != 1 {
		t.Fatalf("endorsers after top-up = %d, want 1", got)
	}
}

func TestEndorseGuards(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	testing.SetRealm(testing.NewUserRealm(bob))
	testing.SetOriginSend(chain.NewCoins(chain.NewCoin("ugnot", MinEndorsement-1)))
	expectAbort(cur, t, "realmrank: endorsement below minimum (100000ugnot)",
		func() { Endorse(cross(cur), widgets) })
	testing.SetOriginSend(chain.NewCoins(chain.NewCoin("ugnot", 1_000_000)))
	expectAbort(cur, t, "realmrank: realm not registered",
		func() { Endorse(cross(cur), "gno.land/r/demo/unregistered") })
	testing.SetOriginSend(chain.Coins{})
}

func TestDecayedWeight(t *testing.T) {
	cases := []struct {
		amount, age, want int64
	}{
		{1_000_000, 0, 1_000_000},
		{1_000_000, HalfLifeBlocks - 1, 1_000_000},
		{1_000_000, HalfLifeBlocks, 500_000},
		{1_000_000, 2 * HalfLifeBlocks, 250_000},
		{1_000_000, 3 * HalfLifeBlocks, 125_000},
		{1_000_000, -5, 1_000_000},
		{7, 10 * HalfLifeBlocks, 0},
	}
	for i, c := range cases {
		if got := decayedWeight(c.amount, c.age); got != c.want {
			t.Fatalf("case %d: decayedWeight(%d, %d) = %d, want %d",
				i, c.amount, c.age, got, c.want)
		}
	}
}

func TestScoreDecaysWithHeight(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	testing.SetHeight(1_000)
	endorseAs(cur, bob, widgets, 1_000_000)
	if got := GetScore(widgets); got != 1_000_000 {
		t.Fatalf("fresh score = %d, want 1000000", got)
	}
	testing.SetHeight(1_000 + HalfLifeBlocks)
	if got := GetScore(widgets); got != 500_000 {
		t.Fatalf("score after one half-life = %d, want 500000", got)
	}
	// raw stake never decays — only the ranking weight does
	if got := GetRawStake(widgets); got != 1_000_000 {
		t.Fatalf("raw stake after half-life = %d, want 1000000", got)
	}
	testing.SetHeight(0)
}

func TestTopPathsOrdering(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, "gno.land/r/demo/small", "Small", "small stake")
	registerAs(cur, alice, "gno.land/r/demo/big", "Big", "big stake")
	registerAs(cur, alice, "gno.land/r/demo/mid", "Mid", "mid stake")
	endorseAs(cur, bob, "gno.land/r/demo/small", 200_000)
	endorseAs(cur, bob, "gno.land/r/demo/big", 2_000_000)
	endorseAs(cur, carol, "gno.land/r/demo/mid", 1_000_000)
	tops := TopPaths(3)
	want := []string{
		"gno.land/r/demo/big",
		"gno.land/r/demo/mid",
		"gno.land/r/demo/small",
	}
	if len(tops) != 3 {
		t.Fatalf("TopPaths len = %d, want 3", len(tops))
	}
	for i := range want {
		if tops[i] != want[i] {
			t.Fatalf("TopPaths[%d] = %s, want %s", i, tops[i], want[i])
		}
	}
	if got := TopPaths(2); len(got) != 2 || got[0] != want[0] {
		t.Fatalf("TopPaths(2) = %v", got)
	}
}

func TestWithdrawReturnsDeposit(cur realm, t *testing.T) {
	reset()
	registerAs(cur, alice, widgets, "Widgets", "Reusable UI widgets")
	endorseAs(cur, bob, widgets, 1_000_000)

	// a stranger cannot withdraw bob's endorsement
	testing.SetRealm(testing.NewUserRealm(carol))
	expectAbort(cur, t, "realmrank: no endorsement to withdraw",
		func() { Withdraw(cross(cur), widgets) })
	if got := GetRawStake(widgets); got != 1_000_000 {
		t.Fatalf("stake changed by stranger withdraw attempt: %d", got)
	}

	before := banker.NewReadonlyBanker().GetCoin(bob, "ugnot")
	testing.SetRealm(testing.NewUserRealm(bob))
	Withdraw(cross(cur), widgets)
	if got := GetRawStake(widgets); got != 0 {
		t.Fatalf("stake after withdraw = %d, want 0", got)
	}
	if got := GetEndorserCount(widgets); got != 0 {
		t.Fatalf("endorsers after withdraw = %d, want 0", got)
	}
	after := banker.NewReadonlyBanker().GetCoin(bob, "ugnot")
	if after-before != 1_000_000 {
		t.Fatalf("bob balance delta = %d, want 1000000 (full deposit back)",
			after-before)
	}
}
