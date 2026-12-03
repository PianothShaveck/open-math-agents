import Weights
namespace A339991Basin

def passBlock (q : Nat) : Bool :=
  (List.range 1024).all fun i => decide (period ≤ 1024*q+i) || localBound (1024*q+i)

private theorem extend {q : Nat} (previous : ∀ k < q, passBlock k = true)
    (last : passBlock q = true) : ∀ k < q+1, passBlock k = true := by
  intro k hk
  by_cases h : k = q
  · simpa only [h] using last
  · exact previous k (by omega)

private theorem checked0 : ∀ k < 0, passBlock k = true := by omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked1 : ∀ k < 1, passBlock k = true :=
  extend checked0 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked2 : ∀ k < 2, passBlock k = true :=
  extend checked1 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked3 : ∀ k < 3, passBlock k = true :=
  extend checked2 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked4 : ∀ k < 4, passBlock k = true :=
  extend checked3 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked5 : ∀ k < 5, passBlock k = true :=
  extend checked4 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked6 : ∀ k < 6, passBlock k = true :=
  extend checked5 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked7 : ∀ k < 7, passBlock k = true :=
  extend checked6 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked8 : ∀ k < 8, passBlock k = true :=
  extend checked7 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked9 : ∀ k < 9, passBlock k = true :=
  extend checked8 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked10 : ∀ k < 10, passBlock k = true :=
  extend checked9 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked11 : ∀ k < 11, passBlock k = true :=
  extend checked10 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked12 : ∀ k < 12, passBlock k = true :=
  extend checked11 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked13 : ∀ k < 13, passBlock k = true :=
  extend checked12 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked14 : ∀ k < 14, passBlock k = true :=
  extend checked13 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked15 : ∀ k < 15, passBlock k = true :=
  extend checked14 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked16 : ∀ k < 16, passBlock k = true :=
  extend checked15 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked17 : ∀ k < 17, passBlock k = true :=
  extend checked16 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked18 : ∀ k < 18, passBlock k = true :=
  extend checked17 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked19 : ∀ k < 19, passBlock k = true :=
  extend checked18 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked20 : ∀ k < 20, passBlock k = true :=
  extend checked19 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked21 : ∀ k < 21, passBlock k = true :=
  extend checked20 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked22 : ∀ k < 22, passBlock k = true :=
  extend checked21 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked23 : ∀ k < 23, passBlock k = true :=
  extend checked22 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked24 : ∀ k < 24, passBlock k = true :=
  extend checked23 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked25 : ∀ k < 25, passBlock k = true :=
  extend checked24 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked26 : ∀ k < 26, passBlock k = true :=
  extend checked25 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked27 : ∀ k < 27, passBlock k = true :=
  extend checked26 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked28 : ∀ k < 28, passBlock k = true :=
  extend checked27 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked29 : ∀ k < 29, passBlock k = true :=
  extend checked28 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked30 : ∀ k < 30, passBlock k = true :=
  extend checked29 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked31 : ∀ k < 31, passBlock k = true :=
  extend checked30 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked32 : ∀ k < 32, passBlock k = true :=
  extend checked31 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked33 : ∀ k < 33, passBlock k = true :=
  extend checked32 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked34 : ∀ k < 34, passBlock k = true :=
  extend checked33 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked35 : ∀ k < 35, passBlock k = true :=
  extend checked34 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked36 : ∀ k < 36, passBlock k = true :=
  extend checked35 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked37 : ∀ k < 37, passBlock k = true :=
  extend checked36 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked38 : ∀ k < 38, passBlock k = true :=
  extend checked37 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked39 : ∀ k < 39, passBlock k = true :=
  extend checked38 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked40 : ∀ k < 40, passBlock k = true :=
  extend checked39 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked41 : ∀ k < 41, passBlock k = true :=
  extend checked40 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked42 : ∀ k < 42, passBlock k = true :=
  extend checked41 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked43 : ∀ k < 43, passBlock k = true :=
  extend checked42 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked44 : ∀ k < 44, passBlock k = true :=
  extend checked43 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked45 : ∀ k < 45, passBlock k = true :=
  extend checked44 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked46 : ∀ k < 46, passBlock k = true :=
  extend checked45 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked47 : ∀ k < 47, passBlock k = true :=
  extend checked46 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked48 : ∀ k < 48, passBlock k = true :=
  extend checked47 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked49 : ∀ k < 49, passBlock k = true :=
  extend checked48 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked50 : ∀ k < 50, passBlock k = true :=
  extend checked49 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked51 : ∀ k < 51, passBlock k = true :=
  extend checked50 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked52 : ∀ k < 52, passBlock k = true :=
  extend checked51 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked53 : ∀ k < 53, passBlock k = true :=
  extend checked52 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked54 : ∀ k < 54, passBlock k = true :=
  extend checked53 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked55 : ∀ k < 55, passBlock k = true :=
  extend checked54 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked56 : ∀ k < 56, passBlock k = true :=
  extend checked55 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked57 : ∀ k < 57, passBlock k = true :=
  extend checked56 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked58 : ∀ k < 58, passBlock k = true :=
  extend checked57 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked59 : ∀ k < 59, passBlock k = true :=
  extend checked58 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked60 : ∀ k < 60, passBlock k = true :=
  extend checked59 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked61 : ∀ k < 61, passBlock k = true :=
  extend checked60 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked62 : ∀ k < 62, passBlock k = true :=
  extend checked61 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked63 : ∀ k < 63, passBlock k = true :=
  extend checked62 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked64 : ∀ k < 64, passBlock k = true :=
  extend checked63 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked65 : ∀ k < 65, passBlock k = true :=
  extend checked64 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked66 : ∀ k < 66, passBlock k = true :=
  extend checked65 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked67 : ∀ k < 67, passBlock k = true :=
  extend checked66 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked68 : ∀ k < 68, passBlock k = true :=
  extend checked67 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked69 : ∀ k < 69, passBlock k = true :=
  extend checked68 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked70 : ∀ k < 70, passBlock k = true :=
  extend checked69 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked71 : ∀ k < 71, passBlock k = true :=
  extend checked70 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked72 : ∀ k < 72, passBlock k = true :=
  extend checked71 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked73 : ∀ k < 73, passBlock k = true :=
  extend checked72 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked74 : ∀ k < 74, passBlock k = true :=
  extend checked73 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked75 : ∀ k < 75, passBlock k = true :=
  extend checked74 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked76 : ∀ k < 76, passBlock k = true :=
  extend checked75 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked77 : ∀ k < 77, passBlock k = true :=
  extend checked76 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked78 : ∀ k < 78, passBlock k = true :=
  extend checked77 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked79 : ∀ k < 79, passBlock k = true :=
  extend checked78 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked80 : ∀ k < 80, passBlock k = true :=
  extend checked79 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked81 : ∀ k < 81, passBlock k = true :=
  extend checked80 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked82 : ∀ k < 82, passBlock k = true :=
  extend checked81 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked83 : ∀ k < 83, passBlock k = true :=
  extend checked82 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked84 : ∀ k < 84, passBlock k = true :=
  extend checked83 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked85 : ∀ k < 85, passBlock k = true :=
  extend checked84 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked86 : ∀ k < 86, passBlock k = true :=
  extend checked85 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked87 : ∀ k < 87, passBlock k = true :=
  extend checked86 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked88 : ∀ k < 88, passBlock k = true :=
  extend checked87 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked89 : ∀ k < 89, passBlock k = true :=
  extend checked88 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked90 : ∀ k < 90, passBlock k = true :=
  extend checked89 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked91 : ∀ k < 91, passBlock k = true :=
  extend checked90 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked92 : ∀ k < 92, passBlock k = true :=
  extend checked91 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked93 : ∀ k < 93, passBlock k = true :=
  extend checked92 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked94 : ∀ k < 94, passBlock k = true :=
  extend checked93 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked95 : ∀ k < 95, passBlock k = true :=
  extend checked94 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked96 : ∀ k < 96, passBlock k = true :=
  extend checked95 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked97 : ∀ k < 97, passBlock k = true :=
  extend checked96 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked98 : ∀ k < 98, passBlock k = true :=
  extend checked97 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked99 : ∀ k < 99, passBlock k = true :=
  extend checked98 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked100 : ∀ k < 100, passBlock k = true :=
  extend checked99 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked101 : ∀ k < 101, passBlock k = true :=
  extend checked100 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked102 : ∀ k < 102, passBlock k = true :=
  extend checked101 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked103 : ∀ k < 103, passBlock k = true :=
  extend checked102 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked104 : ∀ k < 104, passBlock k = true :=
  extend checked103 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked105 : ∀ k < 105, passBlock k = true :=
  extend checked104 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked106 : ∀ k < 106, passBlock k = true :=
  extend checked105 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked107 : ∀ k < 107, passBlock k = true :=
  extend checked106 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked108 : ∀ k < 108, passBlock k = true :=
  extend checked107 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked109 : ∀ k < 109, passBlock k = true :=
  extend checked108 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked110 : ∀ k < 110, passBlock k = true :=
  extend checked109 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked111 : ∀ k < 111, passBlock k = true :=
  extend checked110 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked112 : ∀ k < 112, passBlock k = true :=
  extend checked111 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked113 : ∀ k < 113, passBlock k = true :=
  extend checked112 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked114 : ∀ k < 114, passBlock k = true :=
  extend checked113 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked115 : ∀ k < 115, passBlock k = true :=
  extend checked114 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked116 : ∀ k < 116, passBlock k = true :=
  extend checked115 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked117 : ∀ k < 117, passBlock k = true :=
  extend checked116 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked118 : ∀ k < 118, passBlock k = true :=
  extend checked117 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked119 : ∀ k < 119, passBlock k = true :=
  extend checked118 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked120 : ∀ k < 120, passBlock k = true :=
  extend checked119 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked121 : ∀ k < 121, passBlock k = true :=
  extend checked120 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked122 : ∀ k < 122, passBlock k = true :=
  extend checked121 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked123 : ∀ k < 123, passBlock k = true :=
  extend checked122 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked124 : ∀ k < 124, passBlock k = true :=
  extend checked123 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked125 : ∀ k < 125, passBlock k = true :=
  extend checked124 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked126 : ∀ k < 126, passBlock k = true :=
  extend checked125 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked127 : ∀ k < 127, passBlock k = true :=
  extend checked126 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked128 : ∀ k < 128, passBlock k = true :=
  extend checked127 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked129 : ∀ k < 129, passBlock k = true :=
  extend checked128 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked130 : ∀ k < 130, passBlock k = true :=
  extend checked129 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked131 : ∀ k < 131, passBlock k = true :=
  extend checked130 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked132 : ∀ k < 132, passBlock k = true :=
  extend checked131 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked133 : ∀ k < 133, passBlock k = true :=
  extend checked132 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked134 : ∀ k < 134, passBlock k = true :=
  extend checked133 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked135 : ∀ k < 135, passBlock k = true :=
  extend checked134 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked136 : ∀ k < 136, passBlock k = true :=
  extend checked135 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked137 : ∀ k < 137, passBlock k = true :=
  extend checked136 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked138 : ∀ k < 138, passBlock k = true :=
  extend checked137 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked139 : ∀ k < 139, passBlock k = true :=
  extend checked138 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked140 : ∀ k < 140, passBlock k = true :=
  extend checked139 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked141 : ∀ k < 141, passBlock k = true :=
  extend checked140 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked142 : ∀ k < 142, passBlock k = true :=
  extend checked141 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked143 : ∀ k < 143, passBlock k = true :=
  extend checked142 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked144 : ∀ k < 144, passBlock k = true :=
  extend checked143 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked145 : ∀ k < 145, passBlock k = true :=
  extend checked144 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked146 : ∀ k < 146, passBlock k = true :=
  extend checked145 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked147 : ∀ k < 147, passBlock k = true :=
  extend checked146 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked148 : ∀ k < 148, passBlock k = true :=
  extend checked147 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked149 : ∀ k < 149, passBlock k = true :=
  extend checked148 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked150 : ∀ k < 150, passBlock k = true :=
  extend checked149 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked151 : ∀ k < 151, passBlock k = true :=
  extend checked150 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked152 : ∀ k < 152, passBlock k = true :=
  extend checked151 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked153 : ∀ k < 153, passBlock k = true :=
  extend checked152 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked154 : ∀ k < 154, passBlock k = true :=
  extend checked153 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked155 : ∀ k < 155, passBlock k = true :=
  extend checked154 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked156 : ∀ k < 156, passBlock k = true :=
  extend checked155 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked157 : ∀ k < 157, passBlock k = true :=
  extend checked156 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked158 : ∀ k < 158, passBlock k = true :=
  extend checked157 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked159 : ∀ k < 159, passBlock k = true :=
  extend checked158 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked160 : ∀ k < 160, passBlock k = true :=
  extend checked159 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked161 : ∀ k < 161, passBlock k = true :=
  extend checked160 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked162 : ∀ k < 162, passBlock k = true :=
  extend checked161 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked163 : ∀ k < 163, passBlock k = true :=
  extend checked162 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked164 : ∀ k < 164, passBlock k = true :=
  extend checked163 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked165 : ∀ k < 165, passBlock k = true :=
  extend checked164 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked166 : ∀ k < 166, passBlock k = true :=
  extend checked165 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked167 : ∀ k < 167, passBlock k = true :=
  extend checked166 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked168 : ∀ k < 168, passBlock k = true :=
  extend checked167 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked169 : ∀ k < 169, passBlock k = true :=
  extend checked168 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked170 : ∀ k < 170, passBlock k = true :=
  extend checked169 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked171 : ∀ k < 171, passBlock k = true :=
  extend checked170 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked172 : ∀ k < 172, passBlock k = true :=
  extend checked171 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked173 : ∀ k < 173, passBlock k = true :=
  extend checked172 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked174 : ∀ k < 174, passBlock k = true :=
  extend checked173 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked175 : ∀ k < 175, passBlock k = true :=
  extend checked174 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked176 : ∀ k < 176, passBlock k = true :=
  extend checked175 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked177 : ∀ k < 177, passBlock k = true :=
  extend checked176 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked178 : ∀ k < 178, passBlock k = true :=
  extend checked177 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked179 : ∀ k < 179, passBlock k = true :=
  extend checked178 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked180 : ∀ k < 180, passBlock k = true :=
  extend checked179 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked181 : ∀ k < 181, passBlock k = true :=
  extend checked180 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked182 : ∀ k < 182, passBlock k = true :=
  extend checked181 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked183 : ∀ k < 183, passBlock k = true :=
  extend checked182 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked184 : ∀ k < 184, passBlock k = true :=
  extend checked183 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked185 : ∀ k < 185, passBlock k = true :=
  extend checked184 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked186 : ∀ k < 186, passBlock k = true :=
  extend checked185 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked187 : ∀ k < 187, passBlock k = true :=
  extend checked186 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked188 : ∀ k < 188, passBlock k = true :=
  extend checked187 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked189 : ∀ k < 189, passBlock k = true :=
  extend checked188 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked190 : ∀ k < 190, passBlock k = true :=
  extend checked189 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked191 : ∀ k < 191, passBlock k = true :=
  extend checked190 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked192 : ∀ k < 192, passBlock k = true :=
  extend checked191 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked193 : ∀ k < 193, passBlock k = true :=
  extend checked192 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked194 : ∀ k < 194, passBlock k = true :=
  extend checked193 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked195 : ∀ k < 195, passBlock k = true :=
  extend checked194 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked196 : ∀ k < 196, passBlock k = true :=
  extend checked195 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked197 : ∀ k < 197, passBlock k = true :=
  extend checked196 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked198 : ∀ k < 198, passBlock k = true :=
  extend checked197 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked199 : ∀ k < 199, passBlock k = true :=
  extend checked198 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked200 : ∀ k < 200, passBlock k = true :=
  extend checked199 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked201 : ∀ k < 201, passBlock k = true :=
  extend checked200 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked202 : ∀ k < 202, passBlock k = true :=
  extend checked201 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked203 : ∀ k < 203, passBlock k = true :=
  extend checked202 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked204 : ∀ k < 204, passBlock k = true :=
  extend checked203 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked205 : ∀ k < 205, passBlock k = true :=
  extend checked204 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked206 : ∀ k < 206, passBlock k = true :=
  extend checked205 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked207 : ∀ k < 207, passBlock k = true :=
  extend checked206 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked208 : ∀ k < 208, passBlock k = true :=
  extend checked207 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked209 : ∀ k < 209, passBlock k = true :=
  extend checked208 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked210 : ∀ k < 210, passBlock k = true :=
  extend checked209 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked211 : ∀ k < 211, passBlock k = true :=
  extend checked210 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked212 : ∀ k < 212, passBlock k = true :=
  extend checked211 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked213 : ∀ k < 213, passBlock k = true :=
  extend checked212 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked214 : ∀ k < 214, passBlock k = true :=
  extend checked213 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked215 : ∀ k < 215, passBlock k = true :=
  extend checked214 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked216 : ∀ k < 216, passBlock k = true :=
  extend checked215 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked217 : ∀ k < 217, passBlock k = true :=
  extend checked216 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked218 : ∀ k < 218, passBlock k = true :=
  extend checked217 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked219 : ∀ k < 219, passBlock k = true :=
  extend checked218 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked220 : ∀ k < 220, passBlock k = true :=
  extend checked219 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked221 : ∀ k < 221, passBlock k = true :=
  extend checked220 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked222 : ∀ k < 222, passBlock k = true :=
  extend checked221 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked223 : ∀ k < 223, passBlock k = true :=
  extend checked222 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked224 : ∀ k < 224, passBlock k = true :=
  extend checked223 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked225 : ∀ k < 225, passBlock k = true :=
  extend checked224 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked226 : ∀ k < 226, passBlock k = true :=
  extend checked225 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked227 : ∀ k < 227, passBlock k = true :=
  extend checked226 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked228 : ∀ k < 228, passBlock k = true :=
  extend checked227 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked229 : ∀ k < 229, passBlock k = true :=
  extend checked228 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked230 : ∀ k < 230, passBlock k = true :=
  extend checked229 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked231 : ∀ k < 231, passBlock k = true :=
  extend checked230 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked232 : ∀ k < 232, passBlock k = true :=
  extend checked231 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked233 : ∀ k < 233, passBlock k = true :=
  extend checked232 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked234 : ∀ k < 234, passBlock k = true :=
  extend checked233 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked235 : ∀ k < 235, passBlock k = true :=
  extend checked234 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked236 : ∀ k < 236, passBlock k = true :=
  extend checked235 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked237 : ∀ k < 237, passBlock k = true :=
  extend checked236 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked238 : ∀ k < 238, passBlock k = true :=
  extend checked237 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked239 : ∀ k < 239, passBlock k = true :=
  extend checked238 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked240 : ∀ k < 240, passBlock k = true :=
  extend checked239 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked241 : ∀ k < 241, passBlock k = true :=
  extend checked240 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked242 : ∀ k < 242, passBlock k = true :=
  extend checked241 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked243 : ∀ k < 243, passBlock k = true :=
  extend checked242 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked244 : ∀ k < 244, passBlock k = true :=
  extend checked243 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked245 : ∀ k < 245, passBlock k = true :=
  extend checked244 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked246 : ∀ k < 246, passBlock k = true :=
  extend checked245 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked247 : ∀ k < 247, passBlock k = true :=
  extend checked246 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked248 : ∀ k < 248, passBlock k = true :=
  extend checked247 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked249 : ∀ k < 249, passBlock k = true :=
  extend checked248 (by decide +kernel)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem checked250 : ∀ k < 250, passBlock k = true :=
  extend checked249 (by decide +kernel)

set_option maxRecDepth 20000 in
theorem weight_inequality (r : Nat) (hr : r < period) :
    4*weight r ≤ step (step (step weight)) r := by
  have hr' : r < 255255 := hr
  have hblock := checked250 (r/1024) (by omega)
  unfold passBlock at hblock
  have h := List.all_eq_true.mp hblock
    (r%1024) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : 1024*(r/1024) + r%1024 = r := by omega
  simp only [he, decide_eq_false (by omega : ¬period ≤ r), Bool.false_or] at h
  exact of_decide_eq_true h

#print axioms weight_inequality
end A339991Basin
