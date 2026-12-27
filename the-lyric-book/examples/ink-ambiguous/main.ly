package ink

enum Kind { Name(slot: u8); Mark(ch: u8) }

func show(k: Kind) { println(k) }
// Either variant could hold that byte.
func main() { show(0u8) }
