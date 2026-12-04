# A separator below b for two inputs coprime to ten

This is a mathematical argument developed with Gemini Neon. The C++ replay covers the small decimal powers. The separate Lean file Gap proves the one-sided positive-shift criterion and the uniform bound 4b for all normalized inputs. The general coprime argument in this document has not been checked by Lean.

Let Q be a power of ten and Q<a<b<10Q, with gcd(ab,10)=1. Suppose all digit sums s(na), s(nb) agree for 1<=n<b. Write d=floor(b/Q), d_x=floor(x/Q), and u_t=floor(tx/Q) for x=a,b. The equality at n=1 gives 9|(b-a), and both inputs are odd, so b-a>=18. Write v(y) for the number of trailing decimal zeros of a nonzero integer y (using its absolute value), and H(y)=(y-s(y))/9=sum_{u=1}^y v(u). Let S_t be the integers in (u_{t-1},u_t].

For 1<=j<=d-1 define f_j(t)=s(tx)-s((jQ+t)x)=s(u_t)-s(jx+u_t). For j=-m, 1<=m<=d, define f_j(t)=s(tx)+s((mQ-t)x)-9(log10(Q)-v(t))-1=s(u_t)+s(mx-1-u_t), for 1<=t<Q. The second identity uses coprimality to ensure that tx mod Q is positive and has v(t) trailing zeros. For all these shifts, at 2<=t<Q the observable increment divided by 9 is
```
Delta_j(t) = sum_{u in S_t} [v(jx+u)-v(u)].
```
This follows by subtracting consecutive digit sums. All multipliers are below b.

**Middle leading digits, 2<=d<=8.** If S_t contains no multiple of 10, none of the increments can be negative. If it does contain one, choose j with -jx mod 10 outside its interval of residues. Such a shift exists. For d=2 the largest gap between consecutive available residues (including the endpoints 0 and 10) is at most 7, for d=3 at most 5, and for d=4 at most 3. This follows by checking x=1,3,7,9 mod 10. For d>=5 the nine nonzero residues are all available. The complement of S_t then contains an available residue, since its length is at least 9-d and it is an interval avoiding zero. The minimum increment is exactly minus the sum of v(u) on S_t. The number of negative minima for 2<=t<Q is floor((x-d_x-1)/10), because u_1=d_x<10 and u_{Q-1}=x-d_x-1. These counts differ between a and b since (b-a)-(d_b-d_a)>=18-7>9.

**Leading digit 9.** For j=1,...,8, the shifted arguments for j and j-10 differ by 10x. Each S_t has length at most ten. If it meets residue -jx mod 10, exactly one element is in that residue, and at least one of its two shifted arguments is divisible by 10 only once. Write V=sum v(u) on S_t. The sum over these eight pairs of the smaller increment in each pair is C-8V, where C counts elements of S_t outside residues 0 and x mod 10. Therefore floor((8-(C-8V))/8)=V+1_{C=0}. Summing on t=2,...,Q-1 gives H(x-d_x-1) plus the number of intervals with C=0.

For x>3Q every interval has length at least three, so the extra count vanishes. The difference between b-d_b-1 and a-d_a-1 is then at least 12 when a>3Q. For a<2Q the total observable is at most 2Q/9+2(2Q/10+1), counting occurrences of either exceptional residue. For 2Q<a<3Q it is at most 3Q/9+3Q/10+1, since any interval with C=0 contains residue 0. For b>9Q it is at least H(9Q-9)=Q-log10(Q)-1. These estimates separate the two inputs when Q>=1000. Smaller powers are covered by Finite.cpp.

**Leading digit 1.** Put a=Q+alpha and b=Q+beta. Thus 0<alpha<beta<Q. In the shorter window 1<=t<beta, both shifts +1 and -1 are observable. The increments on intervals of length at most two give
```
W_0(t) = sum v(u) for u in S_t
W_1(t) = sum v(x+u) for u in S_t.
```
Indeed the union of residues 0 and ±x has maximum gap at most eight, so W_0=-min(0,Delta_1,Delta_{-1}) at t>=2. Then W_1=W_0+Delta_1. At t=1, u_1=1, W_0=0, and W_1=v(x+1) follows from the positive shift and s(x). Hence both observables agree for a and b.

If (beta-11)(b-a)>=2Q, the entire final window t=beta-11,...,beta-1 has u_t(b)>=u_t(a)+2. The a-columns increase by one or two and travel at least ten units during that window. Immediately before crossing some multiple of ten, the b-column has already reached it. This contradicts equality of the cumulative W_0, namely H(u_t(a))=H(u_t(b)). Thus (beta-11)(b-a)<2Q. Since b-a>=18, we have 8 beta<Q for Q>=1000. Consequently u_t=t for t<=8, and the W_1 signature identifies x mod 10 from the presence of a multiple of ten among x+1,...,x+8. The only possible normalized unit digit with none is 1. Thus 90|(b-a) and beta>=91.

It follows that (beta-1)(b-a)<(90/80)2Q<3Q. For any matched interval and any u_b in the b-interval and u_a in the a-interval, -1<=u_b-u_a<=4. A multiple of 10^M in the b+u_b sequence in this window forces a multiple of 10^M in the matched a+u_a sequence: W_1 agrees and an interval has at most one shifted multiple of ten. Both the matched difference and b-a are divisible by ten, so u_b-u_a=0. In particular 10^M divides b-a.

Take 10^M<=beta-1<10^(M+1). The window contains at least beta-1 consecutive b+u_b values, hence a multiple of 10^M. Therefore 9·10^M divides b-a and beta>9·10^M. Also beta<10^(M+1) because beta is a unit. The earlier product inequality gives beta<Q/45+11<Q/10. Thus 10^(M+1) divides Q, and Q+10^(M+1) lies strictly above b and within the same window. This forces 10^(M+1) to divide b-a, which is positive and smaller than beta. This proves the claimed separator.

The finite replay checks all normalized pairs with b<1000 directly. For different digit lengths the project's separate reduction applies. For mixed/non-unit inputs the negative shifts can acquire an input-dependent trailing-zero correction.
