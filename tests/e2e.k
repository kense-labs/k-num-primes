import std;
import num_primes from "..";

fn main() {
    var ps:  i64[>..] = [];
    var cnt: i64      = 0;
    // 01: primes <= 30 (10 primes) and primes <= 1 (0 primes)
    assert(num_primes::sieve(30, ps, cnt) == 0 && cnt == 10 && ps[0] == 2 && ps[9] == 29);
    var p1: i64[>..] = [];
    assert(num_primes::sieve(1, p1, cnt) == 0 && cnt == 0 && p1.len == 0);

    // 02: out of range diagnostic
    var bad: i64[>..] = [];
    let rc_neg = num_primes::sieve(-1, bad, cnt);
    assert(rc_neg == 1 && num_primes::primes_diagnostic(rc_neg) == "sieve limit out of range 0..512");
    assert(num_primes::sieve(513, bad, cnt) == 1);

    // 03: primes <= 100 has exact count 25
    var p100: i64[>..] = [];
    assert(num_primes::sieve(100, p100, cnt) == 0 && cnt == 25 && p100[24] == 97);
    print("E2E OK");
}
