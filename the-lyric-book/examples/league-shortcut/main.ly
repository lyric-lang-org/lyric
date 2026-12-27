package league

alias std.relations as relations

class League { func League(self) {} }
class Player { func Player(self) {} }
relation relations.DoublyLinkedList<League:players, Player:home> owns
// Clearing one end would leave east's list out of date.
func main() {
    let east = League()
    let a = Player()
    east.players.append(a)
    a.home.parent = null
    east.destroy()
}
