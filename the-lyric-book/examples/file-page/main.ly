package proof

var saved: [i32]
func main() {
    var page = [4]
    page.reserve(8)
    var draft = [0]
    draft = page
    page[0] = 6
    // This is the last use of the old buffer. It can move.
    saved = page
    page = [9]
    println((draft, saved, page))
    println((capacity(draft), capacity(saved) >= 8))
}
