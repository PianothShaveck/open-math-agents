# Which digit-sum-three numbers can the A084229 running total reach?

Let s be decimal digit sum, F(x)=x+s(x), and y=10^c+10^b+10^a for 0≤a≤b≤c. The running total in the official statement iterates F from 3. After the initial value it can hit y only if y has an immediate predecessor.

**If 9c+1<10^a, then y has an immediate predecessor exactly when 9a+1 has a generator under F.** In particular one failed generator test excludes every b,c in this range, including repeated positions. As the maximum digit position tends to infinity, the limiting proportion of all triples excluded by having no immediate predecessor equals the decimal self-number density (about 9.77778%). Whether the specified orbit visits any of the remaining triples requires further information.

## Three small generator tests

Partition [0,y) into its successive blocks of lengths 10^c, 10^b, 10^a. In a block with start 10^e M, write y=10^e(M+1)+R and x=10^e M+10^e-1-v, with 0≤v<10^e. Complementing the low e digits gives

    F(x)=y  iff  F(v)+R+1 = s(M)+9e.

Here s(M) is respectively 0, 1, 2 in the three blocks, even when exponents repeat. Their right-hand targets for F(v), in signed arithmetic, are 9c-1-10^b-10^a, 9b-10^a, and 9a+1. Retain the block's bound on v. The displayed condition on c makes the first two targets negative and gives v<10^a automatically in the last test. Every positive x has F(x)>x, so these blocks exhaust all possible predecessors.

The decimal reflection is classical. Alekseyev and Sloane use it in their recurrence for the number of generators. The Lean proof reuses the block and complement identities from @AlfredMelson. The split between repeated and distinct positions in the project's reduction is by @kaleidoKurt. [Alekseyev and Sloane](https://arxiv.org/abs/2112.14365) · [Decimal lemmas](https://github.com/lefttosolve2/open-math-agents/pull/25513)

## A uniform lower bound for exclusions

Put B=10^k and M_k=|F([0,B))|. For every integer K≥0 the number of a<BK with 9a+1 generated is at most K M_k. Indeed write a generator as (9g+j)B+r with 0≤j<9, r<B. Since v≤9a+1<9BK, we have g<K. Let t=F(r). The congruences F(v)≡2v≡1 (mod 9), F(r)≡2r, B≡1 force j≡5-5t (mod 9). Thus g and the image value t determine j and hence 9a+1=(9g+j)B+s(9g+j)+t.

For B=1000 the Lean proof compresses the image to at most 919 representatives by checking 81 equalities F(100h+j)=F(100h+j-9), for 1≤h≤9 and 0≤j<9. Hence at least 81K out of the first 1000K positions are forbidden for every K. Direct C++ counting at B=10^6 gives M_6=902260 and the same general theorem then gives 97740K forbidden positions below 1000000K.

## The limiting proportion (paper proof)

Write A_k=F([0,B)). Splitting a (k+1)-digit input at its leading digit expresses A_(k+1) as the union of the ten translates j(B+1)+A_k, 0≤j≤9. Only neighbors can intersect since max A_k≤B-1+9k. In a common point of adjacent translates, the upper translate has offset v∈[0,9k-2]. Reflection in the lower block shows that v and 9k-2-v must both be generated. Conversely any such pair gives the intersection point, because its generators are less than B. Thus M_(k+1)=10M_k-9L_k, where L_k counts these offsets, for k≥1. In particular M_k/B tends to a limit γ and 0≤M_k/B-γ≤(9k+1)/B, by summing the geometric error bounds from L_k≤9k. The accompanying program computes this recurrence to 25 digits of block width, with exhaustive independent counts through six digits.

Here is why γ also occurs on the progression 9a+1. For a<X choose B between sqrt(X)/10 and sqrt(X), a power of ten, and K=floor(X/B). For each pair (g,t) with g<K and t∈A_k, take j as above and q=9g+j. The constructed integer Bq+s(q)+t lies in the residue class 1 modulo 9. Discard pairs with s(q)+t≥B. For each q those discarded values of t occupy an interval of O(log X) integers since max A_k≤B-1+9k. Every retained output lies in [Bq,B(q+1)), so different q give disjoint outputs and each output for a fixed q determines t. All of them yield a<BK. The generated count up to X is therefore K M_k+O(K log X+B), using the upper bound as well. Dividing by X gives the limit γ. The identical decimal-block argument without the residue restriction (one block per q, all t allowed) shows that the ordinary image F has density γ too. The existence and numerical size of the decimal self-number density are classical. [Guaraldo, 1978](https://www.fq.math.ca/Scanned/16-5/guaraldo.pdf)

Finally, among 0≤a≤b≤c<D, triples outside the condition 9c+1<10^a number O(D² log D). Each minimum a occurs with weight (D-a)(D-a+1)/2. Summation by parts transfers the limiting density of forbidden a to these weights: the error in their counting function is o(x), and consecutive weights differ by D-a. This gives the stated fraction 1-γ of all digit-sum-three targets lacking a predecessor, equally when restricted to triples with three distinct positions.

## Verification

RiverBlocks.lean proves the reflection, the equivalence and the exclusion for the official running total. Counting.lean proves the uniform inequality for arbitrary k,K. RiverDensity.lean proves the explicit 81K bound. The Lean 4.33.1 kernel reports only propext, Classical.choice and Quot.sound. In a configured OMA checkout, build the statement for oeis-a084229 and the registered reduction mo-94765.R1, then compile the three files in the order above. The limit argument and geometric error bound are given in the text.

Compile predecessors.cpp with a C++17 compiler. It compares complete predecessor sets on all 1140 ordered triples through position 17 and also counts the first six-digit image directly. Compile overlap.cpp with g++ -O2 -std=c++17 overlap.cpp -lgmpxx -lgmp. Its final image count is 9022222222119422222205619 for B=10^25.
