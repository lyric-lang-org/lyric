package clockwork
// The addition overflows before the result can widen.
func main() {
    let total: u16 = 255u8 + 1
    println(total)
}
