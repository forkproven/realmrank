// PKGPATH: gno.land/r/dev/realmrank/main
package main

import (
	"chain"
	"chain/banker"
	"fmt"
	"testing"

	rr "gno.land/r/dev/realmrank"
)

var (
	deployer = address("g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6")
	endorser = address("g1qsrqay73mx79yles5vkp54hum0uh9u442tv8d8")
)

func main(cur realm) {
	pkgAddr := chain.PackageAddress("gno.land/r/dev/realmrank")

	// 1. Register a realm (as the deployer).
	testing.SetRealm(testing.NewUserRealm(deployer))
	rr.Register(cross(cur), "gno.land/r/demo/widgets", "Widgets", "Reusable UI widgets")
	fmt.Println("count:", rr.Count())

	// 2. Endorse it with a 1 GNOT deposit sent with the call.
	testing.IssueCoins(pkgAddr, chain.NewCoins(chain.NewCoin("ugnot", 1000000)))
	testing.SetRealm(testing.NewUserRealm(endorser))
	testing.SetOriginSend(chain.NewCoins(chain.NewCoin("ugnot", 1000000)))
	rr.Endorse(cross(cur), "gno.land/r/demo/widgets")
	fmt.Println("stake:", rr.GetRawStake("gno.land/r/demo/widgets"))
	fmt.Println("score:", rr.GetScore("gno.land/r/demo/widgets"))
	fmt.Println("endorsers:", rr.GetEndorserCount("gno.land/r/demo/widgets"))
	fmt.Println("top:", rr.TopPaths(1)[0])

	// 3. Withdraw: the full deposit returns, the endorsement is gone.
	testing.SetOriginSend(chain.Coins{})
	rr.Withdraw(cross(cur), "gno.land/r/demo/widgets")
	fmt.Println("stake after withdraw:", rr.GetRawStake("gno.land/r/demo/widgets"))
	fmt.Println("endorser balance:", banker.NewReadonlyBanker().GetCoin(endorser, "ugnot"))
}

// Output:
// count: 1
// stake: 1000000
// score: 1000000
// endorsers: 1
// top: gno.land/r/demo/widgets
// stake after withdraw: 0
// endorser balance: 1000000
