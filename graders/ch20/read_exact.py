"""Retained: exercise File.read_exact through the real adapter with short reads."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile

from write_all import LAYOUTS

CLIENT = '''
func run() -> Status {
    let file = std.io.open_file("input")?
    var empty: [u8] = []
    let zero = file.read_exact(empty)
    println(zero.received)
    println(zero.status.code())
    var data = "....."
    let progress = file.read_exact(data)
    println(progress.received)
    println(progress.status.code())
    println(data)
    var next = "?"
    let count = file.read(next)?
    println(count)
    println(next)
    file.close()?
    let closed = file.read_exact(empty)
    println(closed.received)
    println(closed.status.code())
    return Status.ok()
}
func main() {
    let result = run()
    if !result.is_ok() { println(result.code()) }
}
'''

# Only bound the OS read. The candidate still chooses both pointer and size.
BOUNDARY = '''
#include <unistd.h>
#include <stdlib.h>
#include <errno.h>
static ssize_t bounded_read(int fd, void *dest, size_t size) {
    static unsigned calls;
    calls++;
    if (calls == 2 && getenv("TEST_WOULD_BLOCK")) {
        errno = EAGAIN;
        return -1;
    }
    return read(fd, dest, size > 2 ? 2 : size);
}
#define read bounded_read
'''


def check(candidate, compiler):
    adapter = candidate / 'stdlib/native/files.c'
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        source = root / 'client.ly'
        source.write_text(CLIENT)
        (root / 'bounded.c').write_text(BOUNDARY + '#include ' + json.dumps(str(adapter)) + '\n')
        for flags in LAYOUTS:
            for option, name in [('--emit-c', 'program.c'), ('--emit-c-header', 'lyric_native.h')]:
                options = flags if option == '--emit-c' else ()
                proc = subprocess.run([*compiler, option, *options, str(source)], cwd=root,
                                      capture_output=True, timeout=60)
                if proc.returncode or proc.stderr or not proc.stdout:
                    raise AssertionError((flags, option, proc.returncode, proc.stderr))
                (root / name).write_bytes(proc.stdout)
            subprocess.run(['cc', '-std=c11', '-O0', '-I', '.', 'program.c', 'bounded.c',
                            '-lm', '-o', 'client'], cwd=root, check=True, timeout=60)
            for data, block, expected in [
                (b'abcdef', False, b'5\nStatusCode.Ok\nabcde\n1\nf\n'),
                (b'ab', False, b'2\nStatusCode.DataLoss\nab...\n0\n?\n'),
                (b'abcdef', True, b'2\nStatusCode.Unavailable\nab...\n1\nc\n'),
                (b'', False, b'0\nStatusCode.DataLoss\n.....\n0\n?\n'),
            ]:
                (root / 'input').write_bytes(data)
                env = {'TEST_WOULD_BLOCK': '1'} if block else {}
                result = subprocess.run(['./client'], cwd=root, env=env,
                                        capture_output=True, timeout=10)
                output = b'0\nStatusCode.Ok\n' + expected + b'0\nStatusCode.FailedPrecondition\n'
                if (result.returncode, result.stdout, result.stderr) != (0, output, b''):
                    raise AssertionError((flags, data, block, output, result))
    print('File.read_exact passed:', len(LAYOUTS), 'layouts')


if __name__ == '__main__':
    if len(sys.argv) < 3:
        raise SystemExit('usage: read_exact.py CANDIDATE_ROOT COMPILER [ARG ...]')
    check(Path(sys.argv[1]).resolve(), sys.argv[2:])
