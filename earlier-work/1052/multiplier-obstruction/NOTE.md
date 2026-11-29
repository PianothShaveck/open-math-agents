DEAD END: A Lean-checked obstruction to a uniformly bounded multiplier search for H1 of #55540.

For every B and H there is a prime q > max(5000,H), q = 1 mod 24, for which 4(3t+1)q^j+1 is composite for every j > 0 and 0 <= t <= B. In particular t=0 verifies the exact H1 premise that 4q^j+1 is never prime. This rules out proving H1 by restricting t to any fixed finite list, even with arbitrarily large or adaptive heights j. The unrestricted H1 conclusion remains open.

Proof: Put P = product over 0 <= t <= B of [4(3t+1)+1]. Take an arbitrarily large prime q = 1 mod 24P by Nat.exists_prime_gt_modEq_one. For each t in that range, d = 4(3t+1)+1 divides P, hence q^j = 1 mod d. Thus d is a proper divisor of 4(3t+1)q^j+1 for j>0. The argument does not use the order constraint, since even primality fails in those ranges.

The attached Lean proof was checked against the workspace's pinned Mathlib. Its only axioms are propext, Classical.choice, and Quot.sound.
