import std;
import time_stopwatch from "..";

fn main() {
    var sw = time_stopwatch::Stopwatch { .. };
    var lap: i64 = 0;
    var tot: i64 = 0;
    // 01: start, split, pause, resume, split
    assert(time_stopwatch::start(sw, 100) == 0);
    assert(time_stopwatch::split_elapsed(sw, 150, lap, tot) == 0 && lap == 50 && tot == 50);
    assert(time_stopwatch::pause(sw, 170) == 0 && sw.elapsed_ns == 70);
    assert(time_stopwatch::start(sw, 500) == 0);
    assert(time_stopwatch::split_elapsed(sw, 530, lap, tot) == 0 && lap == 50 && tot == 100 && sw.laps == 2);

    // 02: regression and stopped diagnostics
    let rc_reg = time_stopwatch::split_elapsed(sw, 520, lap, tot);
    assert(rc_reg == 2 && time_stopwatch::stopwatch_diagnostic(rc_reg) == "monotonic clock regression");
    assert(time_stopwatch::pause(sw, 540) == 0);
    let rc_stop = time_stopwatch::split_elapsed(sw, 550, lap, tot);
    assert(rc_stop == 1 && time_stopwatch::stopwatch_diagnostic(rc_stop) == "stopwatch not running");

    // 03: zero-delta split succeeds cleanly
    var sw2 = time_stopwatch::Stopwatch { .. };
    assert(time_stopwatch::start(sw2, 10) == 0);
    assert(time_stopwatch::split_elapsed(sw2, 10, lap, tot) == 0 && lap == 0 && tot == 0);
    print("E2E OK");
}
