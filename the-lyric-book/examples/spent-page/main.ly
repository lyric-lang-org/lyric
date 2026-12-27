package proof

var saved: [i32]
func main() {
    var page = [4]
    saved = page  // The move leaves page unreadable.
    println(page)
}
