extern "C" func major_version(v: u32) -> u32

ffi func main() {
    // Pack version 3.7 with the minor number in the low byte.
    println(major_version(3u32 * 256u32 + 7u32))
}
