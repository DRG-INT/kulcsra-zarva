import sys


def szita(n):
    t = bytearray(b"\1") * n
    db = 0
    for i in range(2, n):
        if t[i]:
            db += 1
            j = i * i
            while j < n:
                t[j] = 0
                j += i
    return db


print(szita(int(sys.argv[1]) if len(sys.argv) > 1 else 1000))
