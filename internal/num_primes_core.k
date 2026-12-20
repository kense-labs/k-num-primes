namespace num_primes_core;
import std;

fn trial_is_prime(n: i64) -> bool {
    if n < 2 { return false; }
    if n == 2 { return true; }
    if (n & 1) == 0 { return false; }
    var d: i64 = 3;
    while d * d <= n {
        if n % d == 0 { return false; }
        d += 2;
    }
    return true;
}

fn mark_composites(comp: bool[513]&, limit: i64) {
    var p: i64 = 2;
    while p * p <= limit {
        if !comp[p] {
            var m = p * p;
            while m <= limit {
                comp[m] = true;
                m += p;
            }
        }
        p += 1;
    }
}
