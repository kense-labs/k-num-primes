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
