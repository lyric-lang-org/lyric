package digits

func stamp(row: [u32] = [0]) {
    row[0] = row[0] + 1
    println(row[0])
}

func main() {
    // Omit the row twice and each call gets its own counter.
    stamp()
    stamp()
    var saved = [5u32]
    stamp(saved)
    stamp(saved)
    println(saved[0])
}
