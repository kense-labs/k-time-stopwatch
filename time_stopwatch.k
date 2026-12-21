namespace time_stopwatch;
import std;
import .internal.time_stopwatch_core;

struct Stopwatch {
    running:             bool = false,
    last_ns:             i64  = 0,
    elapsed_ns:          i64  = 0,
    last_split_total_ns: i64  = 0,
    laps:                i64  = 0,
}

inline fn stopwatch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "stopwatch not running"; }
    return "monotonic clock regression";
}

inline fn start(sw: Stopwatch&, now_ns: i64) -> i64 {
    if sw.running { return 0; }
    if time_stopwatch_core::checked_delta(now_ns, sw.last_ns) < 0 { return 2; }
    sw.running = true;
    sw.last_ns = now_ns;
    return 0;
}

inline fn pause(sw: Stopwatch&, now_ns: i64) -> i64 {
    if !sw.running { return 1; }
    let d = time_stopwatch_core::checked_delta(now_ns, sw.last_ns);
    if d < 0 { return 2; }
    sw.elapsed_ns += d;
    sw.last_ns = now_ns;
    sw.running = false;
    return 0;
}

inline fn split_elapsed(sw: Stopwatch&, now_ns: i64, lap_ns: i64&, total_ns: i64&) -> i64 {
    lap_ns = 0;
    total_ns = sw.elapsed_ns;
    if !sw.running { return 1; }
    if now_ns < sw.last_ns { return 2; }
    let d = now_ns - sw.last_ns;
    sw.elapsed_ns += d;
    sw.last_ns = now_ns;
    lap_ns = sw.elapsed_ns - sw.last_split_total_ns;
    sw.last_split_total_ns = sw.elapsed_ns;
    sw.laps += 1;
    total_ns = sw.elapsed_ns;
    return 0;
}
