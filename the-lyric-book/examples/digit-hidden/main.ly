package digits
// Even an unused default must be a constant here.
func next() -> i32 { return 7 }
func emit(digit: i32 = next()) { println(digit) }
func main() { emit(2) }
