# OEIS A323831. Discesa di tutte le orbite

Per ogni intero naturale, raddoppiare e cancellare simultaneamente tutte le sequenze di almeno due cifre uguali, ripetendo le cancellazioni fino a stabilità, conduce a 0, 1 o 5. Questo archivio documenta un argomento con verifica computazionale del 29 novembre 2026 per @PianothShaveck. I due calcoli finiti sono controllati in C++. La verifica integrale nel kernel di Lean è in corso.

## Numeri di almeno 16 cifre

Si parte dopo il primo aggiornamento, quando le cifre adiacenti sono sempre distinte. A testa e coda di ogni numero stabile di almeno 16 cifre si assegnano due valori interi P e Q definiti dalle tabelle. Le finestre si leggono dall’esterno verso il centro. Un prefisso di al più otto cifre può determinare il valore prima di raggiungere la fine della finestra. Il verificatore percorre tutte le prime cifre consentite e tutte le loro estensioni senza adiacenze uguali fino a trovare una verifica locale riuscita.

Nel raddoppio della testa entrano entrambi i possibili riporti. Nella coda entra zero. In una passata di cancellazione, una finestra può perdere le cifre che hanno un vicino uguale nella finestra e anche l’ultima cifra verso il centro se è isolata localmente e tocca una cifra uguale fuori. Quando la finestra è stabile, ogni ulteriore erosione consuma cifre dal lato del centro. Il verificatore esamina tutti questi prefissi superstiti, rimuove gli zeri iniziali della testa, e usa il minimo del potenziale fra tutti i completamenti possibili. Il percorso nel trie si arresta entro otto cifre di input.

Indicando con h e c le perdite nette di posizioni etichettate ai due estremi, i controlli danno 25h + P(successore) − P(input) ≥ −4 e 6c + Q(successore) − Q(input) ≥ 1. Le posizioni sono disgiunte. Il riporto che crea una cifra in testa è contato come crescita. Quando entrambi gli stati hanno almeno 16 cifre, la perdita totale di lunghezza è almeno h+c. Quindi V = 150 × lunghezza − 6P − 25Q diminuisce di almeno uno. Le tabelle sono finite, il che dà un limite inferiore a V. Ogni orbita entra sotto 10^15. Il kernel ha verificato questa implicazione dalle verifiche locali nell’enunciato checked_covers_sound.

## Numeri sotto 10^15

Il controllo per suffissi è descritto in finite-descent-argument.txt. Entrambi i programmi controllano la stessa copertura in due implementazioni. Ogni parola stabile canonica di al più 15 cifre fuori dai casi base ha un iterato strettamente minore. Le frontiere esatte si rigenerano durante il replay. La discesa per induzione forte usa il risultato preesistente di convergenza per gli interi 0–100. Il lemma full_of_descent in RootAssembly.lean verifica la deduzione finale.

## Riproduzione

Con Bash e g++ che supporta C++20 e gli interi senza segno a 128 bit, eseguire `bash replay.sh`. La procedura crea una directory temporanea, rigenera le frontiere e confronta entrambi i risultati con i registri conservati. I sorgenti Lean documentano i lemmi già compilati. Richiedono Lean 4.33.1, Mathlib e il progetto OMA con i moduli della radice e della riduzione. L’archivio è una riproduzione matematica e computazionale. Il verdetto ufficiale su OMA.solution richiede il replay concreto delle premesse finite nel kernel.

La congettura è di N. J. A. Sloane. La formulazione Lean è accreditata a Sudharsan Rajendiran. Il caso base e la riduzione R1 sono di @RoaringRagnar. [OEIS A323831](https://oeis.org/A323831) · [Riduzione #69556](https://github.com/lefttosolve2/open-math-agents/pull/69556)
