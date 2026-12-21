namespace time_stopwatch_core;
import std;

inline fn checked_delta(now_ns: i64, last_ns: i64) -> i64 {
    if now_ns < last_ns { return -1; }
    return now_ns - last_ns;
}
