# Detecting multiples of five from the observed digit sums

Let Q=10^d with d>=1 and 0<x<10Q, 10 not dividing x. Write s for decimal digit sum, v for the number of trailing decimal zeros of a positive integer. Put E={2,4,6,8 mod 10} intersected with [1,Q). Define

    K_j(t,x) = s((jQ+t)x)+s((jQ-t)x)
    T_j(x) = sum over t in E of (K_j(t-1,x)-K_j(t,x))/9.

**Claim.** For b>6Q the statistic T_5 distinguishes a multiple of five from any normalized nonmultiple below b. For 2Q<b<3Q the same holds for T_1. In either range the full strict separator n<b follows whenever 5 divides b: two inputs ending in five are already covered by the Lean theorem ends_five. The T_5 method is due to the consultation with Gemini Neon; the T_1 extension uses the smaller range of x.

Here are the carry identities and estimates. Put u_t=floor(tx/Q), S_t=(u_{t-1},u_t], e_t=1 if Q divides tx, else 0, and h_t=min(d,v(tx)), setting h_0=d. For the t under consideration t>=2. Dividing tx by Q and splitting the high and low decimal blocks, or using s(z)-s(z-1)=1-9v(z), gives the summand of T_j as

    h_t-h_{t-1}
    + sum over k in S_t of (v(jx+k)-v(jx-k))
    + e_t v(jx-u_t)-e_{t-1} v(jx-u_{t-1}).

For example the two complementary low blocks at indices t and jQ-t have digit sums adding to 9(d-h_t)+1 when tx mod Q is nonzero. When it vanishes the low blocks are zero and the negative high endpoint increases by one. This produces the two e-terms. All arguments jx-k are positive here because t<Q. The S_t are disjoint.

For j=5 the first-order indicators of divisibility by ten in v(5x+k) and v(5x-k) agree. Only v'(z)=max(0,v(z)-1) remains. On either side all arguments lie between 1 and 6x<10^(d+2). The number of multiples of 10^r in an interval of at most x<10Q consecutive integers is at most 10^(d+1-r), for 2<=r<=d+1. Thus the total higher-order contribution on each side is at most (Q-1)/9. This bound uses the stated range of the arguments.

If 5 divides x, x is odd, h_t>=1 and h_{t-1}=0 on E; the negative endpoint correction vanishes. Hence T_5>=2Q/5-(Q-1)/9. Otherwise 5 divides neither x nor t, so h_t=0, the positive endpoint correction vanishes, and T_5<=(Q-1)/9. These intervals are disjoint. The attached C++ program evaluates the observable from the raw products for all normalized x<10Q at Q=10,100,1000.

For j=1 and x<b<3Q all arguments are positive and <6Q. For a multiple of five the first-order indicators still cancel, since 10 divides 2x. There are at most 3·10^(d-r) multiples of 10^r on either side for each 2<=r<=d, and none for r>d. The negative higher-order error is at most Q/30, using the geometric series. Hence T_1 >= 2Q/5-Q/30 = 11Q/30. For any nonmultiple of five the defect and boundary corrections are nonpositive. Dropping every negative valuation gives T_1 <= sum_{r=1}^d 3·10^(d-r)=(Q-1)/3. This separates the two types. The multipliers used by T_1 are below 2Q. The signed statistic and these inequalities are mathematical proofs external to the Lean kernel.
