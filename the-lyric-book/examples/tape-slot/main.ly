package tape

func issue(card: [u8]) {
    card = "next"
    println(card)
}

func reset(var line: [u8]) { line = [] }

func main() {
    var current = "old"
    issue(copy current)
    println(current)
    // Unlike the copy, slot names the original array.
    var slot = current
    issue(slot)
    println(current)
    reset(slot)
    println(len(current))
}
