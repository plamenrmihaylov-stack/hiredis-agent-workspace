# Direct short bulk headers

Replacing the per-argument sprintf for lengths below 100 will raise MSET throughput above its 2.20% floor by avoiding all 17 bulk formatting calls. Keep the argc header and replace only the bulk sprintf in redisFormatCommandArgv.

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

GET and SET should benefit less. Mixed lengths may mispredict. Compare exact bytes including NUL for both length modes at 0, 9, 10, 99, 100 and larger boundaries, including embedded zeros with explicit lengths. Reject mismatches, gains below 2% or at most the floor, or any regression exceeding its floor plus one point. Expect reduced sprintf-family sample share in the same binaries.

cpu-perf library_status d347f68e430b (248/291), ask on eliminating sprintf with GCC, baseline and sampling evidence returned no recognized metrics or direct speed evidence. The unresolved samples limit attribution. Verify by interleaving and resampling.
