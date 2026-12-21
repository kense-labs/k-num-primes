namespace num_primes_core;
import std;

inline fn _k_idx(i: i64, n: i64) -> i64 {
    return if i < 0 { 0 } else if i >= n { n - 1 } else { i };
}
inline fn trial_is_prime(n: i64) -> bool {
    if n < 2 { return false; }
    if n <= 3 { return true; }
    if (n & 1) == 0 || n % 3 == 0 { return false; }
    var d: i64 = 5;
    while d * d <= n {
        if n % d == 0 || n % (d + 2) == 0 { return false; }
        d += 6;
    }
    return true;
}

inline fn mark_composites(comp: bool[513]&, limit: i64) {
    var m: i64 = 4;
    while m <= limit {
        comp[m] = true;
        m += 2;
    }
    var p: i64 = 3;
    while p * p <= limit {
        if !comp[p] {
            var k = p * p;
            let step = p << 1;
            while k <= limit {
                comp[k] = true;
                k += step;
            }
        }
        p += 2;
    }
}
