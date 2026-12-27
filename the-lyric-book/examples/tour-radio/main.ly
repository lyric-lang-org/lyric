package radio

func announce(lead: i32) {
    println(f"On air: {lead}")
    cooperate()
    println("Off air")
}

func main() {
    var lead = 2
    // Capture the lead now, not when the announcer runs.
    spawn announce(lead)
    lead = 1
    println(f"At the desk: {lead}")
    cooperate()
    println("Desk closed")
}
