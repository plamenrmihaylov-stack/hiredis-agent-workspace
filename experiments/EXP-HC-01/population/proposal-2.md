## Short bulk lengths

Direct decimal stores for lengths under 100 will increase MSET throughput above its 2.20% floor by removing 17 formatted calls per command.

Replace only the bulk sprintf in redisFormatCommandArgv.

```c
if (len < 100) {
    unsigned n = (unsigned)len;
    cmd[pos++] = '$';
    if (n >= 10)
        cmd[pos++] = (char)('0' + n / 10);
    cmd[pos++] = (char)('0' + n % 10);
    cmd[pos++] = '\r';
    cmd[pos++] = '\n';
} else {
    pos += sprintf(cmd+pos,"$%zu\r\n",len);
}
```

Expect smaller savings on GET and SET. Mixed widths may cost branches. Compare bytes, return length and terminator against baseline for 0/9/10/99/100, larger powers of ten, embedded zeros and implicit lengths. Reject on mismatch, MSET gain ≤2.20% or any regression above its floor plus one point. Check for reduced sprintf samples per command in matched profiles. The argc call remains.

cpu-perf library_status d347f68e430b (2026-12-22), 248/291 indexed. ask received brief, samples and C source on testing short header sprintf removal. Its io_uring result was unrelated. The call count follows from source. Unresolved samples prevent quantifying savings.
