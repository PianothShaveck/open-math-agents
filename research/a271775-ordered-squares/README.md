# A271775, caso pari e riduzioni per i dispari

`A271775.good_even` stabilisce che ogni naturale pari soddisfa il predicato
dello [statement OMA](https://github.com/lefttosolve2/open-math-agents/blob/4bba6fc08239377ee713bbaa13cf9d9b544fe532/statements/oeis-a271775.lean).
Il predicato usa coordinate naturali con `y ≤ x`, `z ≤ y`, `z ≤ w` e
`IsSquare (x - y)`, ammettendo la differenza zero.

## Dimostrazione per i pari

Scriviamo \(n=2m\). Se \(m=a^2+b^2+c^2\) con \(a\ge b\ge c\), le
coordinate \((a,a,b-c,b+c)\) hanno somma dei quadrati \(2m\) e
rispettano le disuguaglianze.

Per la sufficienza del teorema di Legendre, resta \(m=4^j(8u+7)\).
Moltiplicare tutte le coordinate per quattro moltiplica la somma per
sedici e trasforma la differenza quadrata \(r^2\) in \((2r)^2\).
Basta quindi trattare \(j=0,1\).

- Per \(j=0\), \(2n-1=32u+27\) è somma di tre quadrati. Il residuo 3
  modulo 8 forza tutte le coordinate ad essere dispari. Per una terna
  ordinata \(a\ge b\ge c\) si scelgono
  \(((a+1)/2,(a-1)/2,(b-c)/2,(b+c)/2)\).
  Poiché \(c\ge1\), vale \(b-c\le a-1\). La differenza è 1.
- Per \(j=1\), \(8u+6=a^2+b^2+c^2\) con \(a\ge b\ge c\). Il
  residuo 6 modulo 8 non è somma di due residui quadrati, dunque
  \(c\ge1\). Le coordinate
  \((2(a+1),2(a-1),2(b-c),2(b+c))\) hanno somma dei quadrati
  \(8(8u+7)\). Vale \(b-c\le a-1\) e la differenza è 4.

La costruzione è del coordinatore. [Even.lean](Even.lean) contiene sia
il ponte parametrico sia il teorema che applica il risultato di Legendre.

## Provenienza e verifica Lean

[LegendreThreeSquares.lean](LegendreThreeSquares.lean) estrae il
namespace di
[`Erdos1107.erdos_1107.variants.two.R2.H1.lean`](https://github.com/lefttosolve2/open-math-agents/blob/4bba6fc08239377ee713bbaa13cf9d9b544fe532/proofs/Erdos1107.erdos_1107.variants.two.R2.H1.lean)
al commit OMA `4bba6fc08239377ee713bbaa13cf9d9b544fe532`. L'unico
import è `Mathlib`. Sono stati rimossi l'import della riduzione OMA e
il wrapper finale `OMA.solution`. Il codice attribuisce a @R0kett
(Antigravity Neon 5-Agent Team) la riduzione per tutte le naturali e
cita @amurthy04 e @JamesSlash per la prova squarefree di Ankeny basata su
Dirichlet e Minkowski. Le attribuzioni originali e la licenza Apache 2.0
sono incluse.

Il checkout Mathlib esaminato è `0df444a360eaa60ab8c11dca51a86af692955474`.
La ricerca locale ha trovato la prova in OMA. La ricerca di sorgenti
pubbliche ha anche individuato
[il piano FormalCommons](https://github.com/FormalCommons) e
[un controllo limitato a un dominio finito](https://ceccec.psg.bg/millennium-solutions/theorem/lean_demand_legendres_three_square_theorem.html).
L'estratto OMA è stato compilato e verificato direttamente.

Con Lean 4.33.1, `#print axioms` riporta per Legendre e per
`A271775.good_even` solo `propext`, `Classical.choice` e `Quot.sound`.
Per riprodurre, eseguire da WSL `bash check_lean.sh` oppure passare
come primo argomento il percorso a un progetto Lake con la stessa
versione di Mathlib già compilata. L'output è in [lean.log](lean.log).

## Verifica C++

[even.cpp](even.cpp) costruisce e verifica un testimone per ciascuno
dei 500.001 pari in \([0,10^6]\). Controlla la somma, tutte le
disuguaglianze e la quadratura della differenza. Per 0 restituisce
\((0,0,0,0)\) e per 56 restituisce \((6,2,0,4)\).
Il [log](cpp.log) mostra anche i tre rami e due casi con riscalamento.

```bash
g++ -std=c++17 -O3 -Wall -Wextra -Wpedantic even.cpp -o /tmp/a271775-even
/tmp/a271775-even
```

## Dispari

[OddTriangles.lean](OddTriangles.lean) formalizza due criteri con
differenza prescritta.

- Su \(a^2+b^2+c^2=2n\), per \(n\) dispari, c'è un'unica
  coordinata pari. Chiamandola \(a\) e ordinando \(b\ge c\),
  \((a/2,a/2,(b-c)/2,(b+c)/2)\) è un testimone quando \(b\le a+c\).
- Su \(a^2+b^2+c^2=2n-1\), c'è un'unica coordinata dispari. Chiamandola
  \(a\) e ordinando \(b\ge c\), si usa
  \(((a+1)/2,(a-1)/2,(b-c)/2,(b+c)/2)\).
  Un triangolo stretto assicura \(b+1\le a+c\).

L'equidistribuzione di Duke e Schulze-Pillot si applica lungo
\(2n\equiv 2,6\pmod 8\). La regione aperta delle terne che soddisfano
le disuguaglianze strette del triangolo contiene un intorno della
direzione \((1,1,1)\). Quindi tutti i dispari sufficientemente grandi
ammettono una rappresentazione con differenza zero. La soglia
numerica rimane da determinare.
[Duke–Schulze-Pillot, 1990](https://www.math.ucla.edu/~wdduke/preprints/lattice2.pdf) ·
[Rozenshein, appendice A](https://arxiv.org/pdf/1604.00638#page=20)

Un criterio quantitativo usa un solo polinomio omogeneo di grado 10.
Poniamo \(Q=a^2+b^2+c^2\) e
\[
P=a^2b^2c^2\left(Q^2-2(a^4+b^4+c^4)\right).
\]
Per la formula di Erone il fattore tra parentesi è il prodotto
\((a+b+c)(-a+b+c)(a-b+c)(a+b-c)\). Applicandolo ai valori assoluti,
\(P>0\) forza le tre disuguaglianze strette. La media su \(S^2\)
è \(1/1155\). In effetti
\(\mathbb E[a^2b^2c^2]=1/105\) e
\(\mathbb E[a^6b^2c^2]=1/693\), dalla formula dei momenti sferici.
Una somma di \(P\) positiva sulle terne di norma quadrata \(M\)
certifica quindi un testimone per \(M=2n\) oppure \(M=2n-1\).
La decomposizione armonica di \(P\) ha grado al più 10, con termine
costante sferico \(1/1155\). La stima del Lemma 2 di Duke e
Schulze-Pillot, applicata ai termini non costanti, dà
\[
M^{-5}\sum_{a^2+b^2+c^2=M}P(a,b,c)
=\frac{r_3(M)}{1155}+O_\epsilon(M^{1/2-1/28+\epsilon}).
\]

Per un possibile limite effettivo si possono accoppiare le due sfere.
I discriminanti fondamentali delle loro parti squarefree sono distinti:
quello per \(2n\) ha valutazione 2-adica 3, quello per \(2n-1\) ha
valutazione 2. L'eccezione unica ammessa da Tatuzawa non può quindi
escludere entrambe le norme. La formula dei numeri di classe fornisce
un termine principale inferiore in almeno una sfera. Resta da
estrarre e valutare una costante numerica per l'errore dei termini
armonici prima di poter chiudere l'intervallo residuo.
[Formula e stima di Tatuzawa, §3 e §5](https://hexagonmath.org/pdf/2611.00617v1)

[odd_small_gaps.cpp](odd_small_gaps.cpp) ha esaminato tutti i
5.000.000 dispari fino a \(10^7\). I soli senza differenza zero
nell'intervallo sono
\(5,15,29,53,65,149,155,221,231,239,371\).
Hanno tutti differenza uno. Il programma costruisce una tabella con
il minimo \(z\) di ciascuna somma \(z^2+w^2\) con \(z\le w\) e prova
tutti i possibili \(y\) a differenza fissata.
[Log dispari](odd_small_gaps.log).
