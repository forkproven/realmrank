// PKGPATH: gno.land/r/dev/realmrankreader/main
package main

import (
	"chain"
	"fmt"
	"testing"

	rr "gno.land/r/dev/realmrank"
	reader "gno.land/r/dev/realmrankreader"
)

var (
	deployer = address("g1dmmk0252asyuzhzwyse6yw7zt5m5p7uzejy5t6")
	endorser = address("g1qsrqay73mx79yles5vkp54hum0uh9u442tv8d8")
)

func main(cur realm) {
	pkgAddr := chain.PackageAddress("gno.land/r/dev/realmrank")

	// 1. Populate RealmRank: two realms, one endorsed with 1 GNOT.
	testing.SetRealm(testing.NewUserRealm(deployer))
	rr.Register(cross(cur), "gno.land/r/demo/widgets", "Widgets", "Reusable UI widgets")
	rr.Register(cross(cur), "gno.land/r/demo/boards", "Boards", "Message boards")

	testing.IssueCoins(pkgAddr, chain.NewCoins(chain.NewCoin("ugnot", 1000000)))
	testing.SetRealm(testing.NewUserRealm(endorser))
	testing.SetOriginSend(chain.NewCoins(chain.NewCoin("ugnot", 1000000)))
	rr.Endorse(cross(cur), "gno.land/r/demo/widgets")
	testing.SetOriginSend(chain.Coins{})

	// 2. Read the ranking back THROUGH the reader realm — a second
	// realm consuming RealmRank's state by cross-realm call.
	fmt.Println("registry size via reader:", reader.RegistrySize())
	fmt.Println("featured:", reader.Featured())
	fmt.Println("featured score:", reader.FeaturedScore())
	tops := reader.TopRealms(2)
	fmt.Println("top1:", tops[0])
	fmt.Println("top2:", tops[1])
}

// Output:
// registry size via reader: 2
// featured: gno.land/r/demo/widgets
// featured score: 1000000
// top1: gno.land/r/demo/widgets
// top2: gno.land/r/demo/boards
