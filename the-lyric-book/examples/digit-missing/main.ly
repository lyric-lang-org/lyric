package digits
// A zero input skips the only assignment to last.
func main() {
    var last: i32
    var n = 0
    while n > 0 {
        last = n % 10
        n /= 10
    }
    println(last)
}
