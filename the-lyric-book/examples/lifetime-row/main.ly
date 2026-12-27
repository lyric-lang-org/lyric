package league

class Team {
    games: [[i32]]
    func Team(self) { self.games = [[4, 7]] }
    func play(self) { self.games.push([7, 9]) }
}
// Preserving the team doesn't pin a row in its array.
func main() {
    let blue = Team()
    preserve blue
    let row = blue.games[0]
    blue.play()
    println(row)
}
