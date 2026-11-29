DEAD END: The curve conclusion of H2 remains open. The leaf is `Erdos101.erdos_101.R1.H1.R1.H1.R1.H2.R3.H3.R1.H2` in reduction #57490.

The minimum-degree condition implies `|U| ≥ τ² n²`, where `n = |W₁ ∪ W₂ ∪ W₃|`. Fix a triple and hold its first coordinate constant. Its fiber contains at least `τ n` triples, and their second coordinates are distinct because the map from triples to lines is injective. Each of those second coordinates has a disjoint fiber of at least `τ n` triples. Thus the hypotheses give at least `τ² n²` distinct lines meeting the point set in at least three points.

Conversely, suppose an n-point set with no five collinear has at least `δ n²` ordered pairs on lines containing a third point. There are at least `δ n²/12` such lines because each has at most four points. Choose one ordered triple per line. Under independent uniform three-coloring, each ordered triple receives the prescribed three distinct colors with probability `1/27`. Some coloring therefore retains at least `δ n²/324` triples. Iteratively delete the incident triples at any currently used point of degree below `δ n/648`. Each point is processed at most once, so fewer than `δ n²/648` triples are lost and the final family is nonempty. The three color classes, the surviving triples, and `τ = δ/648` satisfy the geometric and degree premises of H2. A proof of H2 would therefore give a bounded-degree curve through a positive proportion of such a point set.

The missing assertion is a bounded-degree variant of Green’s Problem 69 for at most four points per line. Green asks for a cubic. Theorem 4.1 of Elekes–Szabó starts with the points already on bounded-degree curves and does not supply the curve required here.

The forward counting inequality is verified in Lean as `dense_curve_leaf_triples` against formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Its only axioms are `propext`, `Classical.choice`, and `Quot.sound`. Source SHA-256 `83711381a6ac92ca24db9c2f5d4c62795bf5876be7d95d29d3c2af7368d2c987`.

- Green, [100 Open Problems, Problem 69](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf).
- Elekes and Szabó, [On Triple Lines and Cubic Curves, Theorem 4.1](https://doi.org/10.1007/s00454-023-00556-3).
