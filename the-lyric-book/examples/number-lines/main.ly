alias std.fibers as fibers

func source(blocks: fibers.Channel<[u8]>) {
    var block = "ab\nc"
    if !blocks.send(copy block) { return }
    block[0] = 'd'
    block[1] = 'e'
    block[3] = 10u8
    if !blocks.send(replace(block, [])) { return }
    assert(len(block) == 0u64)
    blocks.send("tail")
    blocks.close()
}

func split(blocks: fibers.Channel<[u8]>, lines: fibers.Channel<[u8]>) {
    // A line can span blocks, so keep it between receives.
    var line: [u8] = []
    do {
        let more = match blocks.receive() {
            Message(block) => {
                for b in block {
                    if b == 10u8 {
                        lines.send(replace(line, []))
                    } else {
                        line.push(b)
                    }
                }
                true
            }
            Closed => { false }
        }
    } while more
    // Send a final unterminated line, but no extra empty one.
    if len(line) != 0u64 { lines.send(replace(line, [])) }
    lines.close()
}

func number(lines: fibers.Channel<[u8]>) {
    var n = 0u64
    do {
        let more = match lines.receive() {
            Message(line) => {
                n += 1u64
                println((n, line))
                true
            }
            Closed => { false }
        }
    } while more
}

func main() {
    let blocks = fibers.Channel<[u8]>(1u64)
    let lines = fibers.Channel<[u8]>()
    spawn source(blocks)
    spawn split(blocks, lines)
    number(lines)
}
