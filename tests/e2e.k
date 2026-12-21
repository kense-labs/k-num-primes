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

    // 04: next_prime, prev_prime, nth_prime, prime_count
    assert(num_primes::next_prime(1) == 2 && num_primes::next_prime(14) == 17 && num_primes::next_prime(17) == 17);
    assert(num_primes::prev_prime(1) == 0 && num_primes::prev_prime(2) == 2 && num_primes::prev_prime(16) == 13);
    assert(num_primes::nth_prime(0) == 0 && num_primes::nth_prime(1) == 2 && num_primes::nth_prime(10) == 29);
    assert(num_primes::prime_count(1) == 0 && num_primes::prime_count(100) == 25);

    // 05: prime_factors
    var fs: i64[>..] = [];
    assert(num_primes::prime_factors(1, fs, cnt) == 1 && cnt == 0);
    assert(num_primes::prime_factors(84, fs, cnt) == 0 && cnt == 4 && fs[0] == 2 && fs[1] == 2 && fs[2] == 3 && fs[3] == 7);
    print("E2E OK");
}
