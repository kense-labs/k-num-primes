import std;
import num_primes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let lims: i64[16] = [-5, -1, 0, 1, 2, 3, 4, 7, 10, 19, 25, 30, 50, 100, 513, 1000];
    for i in 16 {
        let lim = lims[i];
        let want = lim >= 0 && lim <= 512;
        var ps:  i64[>..] = [];
        var cnt: i64      = -1;
        let rc = num_primes::sieve(lim, ps, cnt);
        var ok = true;
        if want {
            var ref_c: i64 = 0;
            for x in 0..lim + 1 {
                if num_primes::is_prime(x) { ref_c += 1; }
            }
            if rc != 0 || cnt != ref_c || ps.len != ref_c { ok = false; }
            for j in ps.len {
                if !num_primes::is_prime(ps[j]) { ok = false; }
                if j > 0 && ps[j] <= ps[j - 1] { ok = false; }
            }
        } else {
            if rc == 0 || cnt != 0 || ps.len != 0 { ok = false; }
        }
        law(k, want, rc == 0, ok);
        k += 1;
    }
    // Exercise next_prime, prev_prime, nth_prime, prime_count, prime_factors
    let qs: i64[8] = [1, 2, 10, 17, 24, 30, 50, 84];
    for i in 8 {
        let q = qs[i];
        let np = num_primes::next_prime(q);
        let pp = num_primes::prev_prime(q);
        let pc = num_primes::prime_count(q);
        var ok = num_primes::is_prime(np) && np >= q;
        if q >= 2 {
            if !num_primes::is_prime(pp) || pp > q { ok = false; }
        } else {
            if pp != 0 { ok = false; }
        }
        if q == 84 && pc != 23 { ok = false; }
        var fs: i64[>..] = [];
        var fcnt: i64 = 0;
        let frc = num_primes::prime_factors(q, fs, fcnt);
        if q >= 2 {
            var prod: i64 = 1;
            for j in fcnt { prod *= fs[j]; }
            if frc != 0 || prod != q { ok = false; }
        } else {
            if frc == 0 { ok = false; }
        }
        law(k, true, true, ok);
        k += 1;
    }
    let p10 = num_primes::nth_prime(10);
    law(k, true, p10 == 29, p10 == 29);
}
