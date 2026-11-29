# Applying the certificate directly to H3 of #78946

Both [Bound34303.lean](Bound34303.lean) and [Small34303.lean](Small34303.lean) import the merged reduction #78946 directly. Each was checked with Lean 4.33.1. The axiom checks for `OMA.Bound34303.of_dvd` and `OMA.Small34303.exclude` report only `propext`, `Classical.choice` and `Quot.sound`.

Let `m = padicValNat 2 n`. Assume unitary perfection, unique repeated odd prime 17, exponent at 17 at least 32, `m % 4 = 2`, divisibility by 3, 5, 7, 13, 67, 2311, absence of 4621, the no-13 supplier condition, and the ordinary-prime gap 3899 outside those six primes. **Then 34303 does not divide n.** These are a subset or weakenings of the premises of original H3. The proof uses neither the hypotheses on `u` nor the uniqueness and lower bounds on the suppliers. In original H3, positivity of the exponent at 17 and its divisibility by 256 give the required lower bound.

* If 34303 divides n, `of_dvd` gives `m < 30`. For m at least 30, the support certificate first forces 8191 and 16381, so the nine-prime dyadic search applies.
* `exclude` handles m less than 30. The shift of 34303 contains 512, ruling out m ≤ 7 by the exact balance at 2. For the remaining m = 10, 14, 18, 22, 26, the binary seed has prime factor 41, 29, 37, 397, 53 respectively. Each contradicts the gap.

After preparing the #78946 Lean library (for example with the [archived replay](README.md)), build the two modules once. From the archive repository root:

```sh
src="$PWD/certificates/34303"
cache=$(mktemp -d)
fc=${OMA_FC:-"$PWD/.oma/formal-conjectures"}
cd "$fc"
for mod in Bound34303 Small34303; do
  lake env lean -j1 -DElab.async=false --root="$src" -o "$cache/$mod.olean" "$src/$mod.lean" || exit 1
done
# Compile a consumer through lake with the module directory added to LEAN_PATH.
LEAN_PATH="$cache${LEAN_PATH:+:$LEAN_PATH}" lake env lean /path/to/consumer.lean
```

The consumer can import `Bound34303` and `Small34303`. With the corresponding hypotheses in scope the nondivisibility proof term is

```lean
fun hd => OMA.Small34303.exclude n h uniq hmod gap
  (OMA.Bound34303.of_dvd n h uniq he hmod hX h46 no13 gap hd) hd
```

Original H2 instead requires 4621 to divide n. Its 24937 gap excludes 8191 and 16381. The support result on that side (#101279) forces 34303 in the presence of 4621, so it cannot supply the missing case of H3.

In another merged frontier, the seven listed alternative sets include both {7,13,67,2311,4621,34303} and {7,13,67,2311,8191,16381}. The first contains 4621 and the second need not contain 34303. The published complementary search assumes that every listed set is missing a prime. In the large-m part of original H3 the second set is forced in its entirety. In original H2 the first is forced by the published support certificate. Thus that complementary proof cannot be applied to either complete original branch.
