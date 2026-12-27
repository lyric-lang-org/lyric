func format(const text: [u8], number: i32) -> [u8] {
    println("format")
    cooperate()
    return f"{number}: {text}"
}

func print_line(text: [u8]) {
    println("printer ready")
    println(text)
}
// format can suspend the caller before the printer is queued.
nosuspend func submit(const text: [u8]) {
    spawn print_line(format(number: 7, text: text))
}

func main() {
    var line = "draft"
    submit(line)
    line[0] = 'D'
    println(line)
}
