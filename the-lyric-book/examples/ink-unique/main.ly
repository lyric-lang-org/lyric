package ink

enum Kind { Name(slot: u8); Mark(ch: u32) }

func show(k: Kind) { println(k) }

// Only Name takes a byte without conversion.
func main() { show(0u8) }
