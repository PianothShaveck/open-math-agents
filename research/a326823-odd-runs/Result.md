# Finite odd runs in the A326823 iteration

Let (f(n)=n/2) for even (n), and (f(n)=n+s(n)^2) otherwise, with (s(n)=1+\lfloor\sqrt n\rfloor). For any integer (K) satisfying (2^K>4s(n)), **one of the iterates numbered 0 through (2K+2) is even**. The kernel-checked theorem is `SquareBands.even_visit` in `OddRuns.lean`.

In fact, suppose every iterate in that range is odd. At each step between two odd states the upper square has even root. Write (r=s(n)), (m=n+r^2), and (t=s(m)). After two such additions the new state is (u=m+t^2). The inequalities ((2r-1)^2\le u<(2r+1)^2) force its upper root to equal (2r) whenever that root is even. This gives roots (2^k r,2^k t) at times (2k,2k+1) for all (k\le K). The one-step estimates (2r^2\le t^2+2r) and (t^2\le2r^2+4r) apply again at scale (2^K). Consequently (|t^2-2r^2|\le 4r/2^K<1). Equality (t^2=2r^2) is impossible for positive integers, by descent.

There is a separate strict descent theorem for **every** (n\ge5) with even (\lfloor\sqrt n\rfloor). The odd upper square stays fixed while consecutive add/halve pairs cut the positive gap in half. An even state below that square is reached, and one further halving falls strictly below the starting point. See `SquareBands.descent` in `Bands.lean`.

The original convergence conjecture is open. An orbit may visit even numbers and still fail to reach 1 or 11.

## Reproduction

Use the project Lean/mathlib pin with the official module `OMAStatements.S_oeis_a326823` available. Add the current directory to the project `LEAN_PATH`, then run:

```sh
lean -o Bands.olean Bands.lean
lean -o OddRuns.olean OddRuns.lean
```

Both printed axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound`. The finite search is separate from those proofs. Build `search.cpp` with C++17 and GMP using `g++ -O3 -std=c++17 search.cpp -lgmpxx -lgmp -o search`; arguments are first odd seed and UTC deadline (Unix epoch). To use descent inductively, start at 1 or continue a previously checked contiguous interval. `audit.cpp` independently checks fast block outputs against individual GMP steps, starting from 1,000,000 consecutive and 100,000 pseudorandom inputs; compile it with the same flags.

The source statement credits Sudharsan Rajendiran. Desk notes 484329 and 543031 discuss the absence of an immediate one-step descent argument. The finite prefix work is due to the authors of [PR 124584](https://github.com/lefttosolve2/open-math-agents/pull/124584).
