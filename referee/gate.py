"""Independent RESP2 byte oracle, testing the public API via a shared library."""
import ctypes as c, random, sys
lib=c.CDLL(sys.argv[1])
fmt=lib.redisFormatCommandArgv
fmt.argtypes=[c.POINTER(c.c_void_p),c.c_int,c.POINTER(c.c_char_p),c.POINTER(c.c_size_t)]
fmt.restype=c.c_longlong
lib.redisFreeCommand.argtypes=[c.c_void_p]
lib.redisFreeCommand.restype=None
rng=random.Random(428)
def check(args, explicit):
    expected=b'*%d\r\n'%len(args)+b''.join(b'$%d\r\n'%len(x)+x+b'\r\n' for x in args)
    values=(c.c_char_p*len(args))(*args)
    sizes=(c.c_size_t*len(args))(*map(len,args)) if explicit else None
    buf=c.c_void_p()
    length=fmt(c.byref(buf),len(args),values,sizes)
    if length!=len(expected) or not buf.value or c.string_at(buf,length+1)!=expected+b'\0':
        raise ValueError('RESP output mismatch')
    lib.redisFreeCommand(buf)
if fmt(None,0,None,None)!=-1: raise ValueError('invalid target')
for explicit in (False,True):
    for length in [0,1,8,9,10,11,98,99,100,101,999,1000,9999,10000,99999,100000]:
        check([b'SET',b'k',b'a'*length],explicit)
    for n in [0,1,2,3,9,10,99,100,999,1000]:
        check([b'k']*n,explicit)
    for i in range(2000):
        args=[rng.randbytes(rng.randrange(256)) for _ in range(rng.randrange(1,20))]
        check(args if explicit else [x.replace(b'\0',b'_') for x in args],explicit)
print('PASS 4052 RESP byte comparisons incl. final NUL, plus NULL target')
