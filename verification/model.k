import std;
import time_stopwatch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for running in 0..2 {
        for base in 0..3 {
            for dt in -2..4 {
                var sw = time_stopwatch::Stopwatch { .. };
                let _ = time_stopwatch::start(sw, 100);
                if base > 0 {
                    var l0: i64 = 0;
                    var t0: i64 = 0;
                    let _ = time_stopwatch::split_elapsed(sw, 100 + base * 10, l0, t0);
                }
                let t_ref = sw.last_ns;
                let prev_tot = sw.elapsed_ns;
                let prev_laps = sw.laps;
                if running == 0 {
                    let _ = time_stopwatch::pause(sw, t_ref);
                }
                let want = running == 1 && dt >= 0;
                var lap: i64 = -1;
                var tot: i64 = -1;
                let rc = time_stopwatch::split_elapsed(sw, t_ref + dt, lap, tot);
                var ok = true;
                if want {
                    if rc != 0 || lap != dt || tot != prev_tot + dt || sw.laps != prev_laps + 1 { ok = false; }
                } else {
                    if rc == 0 || sw.elapsed_ns != prev_tot || sw.laps != prev_laps { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
