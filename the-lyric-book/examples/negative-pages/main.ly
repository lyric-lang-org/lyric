package pages

func main() {
    let offset = -7
    // Division rounds toward zero; the shift rounds down.
    println((offset / 4, offset % 4))
    println((offset >> 2, offset & 3))
}
