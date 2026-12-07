package realmrankreader

import (
	"strings"
	"testing"
)

// The reader holds no state of its own, so against a fresh VM (empty
// RealmRank registry) every read must degrade gracefully. The
// populated cross-realm flow is covered by the filetest.
func TestReaderEmptyRegistry(t *testing.T) {
	if got := RegistrySize(); got != 0 {
		t.Fatalf("RegistrySize = %d, want 0", got)
	}
	if got := Featured(); got != "" {
		t.Fatalf("Featured = %q, want empty", got)
	}
	if got := FeaturedScore(); got != 0 {
		t.Fatalf("FeaturedScore = %d, want 0", got)
	}
	if got := TopRealms(5); len(got) != 0 {
		t.Fatalf("TopRealms len = %d, want 0", len(got))
	}
	page := Render("")
	if !strings.Contains(page, "no registered realms") {
		t.Fatalf("empty Render should say so, got:\n%s", page)
	}
	if !strings.Contains(page, "cross-realm") {
		t.Fatalf("Render should state the cross-realm read, got:\n%s", page)
	}
}
