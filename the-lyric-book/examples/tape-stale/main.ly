package tape
// Reserving space does not extend a borrow.
func main() {
    var rows = ["12"]
    rows.reserve(8)
    let first = rows[0]
    rows.push("3")
    println(first)
}
