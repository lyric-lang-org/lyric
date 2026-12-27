package digits

func pick<T>(digit: T = 0) -> T { return digit }

func main() {
    println(pick(7u8))
    // No argument supplies a type this time.
    println(pick<u64>())
}
