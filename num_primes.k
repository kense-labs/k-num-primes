namespace num_primes;
import std;
import .internal.num_primes_core;

struct PrimeSummary {
    count:   i64 = 0,
    largest: i64 = 0,
}

inline fn primes_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "sieve limit out of range 0..512";
}

inline fn is_prime(n: i64) -> bool {
    return num_primes_core::trial_is_prime(n);
}

inline fn sieve(limit: i64, out_primes: i64[>..]&, count: i64&) -> i64 {
    count = 0;
    if limit < 0 || limit > 512 {
        return 1;
    }
    if limit < 2 {
        return 0;
    }
    var comp: bool[513] = [false; 513];
    num_primes_core::mark_composites(comp, limit);
    for n in 2..limit + 1 {
        if !comp[n] {
            out_primes.push(n);
            count += 1;
        }
    }
    return 0;
}

inline fn next_prime(n: i64) -> i64 {
    if n <= 2 { return 2; }
    var c = if (n & 1) == 0 { n + 1 } else { n };
    while !num_primes_core::trial_is_prime(c) {
        c += 2;
    }
    return c;
}

inline fn prev_prime(n: i64) -> i64 {
    if n < 2 { return 0; }
    if n == 2 { return 2; }
    var c = if (n & 1) == 0 { n - 1 } else { n };
    while c >= 3 {
        if num_primes_core::trial_is_prime(c) { return c; }
        c -= 2;
    }
    return 2;
}

inline fn nth_prime(n: i64) -> i64 {
    if n <= 0 { return 0; }
    if n == 1 { return 2; }
    var found: i64 = 1;
    var c: i64 = 3;
    while true {
        if num_primes_core::trial_is_prime(c) {
            found += 1;
            if found == n { return c; }
        }
        c += 2;
    }
    return 0;
}

inline fn prime_factors(n_in: i64, out_factors: i64[>..]&, count: i64&) -> i64 {
    count = 0;
    if n_in < 2 { return 1; }
    var n = n_in;
    while (n & 1) == 0 {
        out_factors.push(2);
        count += 1;
        n >>= 1;
    }
    var d: i64 = 3;
    while d * d <= n {
        while n % d == 0 {
            out_factors.push(d);
            count += 1;
            n /= d;
        }
        d += 2;
    }
    if n > 1 {
        out_factors.push(n);
        count += 1;
    }
    return 0;
}

inline fn prime_count(limit: i64) -> i64 {
    if limit < 2 { return 0; }
    if limit <= 512 {
        var comp: bool[513] = [false; 513];
        num_primes_core::mark_composites(comp, limit);
        var c: i64 = 1;
        var n: i64 = 3;
        while n <= limit {
            if !comp[n] { c += 1; }
            n += 2;
        }
        return c;
    }
    var c: i64 = 1;
    var n: i64 = 3;
    while n <= limit {
        if num_primes_core::trial_is_prime(n) { c += 1; }
        n += 2;
    }
    return c;
}
