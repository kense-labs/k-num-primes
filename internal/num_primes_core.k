namespace num_primes_core;
import std;

inline fn _k_idx(i: i64, n: i64) -> i64 {
    return if i < 0 { 0 } else if i >= n { n - 1 } else { i };
}
inline fn trial_is_prime(n: i64) -> bool {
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

inline fn mark_composites(comp: bool[513]&, limit: i64) {
    var p: i64 = 2;
    while p * p <= limit {
        if !comp[_k_idx(p, 513)] {
            var m = p * p;
            while m <= limit {
                comp[_k_idx(m, 513)] = true;
                m += p;
            }
        }
        p += 1;
    }
}
