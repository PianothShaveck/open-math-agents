from pathlib import Path
from hashlib import sha256

def primes_below(n):
    out=[]
    for p in range(2,n):
        if all(p % q for q in out if q*q <= p):
            out.append(p)
    return out

primes=primes_below(100)

def support(n):
    out=set()
    for p in primes:
        while n % p == 0:
            n //= p
            out.add(p)
    return out if n == 1 else None

expected={
    'oddsort.txt': (13374, 1, '035f2e7342d11bb86d4b7dacad611e7adb5601f8e5352a1e525e0646ad0f4380'),
    'evensort.txt': (2849, 0, '05dd3086ca24abf63f4ae1fa2f20957db6a32a5a5e3d341e6c495aeba637d5fc'),
}
found=[]
largest=0
for filename,(count, parity, digest) in expected.items():
    data=Path(filename).read_bytes()
    assert sha256(data).hexdigest() == digest
    print(filename, digest)
    values=list(map(int,data.split()))
    assert len(set(values))==len(values)==count
    for center in values:
        assert center > 1 and center % 2 == parity
        support_outer=support((center-1)*(center+1))
        assert support_outer is not None
        support_center=support(center)
        if support_center is None:
            continue
        union=support_center | support_outer
        largest=max(largest,center-1)
        if all(q in union for q in primes if q <= max(union)):
            found.append(center-1)
assert sorted(found)==[1,2,3,4,5,8,14,20,48,54,98,350,440]
print('all globally for largest prime < 100:', sorted(found))
print('largest smooth triple first term:', largest)
