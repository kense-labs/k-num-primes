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
}
