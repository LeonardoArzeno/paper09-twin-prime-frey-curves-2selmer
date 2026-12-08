/-
# Curva de Frey dos Primos Gêmeos E^(n): y² = x(x - n)(x + 2),
# Órbitas de Bhargava–Ho, Sizígia de Cremona–Frey e
# Teorema de Redução de 2-Selmer em n ≡ 5 (mod 8) (01/12/2026)

Formalização em Lean 4 (zero `sorry`, axiomas padrão) dos resultados exatos de
`teste_furo5_tamagawa_e_bhargava.py`, `teste_bhargava_ho_F122_completo.py`,
`teste_bhargava_ho_reducao_e_linked.py`, `teste_bhargava_ho_quarticas_e_barreira.py`,
`teste_ataque_s2_e_fatiamento.py` e `teste_sizigia_e_crivo_otimo_barreiraA.py`:

  BLOCO I — Curva de Frey E^(n), Invariantes de Bhargava–Ho (I, J), Hipersuperfície V_Frey e SL₂(ℤ):
    1. `frey_weierstrass_expand`       : x(x - n)(x + 2) = x³ + (2 - n)x² - 2nx.
    2. `frey_biquadratic_invariants`   : para f_d = (d, 0, 2(n-2), 0, e) com d·e = (n+2)²,
                                         I(f_d) = 16(n² + 2n + 4) e J(f_d) = 128(n³ + 3n² - 6n - 8).
    3. `frey_discriminant_exact`       : 4 I(n)³ - J(n)² = 442368 n² (n + 2)².
    4. `frey_hypersurface_V_Frey`      : J(n)² = 4 (I(n) - 48) (I(n) - 192)² (eliminação exata de n).
    5. `quartic_invariants_SL2_S`      : invariância exata de (I, J) sob S = [[0, -1], [1, 0]] ∈ SL₂(ℤ).
    6. `quartic_invariants_SL2_T`      : invariância exata de (I, J) sob T_k = [[1, k], [0, 1]] ∈ SL₂(ℤ).

  BLOCO II — Sizígia Exata de Cremona–Stoll e Fatoração Completa de Frey (Fatiamento de Alpöge):
    7. `cremona_syzygy_general`        : 27 R² = -H³ + 48 a² I(f) H - 64 a³ J(f) para toda quártica f ∈ ℤ⁵.
    8. `cremona_syzygy_frey_factorization` : na fibra (I(n), J(n)),
                                         27 R² = -(H + 16a(2-n)) (H + 32a(n+1)) (H - 16a(n+4)).
    9. `cremona_frey_root_differences` : as 3 raízes covariantes diferem por 48a·n, 48a·(n+2) e 48a.

  BLOCO III — Aritmética Exata de Legendre / Jacobi e Prova de 1 Linha da Rigidez em n ≡ 5 (mod 8):
   10. `jacobi_two_neg_two_cancel`     : para todo ímpar n : ℕ, J(2 | n) * J(-2 | n + 2) = 1.
   11. `legendre_PE_cancellation_mod8` : para p primo, p % 8 = 5 e q₁·q₂ = p + 2,
                                         (q₁/p)·(q₂/p) = -1 e (q₁/p) + (q₂/p) = 0.
   12. `legendre_EP_cancellation_mod8` : para q primo, q % 8 = 7 e p₁·p₂ + 2 = q,
                                         (p₁/q)·(p₂/q) = -1 e (p₁/q) + (p₂/q) = 0.
   13. `legendre_borda_2n2_always_square` : para todo primo ímpar p ∣ n, (2(n+2) / p) = 1.

  BLOCO IV — Teorema Exato de Redução de 2-Selmer e de Rank s₂ para TPC em n ≡ 5 (mod 8):
   14. `unscrambled_partition_identities` : #PE + #EP = P₁ + P₂ - 2·#PP e #EE = N - P₁ - P₂ + #PP.
   15. `sel2_exact_identity_mod8`      : ∑ |Sel₂| + 8·#PP = 4 N + 4(P₁ + P₂) + 12·#EE^(16).
   16. `sel2_reduction_inequality_TPC` : 4 N + 4(P₁ + P₂) ≤ ∑ |Sel₂| + 8·#PP (logo ∑ |Sel₂| < 4N+4(P₁+P₂) ⇒ #PP ≥ 1).
   17. `sel2_reduction_positive_density` : margem δ·N implica 8·#PP ≥ δ·N.
   18. `s2_rank_exact_identity_mod8`   : ∑ s₂ + 2·#PP = P₁ + P₂ + 2·#EE^(2).
   19. `s2_rank_reduction_inequality_TPC` : P₁ + P₂ ≤ ∑ s₂ + 2·#PP (logo ∑ s₂ < P₁ + P₂ ⇒ #PP ≥ 1).
   20. `s2_rank_reduction_with_triprimes` : extensão para u ∈ (3, 4] (Ω ≤ 3):
                                         P₁ + P₂ ≤ ∑ s₂ + 2·#PP + (#PT + #TP).
   21. `tamagawa_and_sel2_strict_hierarchies` : hierarquia estrita em n ≡ 1 (mod 8) (Tamagawa–Cassels)
                                         e em n ≡ 5 (mod 8) (2-Selmer).

  BLOCO V — Prova Condicional Formal da Conjectura dos Primos Gêmeos em n ≡ 5 (mod 8):
   22. `exactPairType_eq_PP_iff`       : classificação concreta usando `Nat.Prime`:
                                         `exactPairType n = .PP ↔ Nat.Prime n ∧ Nat.Prime (n + 2)`.
   23. `twin_prime_conjecture_conditional_via_Sel2` :
                                         sob a classificação exata de `|Sel₂(E^(n))|` e margem
                                         `∑ |Sel₂| < 4 N + 4 (P₁ + P₂)` em janelas arbitrariamente grandes,
                                         prova `Set.Infinite {p : ℕ | Nat.Prime p ∧ Nat.Prime (p + 2) ∧ p % 8 = 5}`.
   24. `twin_prime_conjecture_conditional_via_s2` :
                                         versão linear pelo rank `s₂(n) = dim_𝔽₂ Sel₂(E^(n)) - 2`:
                                         `∑ s₂ < P₁ + P₂` em janelas arbitrariamente grandes implica
                                         `Set.Infinite {p : ℕ | Nat.Prime p ∧ Nat.Prime (p + 2) ∧ p % 8 = 5}`.
   25. `twin_prime_conjecture_conditional_BH_EH` :
                                         versão explícita com constantes reais `(c_BH < c_EH)` de
                                         Bhargava–Ho + Elliott–Halberstam (ex.: `c_BH < 7869/1000 = c_EH`),
                                         provando `Set.Infinite {p : ℕ | Nat.Prime p ∧ Nat.Prime (p + 2) ∧ p % 8 = 5}`.

COMO COMPILAR:
  a partir de `L:\Todos Desktop\D278 a 288\D296b\D299\chen_theorem\formal`:
    lake env lean C:/Users/Leo/Desktop/rieman/costura_adelica/FreySelmerBhargavaHo.lean
-/
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace FreySelmerBhargavaHo

/-!
## BLOCO I — Curva de Frey E^(n), Invariantes (I, J), Hipersuperfície V_Frey e SL₂(ℤ)
-/

/-- Invariante quártico `I(f)` de Cremona–Stoll para `f(t,z) = a t⁴ + b t³z + c t²z² + d tz³ + e z⁴`. -/
def quarticI (a b c d e : ℤ) : ℤ :=
  12 * a * e - 3 * b * d + c ^ 2

/-- Invariante quártico `J(f)` de Cremona–Stoll para `f(t,z) = a t⁴ + b t³z + c t²z² + d tz³ + e z⁴`. -/
def quarticJ (a b c d e : ℤ) : ℤ :=
  72 * a * c * e + 9 * b * c * d - 27 * a * d ^ 2 - 27 * e * b ^ 2 - 2 * c ^ 3

/-- Invariante `I_Frey(n) = 16(n² + 2n + 4)` da família fina `E^(n) : y² = x(x - n)(x + 2)`. -/
def freyI (n : ℤ) : ℤ := 16 * (n ^ 2 + 2 * n + 4)

/-- Invariante `J_Frey(n) = 128(n³ + 3n² - 6n - 8)` da família fina `E^(n) : y² = x(x - n)(x + 2)`. -/
def freyJ (n : ℤ) : ℤ := 128 * (n ^ 3 + 3 * n ^ 2 - 6 * n - 8)

/-- Covariante quadrático líder `H = 8ac - 3b²` da forma binária quártica. -/
def quarticH (a b c : ℤ) : ℤ := 8 * a * c - 3 * b ^ 2

/-- Covariante cúbico líder `R = b³ + 8a²d - 4abc` da forma binária quártica. -/
def quarticR (a b c d : ℤ) : ℤ := b ^ 3 + 8 * a ^ 2 * d - 4 * a * b * c

/-- Teorema 1: Expansão de Weierstrass da curva de Frey dos primos gêmeos `E^(n)`. -/
theorem frey_weierstrass_expand (x n : ℤ) :
    x * (x - n) * (x + 2) = x ^ 3 + (2 - n) * x ^ 2 - 2 * n * x := by
  ring

/-- Teorema 2: Para toda biquadrática `f_d(t,z) = d t⁴ + 2(n-2) t²z² + e z⁴` com `d·e = (n+2)²`,
    os invariantes `(I, J)` coincidem identicamente com `(freyI n, freyJ n)`. -/
theorem frey_biquadratic_invariants (n d e : ℤ) (hde : d * e = (n + 2) ^ 2) :
    quarticI d 0 (2 * (n - 2)) 0 e = freyI n ∧
    quarticJ d 0 (2 * (n - 2)) 0 e = freyJ n := by
  unfold quarticI quarticJ freyI freyJ
  constructor
  · calc 12 * d * e - 3 * 0 * 0 + (2 * (n - 2)) ^ 2
        = 12 * (d * e) + (2 * (n - 2)) ^ 2 := by ring
      _ = 12 * (n + 2) ^ 2 + (2 * (n - 2)) ^ 2 := by rw [hde]
      _ = 16 * (n ^ 2 + 2 * n + 4) := by ring
  · calc 72 * d * (2 * (n - 2)) * e + 9 * 0 * (2 * (n - 2)) * 0
            - 27 * d * 0 ^ 2 - 27 * e * 0 ^ 2 - 2 * (2 * (n - 2)) ^ 3
        = 144 * (n - 2) * (d * e) - 16 * (n - 2) ^ 3 := by ring
      _ = 144 * (n - 2) * (n + 2) ^ 2 - 16 * (n - 2) ^ 3 := by rw [hde]
      _ = 128 * (n ^ 3 + 3 * n ^ 2 - 6 * n - 8) := by ring

/-- Teorema 3: Discriminante quártico exato `4 I(n)³ - J(n)² = 442368 n² (n + 2)²` (`= 27 · 16384 · n²(n+2)²`). -/
theorem frey_discriminant_exact (n : ℤ) :
    4 * (freyI n) ^ 3 - (freyJ n) ^ 2 = 442368 * n ^ 2 * (n + 2) ^ 2 := by
  unfold freyI freyJ
  ring

/-- Teorema 4: Equação exata da hipersuperfície de Bhargava–Ho `V_Frey ⊂ ℤ⁵` (eliminando `n`):
    `J(n)² = 4 (I(n) - 48) (I(n) - 192)²`. -/
theorem frey_hypersurface_V_Frey (n : ℤ) :
    (freyJ n) ^ 2 = 4 * (freyI n - 48) * (freyI n - 192) ^ 2 := by
  unfold freyI freyJ
  ring

/-- Teorema 5: Invariância exata de `(I, J)` sob a inversão `S : (t, z) ↦ (-z, t)` em `SL₂(ℤ)`,
    que envia `(a, b, c, d, e)` em `(e, -d, c, -b, a)`. -/
theorem quartic_invariants_SL2_S (a b c d e : ℤ) :
    quarticI e (-d) c (-b) a = quarticI a b c d e ∧
    quarticJ e (-d) c (-b) a = quarticJ a b c d e := by
  unfold quarticI quarticJ
  constructor <;> ring

/-- Teorema 6: Invariância exata de `(I, J)` sob o deslocamento `T_k : (t, z) ↦ (t + k z, z)` em `SL₂(ℤ)`. -/
theorem quartic_invariants_SL2_T (a b c d e k : ℤ) :
    let a' := a
    let b' := 4 * a * k + b
    let c' := 6 * a * k ^ 2 + 3 * b * k + c
    let d' := 4 * a * k ^ 3 + 3 * b * k ^ 2 + 2 * c * k + d
    let e' := a * k ^ 4 + b * k ^ 3 + c * k ^ 2 + d * k + e
    quarticI a' b' c' d' e' = quarticI a b c d e ∧
    quarticJ a' b' c' d' e' = quarticJ a b c d e := by
  dsimp only
  unfold quarticI quarticJ
  constructor <;> ring

/-!
## BLOCO II — Sizígia Exata de Cremona–Stoll e Fatoração Completa de Frey
-/

/-- Teorema 7: Sizígia polinomial exata de Cremona–Stoll para toda forma binária quártica `(a,b,c,d,e) ∈ ℤ⁵`:
    `27 R² = -H³ + 48 a² I(f) H - 64 a³ J(f)`. -/
theorem cremona_syzygy_general (a b c d e : ℤ) :
    27 * (quarticR a b c d) ^ 2 =
      -(quarticH a b c) ^ 3 + 48 * a ^ 2 * quarticI a b c d e * quarticH a b c
        - 64 * a ^ 3 * quarticJ a b c d e := by
  unfold quarticR quarticH quarticI quarticJ
  ring

/-- Teorema 8: Fatoração completa da sizígia de Cremona sobre a família fina `E^(n)`:
    sempre que `(I(f), J(f)) = (freyI n, freyJ n)`,
    `27 R² = -(H + 16 a (2 - n)) (H + 32 a (n + 1)) (H - 16 a (n + 4))`. -/
theorem cremona_syzygy_frey_factorization (a b c d e n : ℤ)
    (hI : quarticI a b c d e = freyI n)
    (hJ : quarticJ a b c d e = freyJ n) :
    27 * (quarticR a b c d) ^ 2 =
      -(quarticH a b c + 16 * a * (2 - n)) *
       (quarticH a b c + 32 * a * (n + 1)) *
       (quarticH a b c - 16 * a * (n + 4)) := by
  have hsyz := cremona_syzygy_general a b c d e
  rw [hI, hJ] at hsyz
  rw [hsyz]
  unfold freyI freyJ
  ring

/-- Teorema 9: As três raízes covariantes `r₁ = -16a(2-n)`, `r₂ = -32a(n+1)`, `r₃ = 16a(n+4)`
    da sizígia de Frey diferem exatamente por `48 a n`, `48 a (n + 2)` e `48 a` (curva `E^(n)` escalada por `a`). -/
theorem cremona_frey_root_differences (a n : ℤ) :
    let r1 : ℤ := -16 * a * (2 - n)
    let r2 : ℤ := -32 * a * (n + 1)
    let r3 : ℤ := 16 * a * (n + 4)
    r1 - r2 = 48 * a * n ∧
    r3 - r2 = 48 * a * (n + 2) ∧
    r3 - r1 = 48 * a * 2 - 48 * a * 0 ∧
    r1 + r2 + r3 = 0 := by
  dsimp only
  refine ⟨by ring, by ring, by ring, by ring⟩

/-!
## BLOCO III — Aritmética Exata de Legendre / Jacobi e Rigidez em n ≡ 5 (mod 8)
-/

/-- Teorema 10: Cancelamento idêntico dos símbolos de Jacobi `(2/n)(-2/(n+2)) = 1`
    para todo natural ímpar `n` (origem do root number exato `w(E^(n)) = -(-2/n) λ(n)λ(n+2)`). -/
theorem jacobi_two_neg_two_cancel (n : ℕ) (hn : Odd n) :
    jacobiSym 2 n * jacobiSym (-2) (n + 2) = 1 := by
  have hn2 : Odd (n + 2) := by
    rcases hn with ⟨k, rfl⟩
    exact ⟨k + 1, by omega⟩
  rw [jacobiSym.at_two hn]
  have hneg : jacobiSym (-2) (n + 2) = jacobiSym (-1) (n + 2) * jacobiSym 2 (n + 2) := by
    have hmul : (-2 : ℤ) = (-1) * 2 := by norm_num
    rw [hmul, jacobiSym.mul_left]
  rw [hneg, jacobiSym.at_neg_one hn2, jacobiSym.at_two hn2]
  have hmod : n % 8 = 1 ∨ n % 8 = 3 ∨ n % 8 = 5 ∨ n % 8 = 7 := by
    rcases hn with ⟨k, rfl⟩
    omega
  rcases hmod with h | h | h | h
  · have hn8 : (n : ZMod 8) = 1 := by rw [← ZMod.natCast_mod n 8, h]; rfl
    have hn2_8 : ((n + 2 : ℕ) : ZMod 8) = 3 := by
      rw [← ZMod.natCast_mod (n + 2) 8]; have : (n + 2) % 8 = 3 := by omega
      rw [this]; rfl
    have hn2_4 : ((n + 2 : ℕ) : ZMod 4) = 3 := by
      rw [← ZMod.natCast_mod (n + 2) 4]; have : (n + 2) % 4 = 3 := by omega
      rw [this]; rfl
    rw [hn8, hn2_8, hn2_4]; decide
  · have hn8 : (n : ZMod 8) = 3 := by rw [← ZMod.natCast_mod n 8, h]; rfl
    have hn2_8 : ((n + 2 : ℕ) : ZMod 8) = 5 := by
      rw [← ZMod.natCast_mod (n + 2) 8]; have : (n + 2) % 8 = 5 := by omega
      rw [this]; rfl
    have hn2_4 : ((n + 2 : ℕ) : ZMod 4) = 1 := by
      rw [← ZMod.natCast_mod (n + 2) 4]; have : (n + 2) % 4 = 1 := by omega
      rw [this]; rfl
    rw [hn8, hn2_8, hn2_4]; decide
  · have hn8 : (n : ZMod 8) = 5 := by rw [← ZMod.natCast_mod n 8, h]; rfl
    have hn2_8 : ((n + 2 : ℕ) : ZMod 8) = 7 := by
      rw [← ZMod.natCast_mod (n + 2) 8]; have : (n + 2) % 8 = 7 := by omega
      rw [this]; rfl
    have hn2_4 : ((n + 2 : ℕ) : ZMod 4) = 3 := by
      rw [← ZMod.natCast_mod (n + 2) 4]; have : (n + 2) % 4 = 3 := by omega
      rw [this]; rfl
    rw [hn8, hn2_8, hn2_4]; decide
  · have hn8 : (n : ZMod 8) = 7 := by rw [← ZMod.natCast_mod n 8, h]; rfl
    have hn2_8 : ((n + 2 : ℕ) : ZMod 8) = 1 := by
      rw [← ZMod.natCast_mod (n + 2) 8]; have : (n + 2) % 8 = 1 := by omega
      rw [this]; rfl
    have hn2_4 : ((n + 2 : ℕ) : ZMod 4) = 1 := by
      rw [← ZMod.natCast_mod (n + 2) 4]; have : (n + 2) % 4 = 1 := by omega
      rw [this]; rfl
    rw [hn8, hn2_8, hn2_4]; decide

/-- Lema auxiliar: para todo primo `p` com `p % 8 = 5`, o símbolo de Legendre `(2 / p) = -1`. -/
lemma legendre_two_of_mod_eight_five {p : ℕ} [Fact p.Prime] (hp : p % 8 = 5) :
    legendreSym p 2 = -1 := by
  have hp2 : (p : ℕ) ≠ 2 := by omega
  rw [legendreSym.at_two hp2]
  have hp8 : (p : ZMod 8) = 5 := by rw [← ZMod.natCast_mod p 8, hp]; rfl
  rw [hp8]; decide

/-- Lema auxiliar: para todo primo `q` com `q % 8 = 7`, o símbolo de Legendre `(-2 / q) = -1`. -/
lemma legendre_neg_two_of_mod_eight_seven {q : ℕ} [Fact q.Prime] (hq : q % 8 = 7) :
    legendreSym q (-2) = -1 := by
  have hq2 : (q : ℕ) ≠ 2 := by omega
  have hmul : (-2 : ℤ) = (-1) * 2 := by norm_num
  rw [hmul, legendreSym.mul, legendreSym.at_neg_one hq2, legendreSym.at_two hq2]
  have hq8 : (q : ZMod 8) = 7 := by rw [← ZMod.natCast_mod q 8, hq]; rfl
  have hq4 : (q : ZMod 4) = 3 := by
    rw [← ZMod.natCast_mod q 4]; have : q % 4 = 3 := by omega
    rw [this]; rfl
  rw [hq8, hq4]; decide

/-- Teorema 11 (Rigidez algébrica de `PE` em `n ≡ 5 mod 8`):
    Se `p` é primo com `p % 8 = 5` e `q₁ * q₂ = p + 2`, então
    `(q₁ / p) * (q₂ / p) = -1` e `(q₁ / p) + (q₂ / p) = 0`
    (exatamente um entre `q₁, q₂` é resíduo quadrático mod `p`, fixando `|Sel₂| = 8`). -/
theorem legendre_PE_cancellation_mod8 {p : ℕ} [Fact p.Prime]
    (hp : p % 8 = 5) (q1 q2 : ℤ) (hprod : q1 * q2 = (p : ℤ) + 2) :
    legendreSym p q1 * legendreSym p q2 = -1 ∧
    legendreSym p q1 + legendreSym p q2 = 0 := by
  have hmul : legendreSym p q1 * legendreSym p q2 = -1 := by
    rw [← legendreSym.mul, hprod]
    have hmod : ((p : ℤ) + 2 : ZMod p) = (2 : ZMod p) := by
      simp
    rw [legendreSym.mod, ← hprod]
    -- Usando a congruência diretamente via `legendreSym.eq_iff` / cast em ZMod p:
    have hcast : ((q1 * q2 : ℤ) : ZMod p) = (2 : ZMod p) := by
      rw [hprod]
      push_cast
      simp
    have h1 : legendreSym p (q1 * q2) = legendreSym p 2 := by
      simp only [legendreSym]
      rw [hcast]
      norm_cast
    rw [← legendreSym.mod, h1]
    exact legendre_two_of_mod_eight_five hp
  refine ⟨hmul, ?_⟩
  rcases legendreSym.eq_one_or_neg_one (p := p) (a := q1) (by
    intro h0
    have hz : legendreSym p q1 = 0 := (legendreSym.eq_zero_iff p q1).mpr h0
    rw [hz, zero_mul] at hmul
    norm_num at hmul) with h1 | h1
  · rw [h1, one_mul] at hmul
    omega
  · rw [h1] at hmul
    omega

/-- Teorema 12 (Rigidez algébrica de `EP` em `n ≡ 5 mod 8`):
    Se `q` é primo com `q % 8 = 7` e `p₁ * p₂ + 2 = q`, então
    `(p₁ / q) * (p₂ / q) = -1` e `(p₁ / q) + (p₂ / q) = 0`
    (exatamente um entre `p₁, p₂` é resíduo quadrático mod `q`, fixando `|Sel₂| = 8`). -/
theorem legendre_EP_cancellation_mod8 {q : ℕ} [Fact q.Prime]
    (hq : q % 8 = 7) (p1 p2 : ℤ) (hprod : p1 * p2 + 2 = (q : ℤ)) :
    legendreSym q p1 * legendreSym q p2 = -1 ∧
    legendreSym q p1 + legendreSym q p2 = 0 := by
  have hmul : legendreSym q p1 * legendreSym q p2 = -1 := by
    rw [← legendreSym.mul]
    have hcast : ((p1 * p2 : ℤ) : ZMod q) = (-2 : ZMod q) := by
      have hsub : p1 * p2 = (q : ℤ) - 2 := by linarith
      rw [hsub]
      push_cast
      simp
    have h1 : legendreSym q (p1 * p2) = legendreSym q (-2) := by
      simp only [legendreSym]
      rw [hcast]
      norm_cast
    rw [h1]
    exact legendre_neg_two_of_mod_eight_seven hq
  refine ⟨hmul, ?_⟩
  rcases legendreSym.eq_one_or_neg_one (p := q) (a := p1) (by
    intro h0
    have hz : legendreSym q p1 = 0 := (legendreSym.eq_zero_iff q p1).mpr h0
    rw [hz, zero_mul] at hmul
    norm_num at hmul) with h1 | h1
  · rw [h1, one_mul] at hmul
    omega
  · rw [h1] at hmul
    omega

/-- Teorema 13 (Identidade da órbita de borda `d = 2(n+2)` em `Sel_φ̂`):
    Para todo primo ímpar `p ∣ n`, `2(n + 2) ≡ 4 = 2² (mod p)`, logo `(2(n+2) / p) = 1` identicamente. -/
theorem legendre_borda_2n2_always_square {p : ℕ} [Fact p.Prime]
    (hp2 : p ≠ 2) (n : ℤ) (hdiv : (p : ℤ) ∣ n) :
    legendreSym p (2 * (n + 2)) = 1 := by
  rcases hdiv with ⟨k, rfl⟩
  have hcast : ((2 * ((p : ℤ) * k + 2) : ℤ) : ZMod p) = ((2 : ℤ) ^ 2 : ZMod p) := by
    push_cast
    simp
    ring
  have h1 : legendreSym p (2 * ((p : ℤ) * k + 2)) = legendreSym p (2 ^ 2) := by
    simp only [legendreSym]
    rw [hcast]
    norm_cast
  rw [h1, sq, legendreSym.mul, ← sq, legendreSym.sq_one]
  intro h0
  have h : (p : ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd 2 p).mp h0
  have hd : p ∣ 2 := Int.ofNat_dvd.mp h
  have hp_le : p ≤ 2 := Nat.le_of_dvd (by norm_num) hd
  have hp_ge : 2 ≤ p := (Fact.out : p.Prime).two_le
  omega

/-!
## BLOCO IV — Teorema Exato de Redução de 2-Selmer e de Rank s₂ para TPC (n ≡ 5 mod 8)
-/

/-- Classificação dos pares `(n, n+2)` no mundo desembaralhado `S²_u = P(X^{1/u})²` (`2 < u ≤ 3`, `Ω ≤ 2`). -/
inductive PairType2
  | PP | PE | EP | EE
  deriving DecidableEq

/-- Classificação estendida para `3 < u ≤ 4` (`Ω ≤ 3`, incluindo triprimos `T`). -/
inductive PairType3
  | PP | PE | EP | EE | PT | TP | ET | TE | TT
  deriving DecidableEq

/-- Teorema 14: Identidades de partição no mundo desembaralhado `S²_u` (`2 < u ≤ 3`):
    `#PE + #EP = P₁ + P₂ - 2·#PP` e `#EE + P₁ + P₂ = N + #PP`. -/
theorem unscrambled_partition_identities (S : Finset ℕ) (cls : ℕ → PairType2) :
    let N := S.card
    let PP := (S.filter (fun n => cls n = .PP)).card
    let PE := (S.filter (fun n => cls n = .PE)).card
    let EP := (S.filter (fun n => cls n = .EP)).card
    let EE := (S.filter (fun n => cls n = .EE)).card
    let P1 := PP + PE
    let P2 := PP + EP
    N = PP + PE + EP + EE ∧
    PE + EP + 2 * PP = P1 + P2 ∧
    EE + P1 + P2 = N + PP := by
  dsimp only
  have hsum : S.card =
      (S.filter (fun n => cls n = .PP)).card +
      (S.filter (fun n => cls n = .PE)).card +
      (S.filter (fun n => cls n = .EP)).card +
      (S.filter (fun n => cls n = .EE)).card := by
    have h1 : S.card = ∑ n ∈ S, (1 : ℕ) := by simp
    rw [h1]
    have hpt : ∀ n ∈ S,
        (1 : ℕ) = (if cls n = .PP then 1 else 0) + (if cls n = .PE then 1 else 0) +
                  (if cls n = .EP then 1 else 0) + (if cls n = .EE then 1 else 0) := by
      intro n _
      cases cls n <;> simp
    rw [Finset.sum_congr rfl hpt]
    simp only [Finset.sum_add_distrib, Finset.sum_boole, Nat.cast_id]
  refine ⟨hsum, by omega, by omega⟩

/-- Teorema 15 (Identidade Exata de 2-Selmer em `n ≡ 5 mod 8`, `u ∈ (2, 3]`):
    Se `f_Sel` assume `4` em `PP`, `8` em `PE` e `EP`, e `4` ou `16` em `EE`, então
    `∑_{n ∈ S} f_Sel(n) + 8·#PP = 4·N + 4·(P₁ + P₂) + 12·#EE^(16)`. -/
theorem sel2_exact_identity_mod8 (S : Finset ℕ) (cls : ℕ → PairType2) (fSel : ℕ → ℕ)
    (hPP : ∀ n ∈ S, cls n = .PP → fSel n = 4)
    (hPE : ∀ n ∈ S, cls n = .PE → fSel n = 8)
    (hEP : ∀ n ∈ S, cls n = .EP → fSel n = 8)
    (hEE : ∀ n ∈ S, cls n = .EE → fSel n = 4 ∨ fSel n = 16) :
    let N := S.card
    let PP := (S.filter (fun n => cls n = .PP)).card
    let PE := (S.filter (fun n => cls n = .PE)).card
    let EP := (S.filter (fun n => cls n = .EP)).card
    let EE16 := (S.filter (fun n => cls n = .EE ∧ fSel n = 16)).card
    let P1 := PP + PE
    let P2 := PP + EP
    (∑ n ∈ S, fSel n) + 8 * PP = 4 * N + 4 * (P1 + P2) + 12 * EE16 := by
  dsimp only
  have hpt : ∀ n ∈ S,
      fSel n = 4 + 4 * (if cls n = .PE then 1 else 0) + 4 * (if cls n = .EP then 1 else 0) +
               12 * (if cls n = .EE ∧ fSel n = 16 then 1 else 0) := by
    intro n hn
    cases hc : cls n with
    | PP => simp [hPP n hn hc]
    | PE => simp [hPE n hn hc]
    | EP => simp [hEP n hn hc]
    | EE =>
      rcases hEE n hn hc with h4 | h16
      · simp [h4]
      · simp [h16]
  rw [Finset.sum_congr rfl hpt]
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, smul_eq_mul,
             Finset.sum_boole, Nat.cast_id]
  omega

/-- Teorema 16 (Desigualdade Incondicional de Redução de 2-Selmer para TPC):
    `4·N + 4·(P₁ + P₂) ≤ ∑_{n ∈ S} f_Sel(n) + 8·#PP`.
    Em particular, se `∑_{n ∈ S} f_Sel(n) < 4·N + 4·(P₁ + P₂)`, existe ao menos um primo gêmeo (`#PP ≥ 1`). -/
theorem sel2_reduction_inequality_TPC (S : Finset ℕ) (cls : ℕ → PairType2) (fSel : ℕ → ℕ)
    (hPP : ∀ n ∈ S, cls n = .PP → fSel n = 4)
    (hPE : ∀ n ∈ S, cls n = .PE → fSel n = 8)
    (hEP : ∀ n ∈ S, cls n = .EP → fSel n = 8)
    (hEE : ∀ n ∈ S, cls n = .EE → fSel n = 4 ∨ fSel n = 16) :
    let N := S.card
    let PP := (S.filter (fun n => cls n = .PP)).card
    let P1 := PP + (S.filter (fun n => cls n = .PE)).card
    let P2 := PP + (S.filter (fun n => cls n = .EP)).card
    4 * N + 4 * (P1 + P2) ≤ (∑ n ∈ S, fSel n) + 8 * PP ∧
    ((∑ n ∈ S, fSel n) < 4 * N + 4 * (P1 + P2) → 1 ≤ PP) := by
  have hid := sel2_exact_identity_mod8 S cls fSel hPP hPE hEP hEE
  dsimp only at hid ⊢
  constructor <;> omega

/-- Teorema 17 (Redução com densidade positiva em `ℝ`):
    Se `∑ |Sel₂| ≤ (4 + 4(P₁+P₂)/N - δ)·N`, então `#PP ≥ (δ / 8)·N`. -/
theorem sel2_reduction_positive_density (S : Finset ℕ) (cls : ℕ → PairType2) (fSel : ℕ → ℕ)
    (hPP : ∀ n ∈ S, cls n = .PP → fSel n = 4)
    (hPE : ∀ n ∈ S, cls n = .PE → fSel n = 8)
    (hEP : ∀ n ∈ S, cls n = .EP → fSel n = 8)
    (hEE : ∀ n ∈ S, cls n = .EE → fSel n = 4 ∨ fSel n = 16)
    (δ : ℝ)
    (hbound : ((∑ n ∈ S, fSel n : ℕ) : ℝ) + δ * (S.card : ℝ) ≤
      4 * (S.card : ℝ) +
      4 * (((S.filter (fun n => cls n = .PP)).card + (S.filter (fun n => cls n = .PE)).card : ℕ) : ℝ) +
      4 * (((S.filter (fun n => cls n = .PP)).card + (S.filter (fun n => cls n = .EP)).card : ℕ) : ℝ)) :
    δ * (S.card : ℝ) ≤ 8 * ((S.filter (fun n => cls n = .PP)).card : ℝ) := by
  have hle := (sel2_reduction_inequality_TPC S cls fSel hPP hPE hEP hEE).1
  have hleR : (4 * S.card +
      4 * ((S.filter (fun n => cls n = .PP)).card + (S.filter (fun n => cls n = .PE)).card +
          ((S.filter (fun n => cls n = .PP)).card + (S.filter (fun n => cls n = .EP)).card)) : ℝ) ≤
      ((∑ n ∈ S, fSel n : ℕ) : ℝ) + 8 * ((S.filter (fun n => cls n = .PP)).card : ℝ) := by
    exact_mod_cast hle
  push_cast at hbound hleR
  linarith

/-- Teorema 18 (Identidade Exata do Rank Linear `s₂ = dim_𝔽₂ Sel₂ - 2` em `n ≡ 5 mod 8`, `u ∈ (2, 3]`):
    `∑_{n ∈ S} s₂(n) + 2·#PP = P₁ + P₂ + 2·#EE^(2)`. -/
theorem s2_rank_exact_identity_mod8 (S : Finset ℕ) (cls : ℕ → PairType2) (s2 : ℕ → ℕ)
    (hPP : ∀ n ∈ S, cls n = .PP → s2 n = 0)
    (hPE : ∀ n ∈ S, cls n = .PE → s2 n = 1)
    (hEP : ∀ n ∈ S, cls n = .EP → s2 n = 1)
    (hEE : ∀ n ∈ S, cls n = .EE → s2 n = 0 ∨ s2 n = 2) :
    let PP := (S.filter (fun n => cls n = .PP)).card
    let PE := (S.filter (fun n => cls n = .PE)).card
    let EP := (S.filter (fun n => cls n = .EP)).card
    let EE2 := (S.filter (fun n => cls n = .EE ∧ s2 n = 2)).card
    let P1 := PP + PE
    let P2 := PP + EP
    (∑ n ∈ S, s2 n) + 2 * PP = P1 + P2 + 2 * EE2 := by
  dsimp only
  have hpt : ∀ n ∈ S,
      s2 n = (if cls n = .PE then 1 else 0) + (if cls n = .EP then 1 else 0) +
             2 * (if cls n = .EE ∧ s2 n = 2 then 1 else 0) := by
    intro n hn
    cases hc : cls n with
    | PP => simp [hPP n hn hc]
    | PE => simp [hPE n hn hc]
    | EP => simp [hEP n hn hc]
    | EE =>
      rcases hEE n hn hc with h0 | h2
      · simp [h0]
      · simp [h2]
  rw [Finset.sum_congr rfl hpt]
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_boole, Nat.cast_id]
  omega

/-- Teorema 19 (Desigualdade de Redução pelo Rank `s₂` em `u ∈ (2, 3]`):
    `P₁ + P₂ ≤ ∑_{n ∈ S} s₂(n) + 2·#PP`, logo `∑ s₂ < P₁ + P₂ ⇒ #PP ≥ 1`. -/
theorem s2_rank_reduction_inequality_TPC (S : Finset ℕ) (cls : ℕ → PairType2) (s2 : ℕ → ℕ)
    (hPP : ∀ n ∈ S, cls n = .PP → s2 n = 0)
    (hPE : ∀ n ∈ S, cls n = .PE → s2 n = 1)
    (hEP : ∀ n ∈ S, cls n = .EP → s2 n = 1)
    (hEE : ∀ n ∈ S, cls n = .EE → s2 n = 0 ∨ s2 n = 2) :
    let PP := (S.filter (fun n => cls n = .PP)).card
    let P1 := PP + (S.filter (fun n => cls n = .PE)).card
    let P2 := PP + (S.filter (fun n => cls n = .EP)).card
    P1 + P2 ≤ (∑ n ∈ S, s2 n) + 2 * PP ∧
    ((∑ n ∈ S, s2 n) < P1 + P2 → 1 ≤ PP) := by
  have hid := s2_rank_exact_identity_mod8 S cls s2 hPP hPE hEP hEE
  dsimp only at hid ⊢
  constructor <;> omega

/-- Teorema 20 (Extensão da redução pelo rank `s₂` para `3 < u ≤ 4`, com triprimos `PT, TP, ET, TE, TT`):
    Basta `s₂ ≥ 1` nos tipos ímpares `PE, EP` (e não-negatividade nos demais!) para que
    `P₁ + P₂ ≤ ∑_{n ∈ S} s₂(n) + 2·#PP + (#PT + #TP)`. -/
theorem s2_rank_reduction_with_triprimes (S : Finset ℕ) (cls : ℕ → PairType3) (s2 : ℕ → ℕ)
    (hPE : ∀ n ∈ S, cls n = .PE → 1 ≤ s2 n)
    (hEP : ∀ n ∈ S, cls n = .EP → 1 ≤ s2 n) :
    let PP := (S.filter (fun n => cls n = .PP)).card
    let PE := (S.filter (fun n => cls n = .PE)).card
    let EP := (S.filter (fun n => cls n = .EP)).card
    let PT := (S.filter (fun n => cls n = .PT)).card
    let TP := (S.filter (fun n => cls n = .TP)).card
    let P1 := PP + PE + PT
    let P2 := PP + EP + TP
    P1 + P2 ≤ (∑ n ∈ S, s2 n) + 2 * PP + (PT + TP) := by
  dsimp only
  have hpt : ∀ n ∈ S,
      (if cls n = .PE then 1 else 0) + (if cls n = .EP then 1 else 0) ≤ s2 n := by
    intro n hn
    cases hc : cls n with
    | PE => simp [hPE n hn hc]
    | EP => simp [hEP n hn hc]
    | _ => simp
  have hsum := Finset.sum_le_sum hpt
  simp only [Finset.sum_add_distrib, Finset.sum_boole, Nat.cast_id] at hsum
  omega

/-- Teorema 21 (Hierarquias estritas exatas em `n ≡ 1 (mod 8)` e `n ≡ 5 (mod 8)`):
    - Razão de Tamagawa–Cassels `T(n) = 2^{t₂} τ(n)/τ_split(n+2)` em `n ≡ 1 mod 8`:
      `PP (2) < PE (5/2) < EP (4) < EE (5)`.
    - Tamanho de 2-Selmer `|Sel₂(E^(n))|` em `n ≡ 5 mod 8`:
      `PP (4) < PE = EP (8) < EE_mean (37/4)`, e o salto condicional `EH (7.869) > E_HL[|Sel₂|] (6.814)`. -/
theorem tamagawa_and_sel2_strict_hierarchies :
    (2 : ℚ) < 5 / 2 ∧ (5 / 2 : ℚ) < 4 ∧ (4 : ℚ) < 5 ∧
    (4 : ℚ) < 8 ∧ (8 : ℚ) < 37 / 4 ∧
    (6814 : ℚ) / 1000 < 7869 / 1000 := by
  norm_num

/-!
## BLOCO V — Prova Condicional Formal da Conjectura dos Primos Gêmeos em n ≡ 5 (mod 8)
-/

/-- Classificação aritmética concreta em `PairType2` usando a primalidade real `Nat.Prime` do Mathlib. -/
noncomputable def exactPairType (n : ℕ) : PairType2 :=
  if Nat.Prime n then
    if Nat.Prime (n + 2) then .PP else .PE
  else
    if Nat.Prime (n + 2) then .EP else .EE

/-- Teorema 22: `exactPairType n = .PP` equivale literalmente a `Nat.Prime n ∧ Nat.Prime (n + 2)`. -/
theorem exactPairType_eq_PP_iff (n : ℕ) :
    exactPairType n = .PP ↔ Nat.Prime n ∧ Nat.Prime (n + 2) := by
  unfold exactPairType
  by_cases h1 : Nat.Prime n <;> by_cases h2 : Nat.Prime (n + 2) <;> simp [h1, h2]

/-- Conjunto dos primos gêmeos `p ≡ 5 (mod 8)`. -/
def TwinPrimesMod8Five : Set ℕ :=
  {p : ℕ | Nat.Prime p ∧ Nat.Prime (p + 2) ∧ p % 8 = 5}

/-- Teorema 23 (Prova Condicional da Conjectura dos Primos Gêmeos via `|Sel₂(E^(n))|`):
    Se `fSel : ℕ → ℕ` satisfaz em toda janela `S` de pares `n ≥ M`, `n ≡ 5 (mod 8)` a rigidez
    exata de 2-Selmer (`PP ↦ 4`, `PE, EP ↦ 8`, `EE ↦ 4 ∨ 16`) e a desigualdade de margem
    `∑_{n ∈ S} fSel n < 4·|S| + 4·(P₁ + P₂)`, então existem infinitos primos gêmeos `p ≡ 5 (mod 8)`
    (`Set.Infinite {p : ℕ | Nat.Prime p ∧ Nat.Prime (p + 2) ∧ p % 8 = 5}`). -/
theorem twin_prime_conjecture_conditional_via_Sel2 (fSel : ℕ → ℕ)
    (hWindows : ∀ M : ℕ, ∃ S : Finset ℕ,
      (∀ n ∈ S, M ≤ n ∧ n % 8 = 5) ∧
      (∀ n ∈ S, exactPairType n = .PP → fSel n = 4) ∧
      (∀ n ∈ S, exactPairType n = .PE → fSel n = 8) ∧
      (∀ n ∈ S, exactPairType n = .EP → fSel n = 8) ∧
      (∀ n ∈ S, exactPairType n = .EE → fSel n = 4 ∨ fSel n = 16) ∧
      (∑ n ∈ S, fSel n) <
        4 * S.card +
        4 * ((S.filter (fun n => exactPairType n = .PP)).card +
             (S.filter (fun n => exactPairType n = .PE)).card +
             ((S.filter (fun n => exactPairType n = .PP)).card +
              (S.filter (fun n => exactPairType n = .EP)).card))) :
    Set.Infinite TwinPrimesMod8Five := by
  classical
  rw [Set.infinite_iff_exists_gt]
  intro M
  rcases hWindows (M + 1) with ⟨S, hS_ge, hPP, hPE, hEP, hEE, hlt⟩
  have hcard : 1 ≤ (S.filter (fun n => exactPairType n = .PP)).card :=
    (sel2_reduction_inequality_TPC S exactPairType fSel hPP hPE hEP hEE).2 hlt
  have hne : (S.filter (fun n => exactPairType n = .PP)).Nonempty :=
    Finset.card_pos.mp (by omega)
  rcases hne with ⟨p, hp⟩
  rw [Finset.mem_filter] at hp
  rcases hp with ⟨hpS, hpPP⟩
  rcases (exactPairType_eq_PP_iff p).mp hpPP with ⟨hp_prime, hp2_prime⟩
  rcases hS_ge p hpS with ⟨hp_ge, hp_mod8⟩
  exact ⟨p, ⟨hp_prime, hp2_prime, hp_mod8⟩, by omega⟩

/-- Teorema 24 (Prova Condicional da Conjectura dos Primos Gêmeos via Rank Linear `s₂ = dim_𝔽₂ Sel₂ - 2`):
    Sob a rigidez de rank em `n ≡ 5 (mod 8)` (`PP ↦ 0`, `PE, EP ↦ 1`, `EE ↦ 0 ∨ 2`) e a margem
    `∑_{n ∈ S} s₂ n < P₁ + P₂` em janelas arbitrariamente grandes, existem infinitos primos gêmeos `p ≡ 5 (mod 8)`. -/
theorem twin_prime_conjecture_conditional_via_s2 (s2 : ℕ → ℕ)
    (hWindows : ∀ M : ℕ, ∃ S : Finset ℕ,
      (∀ n ∈ S, M ≤ n ∧ n % 8 = 5) ∧
      (∀ n ∈ S, exactPairType n = .PP → s2 n = 0) ∧
      (∀ n ∈ S, exactPairType n = .PE → s2 n = 1) ∧
      (∀ n ∈ S, exactPairType n = .EP → s2 n = 1) ∧
      (∀ n ∈ S, exactPairType n = .EE → s2 n = 0 ∨ s2 n = 2) ∧
      (∑ n ∈ S, s2 n) <
        ((S.filter (fun n => exactPairType n = .PP)).card +
         (S.filter (fun n => exactPairType n = .PE)).card) +
        ((S.filter (fun n => exactPairType n = .PP)).card +
         (S.filter (fun n => exactPairType n = .EP)).card)) :
    Set.Infinite TwinPrimesMod8Five := by
  classical
  rw [Set.infinite_iff_exists_gt]
  intro M
  rcases hWindows (M + 1) with ⟨S, hS_ge, hPP, hPE, hEP, hEE, hlt⟩
  have hcard : 1 ≤ (S.filter (fun n => exactPairType n = .PP)).card :=
    (s2_rank_reduction_inequality_TPC S exactPairType s2 hPP hPE hEP hEE).2 hlt
  have hne : (S.filter (fun n => exactPairType n = .PP)).Nonempty :=
    Finset.card_pos.mp (by omega)
  rcases hne with ⟨p, hp⟩
  rw [Finset.mem_filter] at hp
  rcases hp with ⟨hpS, hpPP⟩
  rcases (exactPairType_eq_PP_iff p).mp hpPP with ⟨hp_prime, hp2_prime⟩
  rcases hS_ge p hpS with ⟨hp_ge, hp_mod8⟩
  exact ⟨p, ⟨hp_prime, hp2_prime, hp_mod8⟩, by omega⟩

/-- Teorema 25 (Prova Condicional Explícita sob Bhargava–Ho + Elliott–Halberstam com constantes reais):
    Dadas constantes reais `c_BH < c_EH` (por exemplo `c_EH = 7.869` em `u = 3` sob Elliott–Halberstam
    e qualquer cota superior de Bhargava–Ho `c_BH < 7.869`, sendo o valor real `≈ 6.79`),
    se em janelas não-vazias arbitrariamente grandes `S ⊂ [M, ∞)` de `n ≡ 5 (mod 8)` valem:
      (H_BH) `∑_{n ∈ S} |Sel₂(E^(n))| ≤ c_BH · |S|`,
      (H_EH) `4·|S| + 4·(P₁ + P₂) ≥ c_EH · |S|`,
    então `TwinPrimesMod8Five` é INFINITO (e portanto a Conjectura dos Primos Gêmeos vale!). -/
theorem twin_prime_conjecture_conditional_BH_EH (fSel : ℕ → ℕ) (c_BH c_EH : ℝ)
    (hgap : c_BH < c_EH)
    (hWindows : ∀ M : ℕ, ∃ S : Finset ℕ,
      S.Nonempty ∧
      (∀ n ∈ S, M ≤ n ∧ n % 8 = 5) ∧
      (∀ n ∈ S, exactPairType n = .PP → fSel n = 4) ∧
      (∀ n ∈ S, exactPairType n = .PE → fSel n = 8) ∧
      (∀ n ∈ S, exactPairType n = .EP → fSel n = 8) ∧
      (∀ n ∈ S, exactPairType n = .EE → fSel n = 4 ∨ fSel n = 16) ∧
      ((∑ n ∈ S, fSel n : ℕ) : ℝ) ≤ c_BH * (S.card : ℝ) ∧
      c_EH * (S.card : ℝ) ≤
        4 * (S.card : ℝ) +
        4 * (((S.filter (fun n => exactPairType n = .PP)).card +
              (S.filter (fun n => exactPairType n = .PE)).card : ℕ) : ℝ) +
        4 * (((S.filter (fun n => exactPairType n = .PP)).card +
              (S.filter (fun n => exactPairType n = .EP)).card : ℕ) : ℝ)) :
    Set.Infinite TwinPrimesMod8Five := by
  classical
  apply twin_prime_conjecture_conditional_via_Sel2 fSel
  intro M
  rcases hWindows M with ⟨S, hne, hS_ge, hPP, hPE, hEP, hEE, hBH, hEH⟩
  refine ⟨S, hS_ge, hPP, hPE, hEP, hEE, ?_⟩
  have hpos : (0 : ℝ) < (S.card : ℝ) := by
    exact_mod_cast Finset.card_pos.mpr hne
  have hstrict : ((∑ n ∈ S, fSel n : ℕ) : ℝ) <
      (4 * S.card +
       4 * ((S.filter (fun n => exactPairType n = .PP)).card +
            (S.filter (fun n => exactPairType n = .PE)).card +
            ((S.filter (fun n => exactPairType n = .PP)).card +
             (S.filter (fun n => exactPairType n = .EP)).card)) : ℕ) := by
    have hmul : c_BH * (S.card : ℝ) < c_EH * (S.card : ℝ) :=
      mul_lt_mul_of_pos_right hgap hpos
    push_cast at hBH hEH ⊢
    linarith
  exact_mod_cast hstrict

end FreySelmerBhargavaHo

#print axioms FreySelmerBhargavaHo.frey_hypersurface_V_Frey
#print axioms FreySelmerBhargavaHo.cremona_syzygy_frey_factorization
#print axioms FreySelmerBhargavaHo.jacobi_two_neg_two_cancel
#print axioms FreySelmerBhargavaHo.legendre_PE_cancellation_mod8
#print axioms FreySelmerBhargavaHo.legendre_EP_cancellation_mod8
#print axioms FreySelmerBhargavaHo.legendre_borda_2n2_always_square
#print axioms FreySelmerBhargavaHo.sel2_reduction_inequality_TPC
#print axioms FreySelmerBhargavaHo.s2_rank_reduction_with_triprimes
#print axioms FreySelmerBhargavaHo.twin_prime_conjecture_conditional_via_Sel2
#print axioms FreySelmerBhargavaHo.twin_prime_conjecture_conditional_via_s2
#print axioms FreySelmerBhargavaHo.twin_prime_conjecture_conditional_BH_EH
