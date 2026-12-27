package desk
// An error must carry a failing status.
func main() { println(Result<i32>.Err(Status.ok())) }
