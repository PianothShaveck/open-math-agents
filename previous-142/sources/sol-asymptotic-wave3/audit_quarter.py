"""Verify the quarter-circle terminal block for five- and six-term inputs."""

from itertools import product


for p in range(49, 105):
    points = set(range((p + 3) // 4))
    for a, b, c in product(points, range(p), range(p)):
        seq = [(a + j*b + j*(j-1)//2*c) % p for j in range(6)]
        if not all(v in points for v in seq[:5]):
            continue
        assert seq[3] - 3*seq[2] + 3*seq[1] - seq[0] == 0
        assert seq[4] - 3*seq[3] + 3*seq[2] - seq[1] == 0
        fourth = seq[4]**2 - 4*seq[3]**2 + 6*seq[2]**2 - 4*seq[1]**2 + seq[0]**2
        assert fourth == 6*(seq[2]-2*seq[1]+seq[0])**2
        if seq[5] in points:
            assert seq[5] - 3*seq[4] + 3*seq[3] - seq[2] == 0
print("quarter block, density=1/4, k=5,6, all moduli 49..104")
