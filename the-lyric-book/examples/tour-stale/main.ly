package game

func main() {
    var games = [[-1, 1, 1]]
    let row = games[0]
    games.push([1, -1])  // May move the borrowed row.
    println(row)
}
