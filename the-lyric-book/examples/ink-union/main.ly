package ink

func display(item: i64 | bool) {
    let line = match item {
        n: i64 => { f"integer {n}" }
        b: bool => { f"answer {b}" }
    }
    println(line)
}

func main() {
    // Zero and false select different arms.
    display(0i64)
    display(false)
}
