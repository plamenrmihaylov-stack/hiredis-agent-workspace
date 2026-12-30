#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>
#include <string.h>
#include "hiredis.h"
static uint64_t now(void) {
    struct timespec ts;
    if (clock_gettime(CLOCK_MONOTONIC_RAW,&ts)) abort();
    return (uint64_t)ts.tv_sec*1000000000+ts.tv_nsec;
}
int main(int argc,char **argv) {
    if(argc!=2) return 2;
    int n=atoi(argv[1]);
    if(n!=2 && n!=3 && n!=17) return 2;
    const char *args[17];
    size_t lens[17];
    char payload[1024];
    memset(payload,0x61,sizeof payload);
    payload[3]=0;
    args[0]=n==2?"GET":n==3?"SET":"MSET";
    lens[0]=strlen(args[0]);
    for(int i=1;i<n;i++){
        args[i]=payload;
        lens[i]=i%2?12:(n==3?1024:32);
    }
    int count=n==2?2000000:n==3?1200000:350000;
    uint64_t sum=0,start=0;
    for(int i=-20000;i<count;i++){
        if(i==0) start=now();
        payload[0]=(char)i;
        char *msg=NULL;
        long long len=redisFormatCommandArgv(&msg,n,args,lens);
        if(len<1||!msg) abort();
        sum+=len+(unsigned char)msg[len-3];
        redisFreeCommand(msg);
    }
    uint64_t elapsed=now()-start;
    printf("%s,%d,%llu,%llu\n",args[0],count,(unsigned long long)elapsed,(unsigned long long)sum);
}
