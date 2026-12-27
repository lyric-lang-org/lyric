package league

class Team {
    code: i32
    func Team(self, code: i32) { self.code = code }
}

func fold(t: Team) { t.destroy() }
// The compiler sees that fold may destroy a Team.
func main() {
    let red = Team(1)
    let blue = Team(2)
    fold(red)
    println(blue.code)
}
