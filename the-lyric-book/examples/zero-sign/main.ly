package meter

func main() {
    let cold = -0.0f32
    // Equality hides the sign that the bit pattern preserves.
    println((cold == 0.0f32, cold as i32))
    println(f"{cold:.2f} {f32_bits(cold):08x} {f64_bits(cold):016x}")
}
