# Short bulk headers

Hypothesis. Emitting one- and two-digit bulk lengths directly will improve MSET throughput by more than 2.20% by avoiding 17 general formatter calls per command.

Replace only the bulk sprintf statement in redisFormatCommandArgv.

```c
if (len < 100) {
    cmd[pos++] = '$';
    if (len >= 10)
        cmd[pos++] = (char)('0' + len / 10);
    cmd[pos++] = (char)('0' + len % 10);
    cmd[pos++] = '\r';
    cmd[pos++] = '\n';
} else {
    pos += sprintf(cmd+pos,"$%zu\r\n",len);
}
```

GET and SET should benefit for short arguments. Mixed sizes may increase branch misses. Compare complete bytes including final NUL against baseline at lengths 0, 9, 10, 99, 100 and larger decimal transitions with implicit and explicit lengths and binary payloads. Reject mismatches, gains below 2% or at/below floor, or regressions exceeding each floor plus one point. Check short-path assembly and formatter samples for reduced calls.

CPU-perf library_status d347f68e430b (248/291 indexed). ask on short decimal formatting with GCC flags, MSET baseline, samples and source returned Inter Thread Latency (2011), unrelated evidence. No direct support. With 593 unresolved leaves, the sample motivates testing but cannot quantify savings.
