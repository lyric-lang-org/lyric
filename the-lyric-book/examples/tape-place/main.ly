package tape

func reset(var line: [u8]) { line = [] }
// A literal has no caller slot to reset.
func main() {
    reset("12")
}
