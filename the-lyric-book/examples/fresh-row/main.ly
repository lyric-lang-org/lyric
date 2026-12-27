var rows: [[i32]]

func append() { rows.push([8]) }

func main() {
    rows.push([7])
    let before = rows[0][0]
    spawn append()
    cooperate()
    // Borrow after append has had a chance to move the rows.
    let row = rows[0]
    println((before, row[0], len(rows)))
}
