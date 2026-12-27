var rows: [[i32]]
// The queued append can invalidate row at cooperate().
func append() { rows.push([8]) }

func main() {
    rows.push([7])
    let row = rows[0]
    spawn append()
    cooperate()
    println(row[0])
}
