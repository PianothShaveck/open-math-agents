import FourthPrime

namespace DivisorDecimalScreen

open OMA.S_oeis_a276465 Finset

structure FourPrimeState where
  p : ℕ
  q : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  x : ℕ
  deriving DecidableEq, Repr

namespace FourPrimeState

def cap (width prime value : ℕ) : ℕ :=
  min value (Nat.log prime (10 ^ width - 1))

def visible (width q : ℕ) : ℕ :=
  if q < 10 ^ width then q else 0

def words (width : ℕ) (s : FourPrimeState) : Finset ℕ :=
  (((((range (s.a+1) ×ˢ range (s.b+1)) ×ˢ range (s.c+1)) ×ˢ range (s.d+1)).image
    (fun (((i,j),k),m) => 3^i * 7^j * s.p^k * s.q^m))).filter (· < 10^width)

def parent (width : ℕ) (s : FourPrimeState) : FourPrimeState :=
  ⟨s.p, visible width s.q, cap width 3 s.a, cap width 7 s.b, cap width s.p s.c,
    if s.q < 10 ^ width then cap width s.q s.d else 0, s.x / 10⟩

def valid (width : ℕ) (s : FourPrimeState) : Prop :=
  s.p.Prime ∧ 11 ≤ s.p ∧ s.p < 1000 ∧
  (s.q = 0 ∧ s.d = 0 ∨ s.q.Prime ∧ s.p < s.q ∧ s.q < 10^width ∧ 1 ≤ s.d) ∧
  2 ≤ s.a ∧ 1 ≤ s.b ∧ 1 ≤ s.c ∧
  s.a ≤ Nat.log 3 (10^width-1) ∧ s.b ≤ Nat.log 7 (10^width-1) ∧
  s.c ≤ Nat.log s.p (10^width-1) ∧ s.d ≤ Nat.log s.q (10^width-1) ∧
  9 * 10^(width-1) ≤ s.x ∧ s.x < 10^width

def project (width p q a b c d x : ℕ) : FourPrimeState :=
  ⟨p, visible width q, cap width 3 a, cap width 7 b, cap width p c,
    if q < 10^width then cap width q d else 0, x⟩

private theorem parent_project (width p q a b c d x : ℕ) :
    (project (width+1) p q a b c d x).parent width =
      project width p q a b c d (x/10) := by
  have hpow : (10 : ℕ)^width ≤ 10^(width+1) :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have caps (r e : ℕ) : cap width r (cap (width+1) r e) = cap width r e := by
    unfold cap
    rw [min_assoc, min_eq_right (Nat.log_mono_right (by omega))]
  have cap_zero : cap width 0 0 = 0 := by simp [cap]
  by_cases hq : q < 10^width
  · have hq' := hq.trans_le hpow
    simp [project, parent, visible, hq, hq', caps]
  · by_cases hq' : q < 10^(width+1)
    · simp [project, parent, visible, hq, hq', caps]
    · simp [project, parent, visible, hq, hq', caps, cap_zero]

private theorem valid_project {width p q a b c d x : ℕ}
    (hw : 3 ≤ width) (hp : p.Prime) (hq : q.Prime)
    (h11 : 11 ≤ p) (hpq : p < q) (hp1000 : p < 1000)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hlo : 9 * 10^(width-1) ≤ x) (hhi : x < 10^width) :
    (project width p q a b c d x).valid width := by
  have hM : 1000 ≤ (10 : ℕ)^width := Nat.pow_le_pow_right (by decide : 0 < (10 : ℕ)) hw
  unfold valid project
  dsimp only
  refine ⟨hp, h11, hp1000, ?_, ?_, ?_, ?_, min_le_right _ _, min_le_right _ _,
    min_le_right _ _, ?_, hlo, hhi⟩
  · by_cases hsmall : q < 10^width
    · have hcap : 1 ≤ cap width q d :=
        le_min hd (Nat.le_log_of_pow_le hq.one_lt (by simp; omega))
      exact Or.inr ⟨by simpa [visible, hsmall] using hq,
        by simpa [visible, hsmall] using hpq, by simp [visible, hsmall],
        by simpa [hsmall] using hcap⟩
    · exact Or.inl ⟨by simp [visible, hsmall], by simp [hsmall]⟩
  · exact le_min ha (Nat.le_log_of_pow_le (by decide) (by norm_num; omega))
  · exact le_min hb (Nat.le_log_of_pow_le (by decide) (by norm_num; omega))
  · exact le_min hc (Nat.le_log_of_pow_le hp.one_lt (by simp; omega))
  · by_cases hsmall : q < 10^width
    · simp [visible, hsmall, cap]
    · simp [hsmall]

private theorem component_le {i j k m p q : ℕ} (hp : 0 < p) (hq : 0 < q) :
    3^i ≤ 3^i * 7^j * p^k * q^m ∧
    7^j ≤ 3^i * 7^j * p^k * q^m ∧
    p^k ≤ 3^i * 7^j * p^k * q^m ∧
    q^m ≤ 3^i * 7^j * p^k * q^m := by
  have hpos : 0 < 3^i * 7^j * p^k * q^m := by positivity
  exact ⟨Nat.le_of_dvd hpos (((dvd_mul_right _ _).trans (dvd_mul_right _ _)).trans (dvd_mul_right _ _)),
    Nat.le_of_dvd hpos (((dvd_mul_left _ _).trans (dvd_mul_right _ _)).trans (dvd_mul_right _ _)),
    Nat.le_of_dvd hpos ((dvd_mul_left _ _).trans (dvd_mul_right _ _)),
    Nat.le_of_dvd hpos (dvd_mul_left _ _)⟩

private theorem words_project {width p q a b c d x r : ℕ} (hp : p.Prime) (hq : q.Prime) :
    r ∈ (project width p q a b c d x).words width ↔
      0 < r ∧ r < 10^width ∧ r ∣ 3^a * 7^b * p^c * q^d := by
  unfold words project
  simp only [mem_filter, mem_image, mem_product, mem_range, Nat.lt_succ_iff]
  constructor
  · rintro ⟨⟨⟨⟨⟨i,j⟩,k⟩,m⟩, ⟨⟨⟨hi,hj⟩,hk⟩,hm⟩, rfl⟩, hr⟩
    have hbase : 3^i * 7^j * p^k ∣ 3^a * 7^b * p^c :=
      Nat.mul_dvd_mul (Nat.mul_dvd_mul (pow_dvd_pow _ (hi.trans (min_le_left _ _)))
        (pow_dvd_pow _ (hj.trans (min_le_left _ _)))) (pow_dvd_pow _ (hk.trans (min_le_left _ _)))
    by_cases hsmall : q < 10^width
    · simp only [visible, if_pos hsmall] at hm hr ⊢
      exact ⟨by have := hp.pos; have := hq.pos; positivity, hr,
        Nat.mul_dvd_mul hbase (pow_dvd_pow _ (hm.trans (min_le_left _ _)))⟩
    · have hzero : m = 0 := by simpa [hsmall] using hm
      subst m
      simp only [pow_zero, mul_one] at hr ⊢
      exact ⟨by have := hp.pos; positivity, hr, hbase.trans (dvd_mul_right _ _)⟩
  · rintro ⟨_, hr, hdvd⟩
    obtain ⟨s,t,hs,ht,rfl⟩ := Nat.dvd_mul.mp hdvd
    obtain ⟨u,v,hu,hv,rfl⟩ := Nat.dvd_mul.mp hs
    obtain ⟨f,g,hf,hg,rfl⟩ := Nat.dvd_mul.mp hu
    obtain ⟨i,hi,rfl⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp hf
    obtain ⟨j,hj,rfl⟩ := (Nat.dvd_prime_pow Nat.prime_seven).mp hg
    obtain ⟨k,hk,rfl⟩ := (Nat.dvd_prime_pow hp).mp hv
    obtain ⟨m,hm,rfl⟩ := (Nat.dvd_prime_pow hq).mp ht
    obtain ⟨li,lj,lk,lm⟩ := component_le (i := i) (j := j) (k := k) (m := m) hp.pos hq.pos
    have ci : i ≤ cap width 3 a :=
      le_min hi (Nat.le_log_of_pow_le (by decide) (li.trans (by omega)))
    have cj : j ≤ cap width 7 b :=
      le_min hj (Nat.le_log_of_pow_le (by decide) (lj.trans (by omega)))
    have ck : k ≤ cap width p c :=
      le_min hk (Nat.le_log_of_pow_le hp.one_lt (lk.trans (by omega)))
    by_cases hsmall : q < 10^width
    · have cm : m ≤ cap width q d :=
        le_min hm (Nat.le_log_of_pow_le hq.one_lt (lm.trans (by omega)))
      exact ⟨⟨(((i,j),k),m), ⟨⟨⟨ci,cj⟩,ck⟩, by simpa [hsmall]⟩,
        by simp [visible, hsmall]⟩, hr⟩
    · have hmzero : m = 0 := by
        by_contra! hne
        have hle := Nat.pow_le_pow_right hq.pos (show 1 ≤ m by omega)
        rw [pow_one] at hle
        omega
      exact ⟨⟨(((i,j),k),0), ⟨⟨⟨ci,cj⟩,ck⟩, Nat.zero_le _⟩,
        by simp [hmzero]⟩, hr⟩

end FourPrimeState

/-- Local arithmetic obligations for a finite collection of accepted prefixes. -/
structure FourPrimeCoverage (accepts : ℕ → FourPrimeState → Prop) : Prop where
  start : ∀ s, s.valid 3 → window 3 s.x (s.words 3) = 0 → accepts 3 s
  step : ∀ w s, 3 ≤ w → w < 13 → s.valid (w+1) →
    accepts w (s.parent w) → window (w+1) s.x (s.words (w+1)) = 0 → accepts (w+1) s
  short : ∀ w s, 3 ≤ w → w < 13 → accepts w s → s.q ≠ 0 →
    s.x ≠ 3^s.a * 7^s.b * s.p^s.c * s.q^s.d
  empty : ∀ s, ¬ accepts 13 s

/-- A prefix cover with no terminal inputs excludes the indicated support at every length. -/
theorem four_prime_excluded_of_coverage {accepts : ℕ → FourPrimeState → Prop}
    (coverage : FourPrimeCoverage accepts) {p q a b c d : ℕ}
    (hp : p.Prime) (hq : q.Prime) (h11 : 11 ≤ p) (hpq : p < q) (hp1000 : p < 1000)
    (ha : 2 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    {n : ℕ} (hn : n = 3^a * 7^b * p^c * q^d) (cop : n.Coprime 10) :
    ¬ ∃ z : ℤ, S n = z := by
  intro h
  have hnpos : 0 < n := by rw [hn]; have := hp.pos; have := hq.pos; positivity
  let l := Nat.log 10 n
  have hlo : 10^l ≤ n := Nat.pow_log_le_self _ hnpos.ne'
  have hhi : n < 10^(l+1) := Nat.lt_pow_succ_log_self (by decide) _
  have hlead := (leading_nine_and_dvd_63 hlo hhi cop h).1
  have hl : 3 ≤ l+1 := by
    have hdvd : 63*p ∣ n := by
      rw [hn, show 63 = 3^2*7^1 by decide]
      exact (Nat.mul_dvd_mul (Nat.mul_dvd_mul (pow_dvd_pow _ ha) (pow_dvd_pow _ hb))
        (by simpa using pow_dvd_pow p hc)).trans (dvd_mul_right _ _)
    have hlarge := Nat.le_of_dvd hnpos hdvd
    have h100 : 10^2 ≤ n := by norm_num; omega
    exact Nat.succ_le_succ (Nat.le_log_of_pow_le (by decide) h100)
  let x (w : ℕ) := n / 10^(l+1-w)
  let state (w : ℕ) := FourPrimeState.project w p q a b c d (x w)
  have admissible (w : ℕ) (hw : 3 ≤ w) (hwl : w ≤ l+1) :
      (state w).valid w ∧ window w (state w).x ((state w).words w) = 0 := by
    have hpos : 0 < (10 : ℕ)^(l+1-w) := by positivity
    have hlow : 9 * 10^(w-1) ≤ x w := by
      apply (Nat.le_div_iff_mul_le hpos).mpr
      rw [mul_assoc, ← pow_add, show w-1+(l+1-w) = l by omega]
      exact hlead
    have he : l+1-w+w = l+1 := by omega
    have hxhi : x w < 10^w := by
      apply (Nat.div_lt_iff_lt_mul hpos).mpr
      rwa [← pow_add, Nat.add_comm w, he]
    refine ⟨FourPrimeState.valid_project hw hp hq h11 hpq hp1000 ha hb hc hd hlow hxhi, ?_⟩
    apply window_zero (k := l+1-w) hnpos cop (by rwa [he]) h
    intro r
    rw [show (state w).words w = (FourPrimeState.project w p q a b c d (x w)).words w by rfl,
      FourPrimeState.words_project hp hq, ← hn]
  have lift (w : ℕ) (hw : w+1 ≤ l+1) : (state (w+1)).parent w = state w := by
    unfold state
    rw [FourPrimeState.parent_project]
    congr 1
    dsimp [x]
    rw [Nat.div_div_eq_div_mul, ← pow_succ, show l+1-(w+1)+1 = l+1-w by omega]
  have acc (i : ℕ) (hi : 3+i ≤ l+1) (hi' : 3+i ≤ 13) : accepts (3+i) (state (3+i)) := by
    induction i with
    | zero =>
      exact coverage.start _ (admissible 3 (by decide) hi).1 (admissible 3 (by decide) hi).2
    | succ i ih =>
      change accepts (3+i+1) (state (3+i+1))
      have ha' := admissible (3+i+1) (by omega) (by omega)
      exact coverage.step (3+i) _ (by omega) (by omega) ha'.1
        (by rw [lift (3+i) (by omega)]; exact ih (by omega) (by omega)) ha'.2
  by_cases hlong : 13 ≤ l+1
  · exact coverage.empty _ (acc 10 hlong (by decide))
  · have accepted : accepts (l+1) (state (l+1)) := by
      have hw : 3 + (l+1-3) = l+1 := by omega
      simpa only [hw] using acc (l+1-3) (by omega) (by omega)
    obtain ⟨la,lb,lc,ld⟩ := FourPrimeState.component_le
      (i := a) (j := b) (k := c) (m := d) hp.pos hq.pos
    rw [← hn] at la lb lc ld
    have qsmall : q < 10^(l+1) := by
      have hle := Nat.pow_le_pow_right hq.pos hd
      rw [pow_one] at hle
      omega
    have cap (r e : ℕ) (hr : 1 < r) (hle : r^e ≤ n) : FourPrimeState.cap (l+1) r e = e :=
      min_eq_left (Nat.le_log_of_pow_le hr (hle.trans (by omega)))
    have eq : state (l+1) = ⟨p,q,a,b,c,d,n⟩ := by
      simp [state, x, FourPrimeState.project, FourPrimeState.visible, qsmall,
        cap 3 a (by decide) la, cap 7 b (by decide) lb, cap p c hp.one_lt lc,
        cap q d hq.one_lt ld]
    rw [eq] at accepted
    exact coverage.short (l+1) _ hl (by omega) accepted hq.ne_zero hn

/-- The coverage certificate rules out precisely four distinct prime factors. -/
theorem four_prime_card_ne_four_of_coverage {accepts : ℕ → FourPrimeState → Prop}
    (coverage : FourPrimeCoverage accepts) {n : ℕ} (hn : 0 < n) (cop : n.Coprime 10)
    (h : ∃ z : ℤ, S n = z) : n.primeFactors.card ≠ 4 := by
  intro card
  have d63 := (leading_nine_and_dvd_63 (k := Nat.log 10 n)
    (Nat.pow_log_le_self _ hn.ne') (Nat.lt_pow_succ_log_self (by decide) _) cop h).2
  have ha : 2 ≤ n.factorization 3 :=
    (Nat.prime_three.pow_dvd_iff_le_factorization hn.ne').mp ((by decide : 3^2 ∣ 63).trans d63)
  have m3 : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr
    ⟨Nat.prime_three, (by decide : 3 ∣ 63).trans d63, hn.ne'⟩
  have m7 : 7 ∈ n.primeFactors := Nat.mem_primeFactors.mpr
    ⟨Nat.prime_seven, (by decide : 7 ∣ 63).trans d63, hn.ne'⟩
  have m7' : 7 ∈ n.primeFactors.erase 3 := mem_erase.mpr ⟨by decide, m7⟩
  let extra := (n.primeFactors.erase 3).erase 7
  have hextra : extra.card = 2 := by
    simp [extra, card_erase_of_mem m7', card_erase_of_mem m3, card]
  obtain ⟨r,s,hrs,heq⟩ := card_eq_two.mp hextra
  have ordered (p q : ℕ) (hpq : p < q) (he : extra = {p,q}) : False := by
    have mp : p ∈ extra := by simp [he]
    have mq : q ∈ extra := by simp [he]
    obtain ⟨p7, p3, mpn⟩ := by simpa only [extra, mem_erase, and_assoc] using mp
    obtain ⟨q7, q3, mqn⟩ := by simpa only [extra, mem_erase, and_assoc] using mq
    obtain ⟨hp, pd, _⟩ := Nat.mem_primeFactors.mp mpn
    obtain ⟨hq, qd, _⟩ := Nat.mem_primeFactors.mp mqn
    have p11 : 11 ≤ p := by
      by_contra! hsmall
      have check : ∀ t : Fin 11, t.val.Prime → t.val.Coprime 10 → t.val = 3 ∨ t.val = 7 :=
        by decide
      exact (check ⟨p,hsmall⟩ hp (cop.of_dvd_left pd)).elim p3 p7
    have p1000 : p < 1000 := by
      obtain ⟨t, ht, ht1000, td, t3, t7⟩ := third_prime_lt_1000 hn cop h
      have mt : t ∈ extra := by
        exact mem_erase.mpr ⟨t7, mem_erase.mpr ⟨t3, Nat.mem_primeFactors.mpr ⟨ht,td,hn.ne'⟩⟩⟩
      rw [he] at mt
      simp only [mem_insert, mem_singleton] at mt
      omega
    have support : n.primeFactors = {3,7,p,q} := by
      rw [← he]
      exact ((congrArg (insert 3) (insert_erase m7')).trans (insert_erase m3)).symm
    have form : n = 3^n.factorization 3 * 7^n.factorization 7 *
        p^n.factorization p * q^n.factorization q := calc
      _ = ∏ t ∈ n.primeFactors, t ^ n.factorization t :=
        Nat.prod_primeFactors_pow_factorization hn.ne'
      _ = _ := by
        rw [support]
        simp [Finset.prod_insert, p3.symm, p7.symm, q3.symm, q7.symm, hpq.ne, mul_assoc]
    exact four_prime_excluded_of_coverage coverage hp hq p11 hpq p1000 ha
      ((Nat.prime_seven.dvd_iff_one_le_factorization hn.ne').mp ((by decide : 7 ∣ 63).trans d63))
      ((hp.dvd_iff_one_le_factorization hn.ne').mp pd)
      ((hq.dvd_iff_one_le_factorization hn.ne').mp qd) form cop h
  rcases lt_or_gt_of_ne hrs with hlt | hgt
  · exact ordered r s hlt heq
  · exact ordered s r hgt (heq.trans (pair_comm r s))

end DivisorDecimalScreen
