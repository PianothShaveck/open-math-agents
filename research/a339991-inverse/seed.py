"""Verify the exact residue of the prime seed from the certified A339991 cycle."""
value = 1 << 8987
lower = 0
upper = 1 << 2996
while upper - lower > 1:
    middle = (upper + lower) // 2
    if middle**3 < value:
        lower = middle
    else:
        upper = middle
assert (upper - 1)**3 < value <= upper**3
assert upper % 255255 == 183202
print("ceil(cuberoot(2^8987)) mod 255255 =", upper % 255255)
