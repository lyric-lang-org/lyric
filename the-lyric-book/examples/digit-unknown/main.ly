package digits
// The default supplies a value, not a type for T.
func pick<T>(digit: T = 0) -> T { return digit }
func main() { println(pick()) }
