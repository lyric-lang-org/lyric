package clockwork

func main() {
    let error = -7
    // Division rounds toward zero; a signed shift rounds down.
    println(error / 2)
    println(error % 2)
    println(error >> 1)
    println(129u8 << 1)
}
