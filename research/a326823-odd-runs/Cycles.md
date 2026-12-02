# A size bound for cycles of A326823

A block consists of a nonempty run of odd additions followed by halving steps. In a positive periodic orbit take the maximal such blocks, traversing one period. Write $b$ for their number. At least one of their starting values is strictly below $(10b+1)^2$. This gives a finite search for exceptional cycles with a prescribed number of blocks, regardless of how large the other values in the orbit might be.

## Proof

Write $x$ for a block entrance, $y$ for its exit, $L$ for the number of additions and $h$ for the number of halvings. Every odd addition more than doubles its input. The height bound from FirstPeak.lean gives

$$2^L x < 2^h y \le 2^L(x+4\lfloor\sqrt{x}\rfloor+7).$$

In particular, for $x\ge28$, the next block entrance is smaller than $x$ exactly when $h>L$. Assume now that every entrance in the cycle is at least $s^2$, where $s=10b+1$. Then $s(4\lfloor\sqrt{x}\rfloor+7)\le5x$. Multiplying the strict lower bounds round the cycle forces the total number of halvings to exceed the total number of additions by at least one. Multiplying the upper bounds gives $2s^b\le(s+5)^b$. This is impossible. Indeed $(s-5j)(s+5)^j\le s^{j+1}$ for $0\le j\le b$ by induction, and $2(s-5b)>s$.

CycleBound.lean formalizes the orbit connection, both block inequalities and the uniform cycle bound. ShortCycles.lean then proves that **every positive cycle with at most ten odd blocks visits 1 or 11**, using descent to check the required entries below 10201. The kernel reports only propext, Classical.choice and Quot.sound. Compile CycleBound and then ShortCycles after FirstPeak, using the instructions in FirstPeak.md.

## Computational extension

The C++ descent run covered all odd seeds from 1 through 665776665775 in 332888 contiguous batches. Even seeds halve immediately. Together with the uniform size bound this run excludes any further positive cycle with at most **81595 blocks**. For 81596 blocks the size bound exceeds the coverage. This larger numeral uses an external computation. The kernel-checked ten-block result is independent of it. Neither conclusion rules out an unbounded orbit or a larger cycle.

The existing search.cpp uses an integer-corrected square root, checked wide products and a GMP fallback for large values. On Linux, to reproduce the batch log:

```sh
g++ -O3 -std=c++17 search.cpp -lgmpxx -lgmp -o search
./search 1 4102444800 | head -n 332888 > search.log
sha256sum search.log
```

The recorded SHA-256 is b6fdd0a660d2c3bce8a8553e1af4d62987f0b3f312524c45c7c278ddd73645b1. As an independent smaller check, audit-cycles.cpp uses the original individual iterations and verifies descent or a visit to 1 or 11 for every positive seed below 1002001.
