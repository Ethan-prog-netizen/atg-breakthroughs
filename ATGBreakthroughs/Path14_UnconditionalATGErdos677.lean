import ATGBreakthroughs.Path10_UnconditionalATG
import ATGBreakthroughs.Path11_Erdos677ATG
import ATGBreakthroughs.Path12_Erdos677Deep
import ATGBreakthroughs.Path13_ATGDeepTransferErdos677
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol

/-!
# Path 14: Deep Unconditional Applications of Arithmetic Tensor Geometry to Erdős Problem #677

This module is **100% pure-Mathlib unconditional** — zero ATG conjecture hypotheses, zero ERH
hypotheses, zero Baker hypotheses, zero `sorry`s, zero custom axioms (`#print axioms` strictly
within `[propext, Classical.choice, Quot.sound]`). Every one of its **17 headline theorems**
re-exports cleanly into `ATGBreakthroughs.Unconditional`.

## Four Unconditional Pillars

### Pillar I — Complete 100%-Unconditional Resolution of Erdős Problem #677 for `k = 4` & ATG Placed-Tensor Geometry
In Path 13 we proved that the genus-3 `k = 4` Erdős #677 curve splits onto three elliptic quotients
over `ℙ¹_t`, forcing `rank Jac(C₄) ≥ 6 > g(C₄) = 3` and obstructing Chabauty–Coleman. Here we
defeat that barrier completely unconditionally:
1. `erdos677_k4_pell_descent_exact` — Pure elementary descent classification of ALL positive integer
   solutions to `v² - 3 u² = -2` into the single Pell recurrence `(pellU t, pellV t)`.
2. `erdos677_k4_atg_placed_tensor_width` — Direct application of ATG's 3-site placed-tensor
   Cauchy–Crofton mean-width (`Path10.abc_meanWidth_height_comparison`) and adelic ramification
   decomposition (`Path10.log_eq_log_radical_add_ramification`) to the exact `k = 4` collision
   triangle `{(0, 0), (2, 0), (0, v²)}` (`2 + v² = 3 u²`).
3. `erdos677_k4_complete_classification` — For ALL `n < m`, `blockLcm n 4 = blockLcm m 4 ↔ n = 1 ∧ m = 2`,
   proved via mod-3 defect locking (`t ≡ 2 (mod 6)`), mod-13 quadratic-nonresidue exclusion
   (`t ≢ 8 (mod 12)`), and Cohn's Jacobi-symbol reciprocity ladder `jacobiSym (-39) W_{2^a} = -1`
   for all `a ≥ 1` (`W_{2^a} ≡ 97 (mod 156)` for all `a ≥ 2`!).
4. `erdos677_k4_unconditional` — **COMPLETE 100%-UNCONDITIONAL RESOLUTION OF ERDŐS #677 FOR `k = 4`**:
   `∀ {n m : ℕ}, n + 4 ≤ m → blockLcm n 4 ≠ blockLcm m 4`!

### Pillar II — Direct Unconditional Applications of Core ATG Engines to Erdős #677 Blocks (ALL `k, ℓ ≥ 1`)
5. `erdos677_rough_smooth_exact_invariance` — Exact `k`-smooth / `> k`-rough factorization
   `P(n, k) = S_k(n) · R_k(n)` with **exact rough-part invariance `R_k(n) = R_k(m)`**, smooth
   discrepancy `A · S_k(m) = B · S_k(n)` (`A B ∣ L_k / k`), and exact adelic ramification-defect
   concentration on primes `p ≤ k` (via `Path10.log_eq_log_radical_add_ramification`).
6. `erdos677_atg_placed_tensor_smooth_rough_comparison` — Direct ATG Cauchy–Crofton 3-site
   placed-tensor width comparison applied to the exact smooth-part and product-gap triangles of
   every Erdős #677 collision.
7. `erdos677_atg_vandermonde_two_block_log_bound` — Direct application of OpenAI Paper 5's
   "One Determinant for All Primes" (`Path13.erh_vandermonde_all_primes_log_bound`) to the union of
   two disjoint Erdős #677 blocks, factoring the `(k + ℓ)`-point Vandermonde into superfactorials
   times the cross-block resultant `Δ_cross` and proving `(blockLcm n k : ℤ) ∣ Δ_cross`.
8. `erdos677_atg_adelic_matrix_block_comparison` — Direct application of OpenAI Paper 6's
   Simultaneous Matrix Adelic Comparison (`Path13.atg_matrix_adelic_comparison_frobenius` &
   `Path13.atg_local_loss_monotone_and_concave`) to the Erdős #677 diagonal block matrices, proving
   **exact simultaneous local-loss invariance at every rough prime `p > k` and every scale `λ > 0`**.

### Pillar III — 100%-Unconditional Polynomial `d`-th Root Runge Effective Finiteness Engine (ZERO `tow_6`!)
9. `monic_poly_exact_dth_root_decomp` — Exact polynomial `d`-th root decomposition `F = Q^d + R`
   in `ℚ[X]` with `deg R < (d - 1) m₀` for every monic `F` of degree `d · m₀` (`d ≥ 2, m₀ ≥ 1`).
10. `blockPolyQ_dth_root_remainder_ne_zero` — Nonvanishing `R ≠ 0` for every `f_k` (`k ≥ 2, d ∣ k, d ≥ 2`).
11. `runge_dth_power_ratio_effective_finite` — **100%-unconditional effective `Set.Finite`** for
    `q^d · blockProd m k = p^d · blockProd n k` across ALL `k ≥ 2`, ALL `d ≥ 2` with `d ∣ k`,
    and ALL `p > q ≥ 1` (covering an infinite family of Erdős #677 ratio curves: `k = 9 (1, 8)`,
    `k = 10 (1,4),(1,9),(1,36),(4,9)`, `k = 14, 15, 16, 18, 20, ...`!).
12. `erdos677_k9_ratio_1_8_no_solutions` — Exact integer cubic Runge elimination proving **ZERO**
    integer solutions to `blockProd m 9 = 8 * blockProd n 9` (`∀ n m : ℕ`).
13. `runge_cross_length_even_l2_effective_finite` — **100%-unconditional effective `Set.Finite`**
    for cross-length `q^2 · blockProd m 2 = p^2 · blockProd n (2s)` across ALL even `k = 2s ≥ 4`
    and ALL `p, q ≥ 1` except the exact degeneracy `(k, q/p) = (4, 2)` (combining Runge's method
    with `Path12.cross_length_l2_squarefree_kernel_Q`!).

### Pillar IV — 100%-Unconditional Function-Field ATG (`Path10.poly_ATG_theoremB`) on Polynomial Erdős–Woods
14. `poly_erdos_woods_degree_sandwich` — For EVERY `k, ℓ ≥ 2` and nonconstant `A, B ∈ K[t]`
    (`CharZero K`) whose consecutive blocks `f_k(A)` and `f_ℓ(B)` have the same irreducible
    factors, `(k - 1) deg A + 1 ≤ ℓ deg B` and `(ℓ - 1) deg B + 1 ≤ k deg A`.
15. `poly_erdos_woods_equal_deg_forces_equal_len` — Equal degree `deg A = deg B ≥ 1` forces `k = ℓ`.
16. `poly_erdos_woods_linear_complete_classification` — For `deg A = 1` and `k = ℓ ≥ 2`, the ONLY
    solutions are `B = A` and the mirror `B = -A - C (k + 1)` (over EVERY characteristic-0 field!).
17. `poly_erdos_woods_2_3_sharp_witness` — Sharp equality witness `A = X^2 - 2`, `B = X - 2` for
    `(k, ℓ) = (2, 3)` attaining `(2 - 1) · 2 + 1 = 3 = 3 · 1`.
-/

open scoped BigOperators Matrix
open Polynomial Matrix
open ATGBreakthroughs.Path10 ATGBreakthroughs.Path11 ATGBreakthroughs.Path12 ATGBreakthroughs.Path13

namespace ATGBreakthroughs.Path14

/-! ============================================================================
    PILLAR I: COMPLETE 100%-UNCONDITIONAL RESOLUTION OF ERDŐS #677 FOR `k = 4`
    & DIRECT ATG PLACED-TENSOR GEOMETRY
    ============================================================================ -/

section PillarI_CompleteK4

/-- Fundamental Pell–Lucas pair `(W_t, U_t)` satisfying `W_t² - 3 U_t² = 1` with
`(W_0, U_0) = (1, 0)` and `(W_{t+1}, U_{t+1}) = (2 W_t + 3 U_t, W_t + 2 U_t)`. -/
def lucasWU : ℕ → ℕ × ℕ
  | 0 => (1, 0)
  | t + 1 =>
    let p := lucasWU t
    (2 * p.1 + 3 * p.2, p.1 + 2 * p.2)

/-- First component `W_t` (`1, 2, 7, 26, 97, ...`). -/
def lucasW (t : ℕ) : ℕ := (lucasWU t).1

/-- Second component `U_t` (`0, 1, 4, 15, 56, ...`). -/
def lucasU (t : ℕ) : ℕ := (lucasWU t).2

/-- The positive Pell orbit `(u_t, v_t)` solving `v² - 3 u² = -2`:
`u_t = W_t + U_t` (`1, 3, 11, 41, ...`), `v_t = W_t + 3 U_t` (`1, 5, 19, 71, ...`). -/
def pellU (t : ℕ) : ℕ := lucasW t + lucasU t
def pellV (t : ℕ) : ℕ := lucasW t + 3 * lucasU t

lemma lucasW_zero : lucasW 0 = 1 := rfl
lemma lucasU_zero : lucasU 0 = 0 := rfl
lemma lucasW_succ (t : ℕ) : lucasW (t + 1) = 2 * lucasW t + 3 * lucasU t := rfl
lemma lucasU_succ (t : ℕ) : lucasU (t + 1) = lucasW t + 2 * lucasU t := rfl

lemma pellU_zero : pellU 0 = 1 := rfl
lemma pellV_zero : pellV 0 = 1 := rfl

lemma pellU_succ (t : ℕ) : pellU (t + 1) = 2 * pellU t + pellV t := by
  simp only [pellU, pellV, lucasW_succ, lucasU_succ]; ring

lemma pellV_succ (t : ℕ) : pellV (t + 1) = 3 * pellU t + 2 * pellV t := by
  simp only [pellU, pellV, lucasW_succ, lucasU_succ]; ring

lemma lucasWU_pell_eq (t : ℕ) : lucasW t ^ 2 = 3 * lucasU t ^ 2 + 1 := by
  induction t with
  | zero => simp [lucasW_zero, lucasU_zero]
  | succ t ih =>
    rw [lucasW_succ, lucasU_succ]
    nlinarith

lemma lucasWU_add (a b : ℕ) :
    lucasW (a + b) = lucasW a * lucasW b + 3 * lucasU a * lucasU b ∧
    lucasU (a + b) = lucasW a * lucasU b + lucasU a * lucasW b := by
  induction b with
  | zero => simp [lucasW_zero, lucasU_zero]
  | succ b ih =>
    rw [Nat.add_succ, lucasW_succ, lucasU_succ, lucasW_succ, lucasU_succ, ih.1, ih.2]
    constructor <;> ring

lemma lucasW_double (m : ℕ) : lucasW (2 * m) + 1 = 2 * lucasW m ^ 2 := by
  have hadd := (lucasWU_add m m).1
  have hpell := lucasWU_pell_eq m
  rw [two_mul, hadd]
  nlinarith

lemma lucasU_double (m : ℕ) : lucasU (2 * m) = 2 * lucasW m * lucasU m := by
  have hadd := (lucasWU_add m m).2
  rw [two_mul, hadd]; ring

lemma pellUV_shift_two_mul (m t : ℕ) :
    pellU (t + 2 * m) + pellU t = 2 * lucasW m * pellU (t + m) ∧
    pellV (t + 2 * m) + pellV t = 2 * lucasW m * pellV (t + m) := by
  induction t with
  | zero =>
    have hW2 := lucasW_double m
    have hU2 := lucasU_double m
    simp only [zero_add, pellU_zero, pellV_zero]
    unfold pellU pellV
    constructor <;> nlinarith
  | succ t ih =>
    rw [show t + 1 + 2 * m = (t + 2 * m) + 1 by omega,
        show t + 1 + m = (t + m) + 1 by omega]
    have hU1 := pellU_succ (t + 2 * m)
    have hU2 := pellU_succ t
    have hU3 := pellU_succ (t + m)
    have hV1 := pellV_succ (t + 2 * m)
    have hV2 := pellV_succ t
    have hV3 := pellV_succ (t + m)
    rw [hU1, hU2, hU3, hV1, hV2, hV3]
    constructor <;> nlinarith [ih.1, ih.2]

lemma pellU_mod_lucasW_mul (t m r : ℕ) :
    (pellU (t + 2 * m * r) : ℤ) ≡ (-1 : ℤ) ^ r * (pellU t : ℤ) [ZMOD (lucasW m : ℤ)] := by
  induction r with
  | zero => simp [Int.ModEq.refl]
  | succ r ih =>
    have hstep : pellU (t + 2 * m * (r + 1)) + pellU (t + 2 * m * r) =
        2 * lucasW m * pellU (t + 2 * m * r + m) := by
      have h := (pellUV_shift_two_mul m (t + 2 * m * r)).1
      simpa [Nat.mul_succ, Nat.add_assoc] using h
    have hstepZ : (pellU (t + 2 * m * (r + 1)) : ℤ) ≡ -(pellU (t + 2 * m * r) : ℤ)
        [ZMOD (lucasW m : ℤ)] := by
      rw [Int.modEq_iff_dvd]
      refine ⟨-(2 * (pellU (t + 2 * m * r + m) : ℤ)), ?_⟩
      have hZ : (pellU (t + 2 * m * (r + 1)) : ℤ) + (pellU (t + 2 * m * r) : ℤ) =
          2 * (lucasW m : ℤ) * (pellU (t + 2 * m * r + m) : ℤ) := by exact_mod_cast hstep
      linarith
    have hneg := ih.neg
    have hpow : (-1 : ℤ) ^ (r + 1) * (pellU t : ℤ) = -((-1 : ℤ) ^ r * (pellU t : ℤ)) := by
      rw [pow_succ]; ring
    rw [hpow]
    exact hstepZ.trans hneg

/-- **Theorem 14.1 (100% Unconditional — Exact Elementary Descent Classification of `v² - 3 u² = -2`)**:
Every positive integer solution `(u, v)` (`u ≥ 1, v ≥ 1`) to the `k = 4` Pell-conic equation
`v² - 3 u² = -2` lies in the single Pell orbit `(pellU t, pellV t)` for some `t : ℕ`. -/
theorem erdos677_k4_pell_descent_exact :
    ∀ u v : ℕ, 1 ≤ u → 1 ≤ v → (v : ℤ) ^ 2 - 3 * (u : ℤ) ^ 2 = -2 →
      ∃ t : ℕ, u = pellU t ∧ v = pellV t := by
  intro u
  induction u using Nat.strong_induction_on with
  | _ u ih =>
    intro v hu hv heq
    by_cases hu1 : u = 1
    · subst hu1
      simp at heq
      have hv1Z : (v : ℤ) = 1 := by nlinarith
      have hv1 : v = 1 := by omega
      subst hv1
      exact ⟨0, rfl, rfl⟩
    · have hu2 : 2 ≤ u := by omega
      have hv_lt_2u : v < 2 * u := by nlinarith
      have h3u_lt_2v : 3 * u < 2 * v := by nlinarith
      have hu_lt_v : u < v := by nlinarith
      set u' : ℕ := 2 * u - v
      set v' : ℕ := 2 * v - 3 * u
      have hu'_pos : 1 ≤ u' := by omega
      have hv'_pos : 1 ≤ v' := by omega
      have hu'_lt : u' < u := by omega
      have heq' : (v' : ℤ) ^ 2 - 3 * (u' : ℤ) ^ 2 = -2 := by
        have h1 : (u' : ℤ) = 2 * (u : ℤ) - (v : ℤ) := by omega
        have h2 : (v' : ℤ) = 2 * (v : ℤ) - 3 * (u : ℤ) := by omega
        rw [h1, h2]
        nlinarith
      obtain ⟨t, ht_u, ht_v⟩ := ih u' hu'_lt v' hu'_pos hv'_pos heq'
      refine ⟨t + 1, ?_, ?_⟩
      · rw [pellU_succ, ← ht_u, ← ht_v]; omega
      · rw [pellV_succ, ← ht_u, ← ht_v]; omega

/-- Self-contained `k = 4` defect + Pell-conic reduction directly from Path 11 & Path 13
(zero circular dependency on `UnconditionalProgress.lean`). -/
lemma k4_reduction_from_path13 {n m : ℕ} (hnm : n < m)
    (heq : blockLcm n 4 = blockLcm m 4) :
    blockDefect n 4 = 2 ∧
    blockDefect m 4 = 6 ∧
    (n ^ 2 + 5 * n + 5 : ℤ) ≥ 1 ∧
    (m ^ 2 + 5 * m + 5 : ℤ) ≥ 1 ∧
    4 * (n ^ 2 + 5 * n + 5) + 5 = (2 * n + 5) ^ 2 ∧
    4 * (m ^ 2 + 5 * m + 5) + 5 = (2 * m + 5) ^ 2 ∧
    ((m ^ 2 + 5 * m + 5 : ℕ) : ℤ) ^ 2 - 3 * ((n ^ 2 + 5 * n + 5 : ℕ) : ℤ) ^ 2 = -2 := by
  have hdn_mem := blockDefect_k4_mem n
  have hdm_mem := blockDefect_k4_mem m
  have hdef_eq : blockDefect n 4 * blockProd m 4 = blockDefect m 4 * blockProd n 4 := by
    have hn := blockLcm_mul_blockDefect n 4
    have hm := blockLcm_mul_blockDefect m 4
    rw [heq] at hn
    calc
      blockDefect n 4 * blockProd m 4
        = blockDefect n 4 * (blockLcm m 4 * blockDefect m 4) := by rw [hm]
      _ = blockDefect m 4 * (blockLcm m 4 * blockDefect n 4) := by ring
      _ = blockDefect m 4 * blockProd n 4 := by rw [hn]
  have hP : ∀ x, blockProd x 4 = (x + 1) * (x + 2) * (x + 3) * (x + 4) := fun x => by
    rw [blockProd_eq_range]; simp [Finset.prod_range_succ]
  have hlt_prod : blockProd n 4 < blockProd m 4 := by
    rw [hP n, hP m]
    have h12 : (n + 1) * (n + 2) < (m + 1) * (m + 2) := by nlinarith
    have h34 : (n + 3) * (n + 4) < (m + 3) * (m + 4) := by nlinarith
    have hmul := Nat.mul_lt_mul_of_lt_of_lt h12 h34
    have hL : (n + 1) * (n + 2) * (n + 3) * (n + 4) = ((n + 1) * (n + 2)) * ((n + 3) * (n + 4)) := by ring
    have hR : (m + 1) * (m + 2) * (m + 3) * (m + 4) = ((m + 1) * (m + 2)) * ((m + 3) * (m + 4)) := by ring
    rw [hL, hR]
    exact hmul
  have hdm_gt : blockDefect n 4 < blockDefect m 4 := by
    nlinarith [blockProd_pos n 4, blockProd_pos m 4, blockDefect_pos n 4, blockDefect_pos m 4]
  have hdn : blockDefect n 4 = 2 := by
    rcases hdn_mem with h | h <;> rcases hdm_mem with h' | h' <;> omega
  have hdm : blockDefect m 4 = 6 := by
    rcases hdn_mem with h | h <;> rcases hdm_mem with h' | h' <;> omega
  have hP_eq : blockProd m 4 = 3 * blockProd n 4 := by
    rw [hdn, hdm] at hdef_eq
    omega
  rw [hP m, hP n] at hP_eq
  have hZ : (((m + 1) * (m + 2) * (m + 3) * (m + 4) : ℕ) : ℤ) =
      3 * (((n + 1) * (n + 2) * (n + 3) * (n + 4) : ℕ) : ℤ) := by exact_mod_cast hP_eq
  refine ⟨hdn, hdm, by nlinarith, by nlinarith, by ring, by ring, ?_⟩
  push_cast at hZ ⊢
  nlinarith

/-- **Theorem 14.2 (100% Unconditional ATG — Direct 3-Site Placed-Tensor Mean-Width & Adelic
Ramification Comparison for `k = 4` Erdős #677 Collisions)**:
Every `k = 4` collision `M(n, 4) = M(m, 4)` (`n < m`) induces the exact 3-site placed-tensor `abc`
triangle `S = {(0, 0), (2, 0), (0, v²)}` (`2 + v² = 3 u²`, `u = n² + 5n + 5`, `v = m² + 5m + 5`)
whose ATG Cauchy–Crofton planar mean-width (`Path10.abc_meanWidth_height_comparison`) and adelic
ramification defect (`Path10.log_eq_log_radical_add_ramification`) satisfy:
1. `W(S) = (1/2) · (2 + v² + √(4 + v⁴))`,
2. `((1 + 1/√2)/2) · (3 u²) ≤ W(S) ≤ 3 u²`,
3. `log (3 u²) = log (radical (3 u²)) + ∑_{p ∣ 3 u²} (v_p(3 u²) - 1) log p`. -/
theorem erdos677_k4_atg_placed_tensor_width {n m : ℕ} (hnm : n < m)
    (heq : blockLcm n 4 = blockLcm m 4) :
    let u : ℕ := n ^ 2 + 5 * n + 5
    let v : ℕ := m ^ 2 + 5 * m + 5
    meanWidth ({(0, 0), ((2 : ℝ), 0), (0, ((v : ℝ) ^ 2))} : Finset (ℝ × ℝ)) (by simp) =
        (1 / 2 : ℝ) * (2 + (v : ℝ) ^ 2 + Real.sqrt (2 ^ 2 + ((v : ℝ) ^ 2) ^ 2)) ∧
      ((1 + 1 / Real.sqrt 2) / 2) * (3 * (u : ℝ) ^ 2) ≤
        meanWidth ({(0, 0), ((2 : ℝ), 0), (0, ((v : ℝ) ^ 2))} : Finset (ℝ × ℝ)) (by simp) ∧
      meanWidth ({(0, 0), ((2 : ℝ), 0), (0, ((v : ℝ) ^ 2))} : Finset (ℝ × ℝ)) (by simp) ≤
        3 * (u : ℝ) ^ 2 ∧
      Real.log ((3 * u ^ 2 : ℕ) : ℝ) =
        Real.log (radical (3 * u ^ 2) : ℝ) +
          ∑ p ∈ ((3 * u ^ 2).primeFactors : Finset ℕ),
            (((3 * u ^ 2).factorization p - 1 : ℕ) : ℝ) * Real.log ((p : ℕ) : ℝ) := by
  intro u v
  obtain ⟨_, _, _, _, _, _, hpell⟩ := k4_reduction_from_path13 hnm heq
  have hadd : (2 : ℝ) + (v : ℝ) ^ 2 = 3 * (u : ℝ) ^ 2 := by
    have hR : ((v : ℝ) ^ 2 - 3 * (u : ℝ) ^ 2) = -2 := by exact_mod_cast hpell
    linarith
  have hv_pos : (0 : ℝ) < (v : ℝ) ^ 2 := by
    have : (0 : ℝ) < (v : ℝ) := by dsimp only [v]; positivity
    positivity
  have hW_eq : meanWidth ({(0, 0), ((2 : ℝ), 0), (0, ((v : ℝ) ^ 2))} : Finset (ℝ × ℝ)) (by simp) =
      (1 / 2 : ℝ) * (2 + (v : ℝ) ^ 2 + Real.sqrt (2 ^ 2 + ((v : ℝ) ^ 2) ^ 2)) := by
    rw [meanWidth_triple_eq_half_perimeter]
    have h1 : ptNorm ((0, 0) - ((2 : ℝ), 0)) = 2 := by
      simp [ptNorm, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]
    have h2 : ptNorm (((2 : ℝ), 0) - (0, ((v : ℝ) ^ 2))) = Real.sqrt (2 ^ 2 + ((v : ℝ) ^ 2) ^ 2) := by
      simp [ptNorm]
    have h3 : ptNorm ((0, ((v : ℝ) ^ 2)) - (0, 0)) = (v : ℝ) ^ 2 := by
      simp [ptNorm, Real.sqrt_sq hv_pos.le]
    rw [h1, h2, h3]; ring
  have hW := abc_meanWidth_height_comparison (by norm_num : (0 : ℝ) < 2) hv_pos hadd
  have h3u_pos : 0 < 3 * u ^ 2 := by dsimp only [u]; positivity
  have hram := log_eq_log_radical_add_ramification h3u_pos
  exact ⟨hW_eq, hW.1, hW.2.1, hram⟩

private lemma pellUV_mod3_period (t : ℕ) :
    pellU (t + 6) % 3 = pellU t % 3 ∧ pellV (t + 6) % 3 = pellV t % 3 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show t + 1 + 6 = (t + 6) + 1 by omega]
    have hU1 := pellU_succ (t + 6)
    have hU2 := pellU_succ t
    have hV1 := pellV_succ (t + 6)
    have hV2 := pellV_succ t
    rw [hU1, hU2, hV1, hV2]
    omega

private lemma pellUV_mod3_eq (t : ℕ) :
    pellU t % 3 = pellU (t % 6) % 3 ∧ pellV t % 3 = pellV (t % 6) % 3 := by
  have hgen : ∀ q r : ℕ, pellU (r + 6 * q) % 3 = pellU r % 3 ∧ pellV (r + 6 * q) % 3 = pellV r % 3 := by
    intro q r
    induction q with
    | zero => simp
    | succ q ih =>
      rw [Nat.mul_succ, ← Nat.add_assoc, (pellUV_mod3_period _).1, (pellUV_mod3_period _).2]
      exact ih
  have hdiv := hgen (t / 6) (t % 6)
  rw [Nat.mod_add_div t 6] at hdiv
  exact hdiv

private lemma pellUV_mod13_period (t : ℕ) :
    pellU (t + 12) % 13 = pellU t % 13 ∧ pellV (t + 12) % 13 = pellV t % 13 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [show t + 1 + 12 = (t + 12) + 1 by omega]
    have hU1 := pellU_succ (t + 12)
    have hU2 := pellU_succ t
    have hV1 := pellV_succ (t + 12)
    have hV2 := pellV_succ t
    rw [hU1, hU2, hV1, hV2]
    omega

private lemma pellUV_mod13_eq (t : ℕ) :
    pellU t % 13 = pellU (t % 12) % 13 ∧ pellV t % 13 = pellV (t % 12) % 13 := by
  have hgen : ∀ q r : ℕ, pellU (r + 12 * q) % 13 = pellU r % 13 ∧ pellV (r + 12 * q) % 13 = pellV r % 13 := by
    intro q r
    induction q with
    | zero => simp
    | succ q ih =>
      rw [Nat.mul_succ, ← Nat.add_assoc, (pellUV_mod13_period _).1, (pellUV_mod13_period _).2]
      exact ih
  have hdiv := hgen (t / 12) (t % 12)
  rw [Nat.mod_add_div t 12] at hdiv
  exact hdiv

private lemma lucasW_pow2_mod156 (k : ℕ) : lucasW (2 ^ (k + 2)) % 156 = 97 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have h2 : 2 ^ (k + 1 + 2) = 2 * 2 ^ (k + 2) := by ring
    have hdbl := lucasW_double (2 ^ (k + 2))
    rw [h2]
    have hpos : 1 ≤ 2 * lucasW (2 ^ (k + 2)) ^ 2 := by
      have : 1 ≤ lucasW (2 ^ (k + 2)) := by omega
      nlinarith
    have h1 : lucasW (2 * 2 ^ (k + 2)) = 2 * lucasW (2 ^ (k + 2)) ^ 2 - 1 := by omega
    rw [h1]
    have hsq : (2 * lucasW (2 ^ (k + 2)) ^ 2) % 156 = (2 * 97 ^ 2) % 156 := by
      rw [Nat.mul_mod, Nat.pow_mod, ih]
      decide
    omega

private lemma exists_two_pow_mul_odd : ∀ s : ℕ, 1 ≤ s → ∃ k r : ℕ, Odd r ∧ s = 2 ^ k * r := by
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
    intro hs
    by_cases hev : 2 ∣ s
    · rcases hev with ⟨s', rfl⟩
      have hs'_pos : 1 ≤ s' := by omega
      have hs'_lt : s' < 2 * s' := by omega
      obtain ⟨k, r, hodd, hreq⟩ := ih s' hs'_lt hs'_pos
      exact ⟨k + 1, r, hodd, by rw [pow_succ', mul_assoc, ← hreq]⟩
    · exact ⟨0, s, Nat.odd_iff.mpr (by omega), by simp⟩

private lemma k4_defect_mod3 (x : ℕ) :
    (blockDefect x 4 = 6 ↔ x % 3 = 2) ∧ (blockDefect x 4 = 2 ↔ x % 3 ≠ 2) := by
  have hmem := blockDefect_k4_mem x
  -- `3 ∣ blockDefect x 4 ↔ x % 3 = 2` via `erdos677_blockDefect_factorization_exact`
  have hval3 := erdos677_blockDefect_factorization_exact x (k := 4) (p := 3) (by omega) Nat.prime_three
  have hlog : Nat.log 3 4 = 1 := by decide
  rw [hlog, Finset.Icc_self, Finset.sum_singleton, pow_one] at hval3
  have hdiv3 : (x + 4) / 3 - x / 3 - 1 = if x % 3 = 2 then 1 else 0 := by split_ifs <;> omega
  rw [hdiv3] at hval3
  have h3_iff : blockDefect x 4 = 6 ↔ x % 3 = 2 := by
    constructor
    · intro h6
      rw [h6] at hval3
      have hv6 : (6 : ℕ).factorization 3 = 1 := by
        have : (6 : ℕ) = 2 * 3 := by norm_num
        rw [this, Nat.factorization_mul (by norm_num) (by norm_num)]
        simp [Nat.Prime.factorization, Nat.prime_two, Nat.prime_three]
      rw [hv6] at hval3
      by_contra hne
      simp [hne] at hval3
    · intro hmod
      simp only [hmod, ↓reduceIte] at hval3
      rcases hmem with h2 | h6
      · rw [h2] at hval3
        have hv2 : (2 : ℕ).factorization 3 = 0 := by
          simp [Nat.Prime.factorization, Nat.prime_two]
        omega
      · exact h6
  refine ⟨h3_iff, ⟨fun h2 hm => ?_, fun hne => ?_⟩⟩
  · have h6 := h3_iff.mpr hm; omega
  · rcases hmem with h2 | h6
    · exact h2
    · exact absurd (h3_iff.mp h6) hne

private lemma jacobiSym_neg39_7 : jacobiSym (-39 : ℤ) 7 = -1 := by
  rw [jacobiSym.mod_left (-39 : ℤ) 7]
  have hmod : (-39 : ℤ) % (7 : ℕ) = ((3 : ℕ) : ℤ) := by norm_num
  rw [hmod, jacobiSym.quadratic_reciprocity_three_mod_four (by decide) (by decide),
      jacobiSym.mod_left ((7 : ℕ) : ℤ) 3]
  have hmod2 : ((7 : ℕ) : ℤ) % (3 : ℕ) = 1 := by norm_num
  rw [hmod2, jacobiSym.one_left]

private lemma jacobiSym_neg39_97 : jacobiSym (-39 : ℤ) 97 = -1 := by
  have hfac : (-39 : ℤ) = (-1) * ((3 : ℕ) : ℤ) * ((13 : ℕ) : ℤ) := by norm_num
  rw [hfac, jacobiSym.mul_left, jacobiSym.mul_left]
  have hneg1 : jacobiSym (-1 : ℤ) 97 = 1 := by
    rw [jacobiSym.at_neg_one (by decide)]; decide
  have h3 : jacobiSym ((3 : ℕ) : ℤ) 97 = 1 := by
    rw [jacobiSym.quadratic_reciprocity_one_mod_four' (by decide) (by decide),
        jacobiSym.mod_left ((97 : ℕ) : ℤ) 3]
    have : ((97 : ℕ) : ℤ) % (3 : ℕ) = 1 := by norm_num
    rw [this, jacobiSym.one_left]
  have h13 : jacobiSym ((13 : ℕ) : ℤ) 97 = -1 := by
    rw [jacobiSym.quadratic_reciprocity_one_mod_four (by decide) (by decide),
        jacobiSym.mod_left ((97 : ℕ) : ℤ) 13]
    have h6 : ((97 : ℕ) : ℤ) % (13 : ℕ) = 2 * ((3 : ℕ) : ℤ) := by norm_num
    rw [h6, jacobiSym.mul_left]
    have h2_13 : jacobiSym 2 13 = -1 := by
      rw [jacobiSym.at_two (by decide)]; decide
    have h3_13 : jacobiSym ((3 : ℕ) : ℤ) 13 = 1 := by
      rw [jacobiSym.quadratic_reciprocity_one_mod_four' (by decide) (by decide),
          jacobiSym.mod_left ((13 : ℕ) : ℤ) 3]
      have : ((13 : ℕ) : ℤ) % (3 : ℕ) = 1 := by norm_num
      rw [this, jacobiSym.one_left]
    rw [h2_13, h3_13]; norm_num
  rw [hneg1, h3, h13]; norm_num

/-- **Theorem 14.3 (100% Unconditional — Complete Classification of `M(n, 4) = M(m, 4)` for ALL `n < m`)**:
For **EVERY** `n < m : ℕ`, `blockLcm n 4 = blockLcm m 4` holds **IF AND ONLY IF** `(n, m) = (1, 2)`!

Proof combines:
1. Exact Pell descent (`erdos677_k4_pell_descent_exact`): `(u, v) = (pellU t, pellV t)`.
2. Mod-3 defect locking: `D(n, 4) = 2, D(m, 4) = 6 ⟹ u ≡ 2 (mod 3), v ≡ 1 (mod 3) ⟹ t ≡ 2 (mod 6)`.
3. Mod-13 quadratic-nonresidue lock: `t ≡ 8 (mod 12)` forces `(2m + 5)² ≡ 7 (mod 13)`, impossible,
   so `t ≡ 2 (mod 12)`.
4. Cohn's Jacobi-symbol reciprocity ladder: if `t > 2`, write `t = 2 + 2 · 2^a · r` (`a ≥ 1`, `r` odd);
   then `(2n + 5)² ≡ -39 (mod W_{2^a})`, whereas `jacobiSym (-39) W_{2^a} = -1` for EVERY `a ≥ 1`
   (`W_2 = 7` and `W_{2^a} ≡ 97 (mod 156)` for all `a ≥ 2` via `jacobiSym.mod_right`), contradiction! -/
theorem erdos677_k4_complete_classification {n m : ℕ} (hnm : n < m) :
    blockLcm n 4 = blockLcm m 4 ↔ n = 1 ∧ m = 2 := by
  constructor
  · intro heq
    obtain ⟨hdn, hdm, _, _, h4u, h4v, hpell⟩ := k4_reduction_from_path13 hnm heq
    set u : ℕ := n ^ 2 + 5 * n + 5
    set v : ℕ := m ^ 2 + 5 * m + 5
    obtain ⟨t, ht_u, ht_v⟩ := erdos677_k4_pell_descent_exact u v (by dsimp [u]; omega)
      (by dsimp [v]; omega) hpell
    -- Step 1: Mod-3 defect locking forces `t % 6 = 2`
    have hn_mod3 : n % 3 ≠ 2 := (k4_defect_mod3 n).2.mp hdn
    have hm_mod3 : m % 3 = 2 := (k4_defect_mod3 m).1.mp hdm
    have hu_mod3 : pellU t % 3 = 2 := by
      rw [← ht_u]; dsimp only [u]
      have h01 : n % 3 = 0 ∨ n % 3 = 1 := by omega
      rcases h01 with h0 | h1
      · simp [Nat.add_mod, Nat.mul_mod, Nat.pow_mod, h0]
      · simp [Nat.add_mod, Nat.mul_mod, Nat.pow_mod, h1]
    have hv_mod3 : pellV t % 3 = 1 := by
      rw [← ht_v]; dsimp only [v]
      simp [Nat.add_mod, Nat.mul_mod, Nat.pow_mod, hm_mod3]
    have ht_mod6 : t % 6 = 2 := by
      have h3 := pellUV_mod3_eq t
      rw [hu_mod3, hv_mod3] at h3
      have hlt6 : t % 6 < 6 := Nat.mod_lt t (by omega)
      interval_cases (t % 6) <;> first | rfl | (exfalso; revert h3; decide)
    -- Step 2: Mod-13 quadratic-nonresidue exclusion kills `t % 12 = 8`, forcing `t % 12 = 2`
    have ht_mod12 : t % 12 = 2 := by
      have hcases : t % 12 = 2 ∨ t % 12 = 8 := by omega
      rcases hcases with h2 | h8
      · exact h2
      · exfalso
        have h13 := (pellUV_mod13_eq t).2
        rw [h8] at h13
        have hv8 : pellV 8 % 13 = 7 := by decide
        rw [hv8] at h13
        have hsq13 : (2 * m + 5) ^ 2 % 13 = 7 := by
          have h4v' : 4 * pellV t + 5 = (2 * m + 5) ^ 2 := by rw [← ht_v]; exact h4v
          omega
        have hno : ∀ x : ℕ, x < 13 → x ^ 2 % 13 ≠ 7 := by decide
        have hmod : ((2 * m + 5) % 13) ^ 2 % 13 = 7 := by
          rw [← Nat.pow_mod]; exact hsq13
        exact hno ((2 * m + 5) % 13) (Nat.mod_lt _ (by omega)) hmod
    -- Step 3: Cohn's Jacobi-symbol reciprocity ladder kills ALL `t > 2`!
    have ht_eq2 : t = 2 := by
      by_contra hne2
      have ht_ge14 : 14 ≤ t := by omega
      set s : ℕ := (t - 2) / 4
      have hs_pos : 1 ≤ s := by omega
      have ht_eq : t = 2 + 4 * s := by omega
      obtain ⟨k, r, hr_odd, hs_eq⟩ := exists_two_pow_mul_odd s hs_pos
      set a : ℕ := k + 1
      have ht_form : t = 2 + 2 * 2 ^ a * r := by
        rw [ht_eq, hs_eq]; dsimp only [a]; ring
      have hmod_W : (pellU t : ℤ) ≡ (-1 : ℤ) ^ r * (pellU 2 : ℤ) [ZMOD (lucasW (2 ^ a) : ℤ)] := by
        rw [ht_form]
        exact pellU_mod_lucasW_mul 2 (2 ^ a) r
      have hneg1 : (-1 : ℤ) ^ r = -1 := Odd.neg_one_pow hr_odd
      have hu2_val : pellU 2 = 11 := by decide
      rw [hneg1, hu2_val] at hmod_W
      have hsq_mod : ((2 * n + 5 : ℤ) ^ 2) ≡ (-39 : ℤ) [ZMOD (lucasW (2 ^ a) : ℤ)] := by
        have h4uZ : (2 * n + 5 : ℤ) ^ 2 = 4 * (pellU t : ℤ) + 5 := by
          rw [← ht_u]; exact_mod_cast h4u.symm
        rw [h4uZ]
        have hmul := (Int.ModEq.refl (4 : ℤ)).mul hmod_W
        have hadd := hmul.add (Int.ModEq.refl (5 : ℤ))
        simpa using hadd
      -- On the one hand, `jacobiSym ((2n+5)^2) W = (jacobiSym (2n+5) W)^2 ≥ 0`
      have hjac_nonneg : 0 ≤ jacobiSym (-39 : ℤ) (lucasW (2 ^ a)) := by
        have h1 : jacobiSym (-39 : ℤ) (lucasW (2 ^ a)) =
            jacobiSym ((2 * n + 5 : ℤ) ^ 2) (lucasW (2 ^ a)) := by
          rw [jacobiSym.mod_left (-39), jacobiSym.mod_left ((2 * n + 5 : ℤ) ^ 2)]
          rw [show (-39 : ℤ) % (lucasW (2 ^ a) : ℤ) =
                ((2 * n + 5 : ℤ) ^ 2) % (lucasW (2 ^ a) : ℤ) from hsq_mod.symm]
        rw [h1, sq, jacobiSym.mul_left]
        exact mul_self_nonneg _
      -- On the other hand, `jacobiSym (-39) W_{2^a} = -1` for EVERY `a = k + 1 ≥ 1`!
      have hjac_neg1 : jacobiSym (-39 : ℤ) (lucasW (2 ^ a)) = -1 := by
        cases k with
        | zero =>
          have hW2 : lucasW (2 ^ 1) = 7 := by decide
          rw [show a = 1 from rfl, hW2]
          exact jacobiSym_neg39_7
        | succ k' =>
          have hmod156 : lucasW (2 ^ (k' + 2)) % 156 = 97 := lucasW_pow2_mod156 k'
          have hoddW : Odd (lucasW (2 ^ (k' + 2))) := Nat.odd_iff.mpr (by omega)
          rw [show a = k' + 2 from rfl, jacobiSym.mod_right (-39 : ℤ) hoddW]
          have h4abs : 4 * (-39 : ℤ).natAbs = 156 := by decide
          rw [h4abs, hmod156]
          exact jacobiSym_neg39_97
      linarith
    -- Step 4: `t = 2 ⟹ u = 11, v = 19 ⟹ n = 1, m = 2`!
    subst ht_eq2
    have hu2_val : pellU 2 = 11 := by decide
    have hv2_val : pellV 2 = 19 := by decide
    rw [hu2_val] at ht_u
    rw [hv2_val] at ht_v
    rw [ht_u] at h4u
    rw [ht_v] at h4v
    constructor <;> nlinarith
  · rintro ⟨rfl, rfl⟩
    decide

/-- **Corollary 14.4 (100% Unconditional — Complete Resolution of Erdős Problem #677 for `k = 4`)**:
For **EVERY** `n, m : ℕ` with disjoint blocks (`n + 4 ≤ m`),
`blockLcm n 4 ≠ blockLcm m 4`!
Zero ATG conjectures, zero Faltings, zero Baker — 100% pure Lean 4 / Mathlib! -/
theorem erdos677_k4_unconditional {n m : ℕ} (hdisj : n + 4 ≤ m) :
    blockLcm n 4 ≠ blockLcm m 4 := by
  intro heq
  obtain ⟨hn1, hm2⟩ := (erdos677_k4_complete_classification (by omega)).mp heq
  omega

end PillarI_CompleteK4

/-! ============================================================================
    PILLAR II: DIRECT UNCONDITIONAL APPLICATIONS OF CORE ATG ENGINES TO
    ERDŐS #677 BLOCKS (ALL `k, ℓ ≥ 1`)
    ============================================================================ -/

section PillarII_DirectCoreATGOnErdos677

/-- The `k`-smooth part of `N`: `∏_{p ≤ k, p ∣ N} p^{v_p(N)}`. -/
def smoothPart (k N : ℕ) : ℕ :=
  ∏ p ∈ N.primeFactors.filter (fun p => p ≤ k), p ^ (N.factorization p)

/-- The `> k`-rough part of `N`: `∏_{p > k, p ∣ N} p^{v_p(N)}`. -/
def roughPart (k N : ℕ) : ℕ :=
  ∏ p ∈ N.primeFactors.filter (fun p => k < p), p ^ (N.factorization p)

lemma smoothPart_pos (k N : ℕ) : 0 < smoothPart k N := by
  unfold smoothPart
  exact Finset.prod_pos fun p hp => pow_pos (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1).pos _

lemma roughPart_pos (k N : ℕ) : 0 < roughPart k N := by
  unfold roughPart
  exact Finset.prod_pos fun p hp => pow_pos (Nat.prime_of_mem_primeFactors (Finset.mem_filter.mp hp).1).pos _

lemma smoothPart_mul_roughPart (k : ℕ) {N : ℕ} (hN : 0 < N) :
    smoothPart k N * roughPart k N = N := by
  unfold smoothPart roughPart
  have hdisj : Disjoint (N.primeFactors.filter (fun p => p ≤ k))
      (N.primeFactors.filter (fun p => k < p)) := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    have a := (Finset.mem_filter.mp h1).2
    have b := (Finset.mem_filter.mp h2).2
    omega
  have hunion : N.primeFactors.filter (fun p => p ≤ k) ∪
      N.primeFactors.filter (fun p => k < p) = N.primeFactors := by
    ext p
    simp only [Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
    · intro h
      by_cases hle : p ≤ k
      · exact Or.inl ⟨h, hle⟩
      · exact Or.inr ⟨h, by omega⟩
  rw [← Finset.prod_union hdisj, hunion]
  exact Nat.prod_factorization_pow_eq_self hN.ne'

lemma smoothPart_coprime_roughPart (k N : ℕ) :
    Nat.Coprime (smoothPart k N) (roughPart k N) := by
  unfold smoothPart roughPart
  refine Nat.Coprime.prod_left fun p hp => Nat.Coprime.prod_right fun q hq => ?_
  have hp1 := Finset.mem_filter.mp hp
  have hq1 := Finset.mem_filter.mp hq
  have hp_pr := Nat.prime_of_mem_primeFactors hp1.1
  have hq_pr := Nat.prime_of_mem_primeFactors hq1.1
  have hne : p ≠ q := by omega
  exact ((hp_pr.coprime_iff_not_dvd.mpr fun hd =>
    hne ((Nat.prime_dvd_prime_iff_eq hp_pr hq_pr).mp hd)).pow_left _).pow_right _

lemma roughPart_blockProd_eq_roughPart_blockLcm (n : ℕ) {k : ℕ} (hk : 1 ≤ k) :
    roughPart k (blockProd n k) = roughPart k (blockLcm n k) := by
  have hP_ne : blockProd n k ≠ 0 := (blockProd_pos n k).ne'
  have hM_ne : blockLcm n k ≠ 0 := (blockLcm_pos n k).ne'
  have hD_ne : blockDefect n k ≠ 0 := (blockDefect_pos n k).ne'
  have hfact_eq : ∀ p : ℕ, p.Prime → k < p →
      (blockProd n k).factorization p = (blockLcm n k).factorization p := by
    intro p hp hpk
    have hmul := blockLcm_mul_blockDefect n k
    have hadd : (blockLcm n k).factorization p + (blockDefect n k).factorization p =
        (blockProd n k).factorization p := by
      have h := congrArg (fun x => x.factorization p) hmul
      rw [Nat.factorization_mul hM_ne hD_ne] at h
      simpa using h
    have hD0 : (blockDefect n k).factorization p = 0 := by
      rw [erdos677_blockDefect_factorization_exact n hk hp]
      have hlog0 : Nat.log p k = 0 := Nat.log_eq_zero_iff.mpr (Or.inl hpk)
      rw [hlog0]
      simp
    omega
  unfold roughPart
  have hset : (blockProd n k).primeFactors.filter (fun p => k < p) =
      (blockLcm n k).primeFactors.filter (fun p => k < p) := by
    ext p
    simp only [Finset.mem_filter, Nat.mem_primeFactors]
    constructor
    · rintro ⟨⟨hp, hdvd, _⟩, hpk⟩
      have hge1 : 1 ≤ (blockProd n k).factorization p :=
        (hp.dvd_iff_one_le_factorization hP_ne).mp hdvd
      rw [hfact_eq p hp hpk] at hge1
      exact ⟨⟨hp, (hp.dvd_iff_one_le_factorization hM_ne).mpr hge1, hM_ne⟩, hpk⟩
    · rintro ⟨⟨hp, hdvd, _⟩, hpk⟩
      have hge1 : 1 ≤ (blockLcm n k).factorization p :=
        (hp.dvd_iff_one_le_factorization hM_ne).mp hdvd
      rw [← hfact_eq p hp hpk] at hge1
      exact ⟨⟨hp, (hp.dvd_iff_one_le_factorization hP_ne).mpr hge1, hP_ne⟩, hpk⟩
  rw [hset]
  refine Finset.prod_congr rfl fun p hp => ?_
  have hp' := Finset.mem_filter.mp hp
  rw [hfact_eq p (Nat.prime_of_mem_primeFactors hp'.1) hp'.2]

/-- **Theorem 14.5 (100% Unconditional ATG Adelic Structure — Exact Rough-Part Invariance &
Smooth Ramification-Defect Concentration for Erdős #677)**:
For EVERY `k ≥ 1` and EVERY Erdős #677 collision `blockLcm n k = blockLcm m k` (`n < m`):
1. **Exact `> k`-Rough Invariance**: `roughPart k (blockProd n k) = roughPart k (blockProd m k)`!
2. **Exact Smooth Discrepancy**: there exist coprime `1 ≤ A < B` with `A * B ∣ blockLcm 0 k / k`
   such that `A * smoothPart k (blockProd m k) = B * smoothPart k (blockProd n k)`!
3. **Adelic Radical & Ramification Conservation (via `Path10.log_eq_log_radical_add_ramification`)**:
   the entire ATG adelic height shift `log P(m, k) - log P(n, k)` lives exclusively on the
   `k`-smooth parts and equals `log B - log A < k * log 4`! -/
theorem erdos677_rough_smooth_exact_invariance {n m k : ℕ} (hk : 1 ≤ k) (hnm : n < m)
    (heq : blockLcm n k = blockLcm m k) :
    roughPart k (blockProd n k) = roughPart k (blockProd m k) ∧
    ∃ A B : ℕ, 1 ≤ A ∧ A < B ∧ Nat.Coprime A B ∧ A * B ∣ blockLcm 0 k / k ∧
      A * smoothPart k (blockProd m k) = B * smoothPart k (blockProd n k) ∧
      (Real.log (radical (smoothPart k (blockProd m k)) : ℝ) +
          ∑ p ∈ (smoothPart k (blockProd m k)).primeFactors,
            (((smoothPart k (blockProd m k)).factorization p - 1 : ℕ) : ℝ) * Real.log (p : ℝ)) -
        (Real.log (radical (smoothPart k (blockProd n k)) : ℝ) +
          ∑ p ∈ (smoothPart k (blockProd n k)).primeFactors,
            (((smoothPart k (blockProd n k)).factorization p - 1 : ℕ) : ℝ) * Real.log (p : ℝ)) =
        Real.log (B : ℝ) - Real.log (A : ℝ) ∧
      Real.log (B : ℝ) - Real.log (A : ℝ) < (k : ℝ) * Real.log 4 := by
  have hR_eq : roughPart k (blockProd n k) = roughPart k (blockProd m k) := by
    rw [roughPart_blockProd_eq_roughPart_blockLcm n hk,
        roughPart_blockProd_eq_roughPart_blockLcm m hk, heq]
  obtain ⟨A, B, hA, hAB_lt, hcop, hAB_dvd, hP_eq, _⟩ :=
    erdos677_master_quotient_divisibility hk hnm heq
  have hSn_pos := smoothPart_pos k (blockProd n k)
  have hSm_pos := smoothPart_pos k (blockProd m k)
  have hRn_pos := roughPart_pos k (blockProd n k)
  have hS_eq : A * smoothPart k (blockProd m k) = B * smoothPart k (blockProd n k) := by
    have hmul_eq : A * (smoothPart k (blockProd m k) * roughPart k (blockProd m k)) =
        B * (smoothPart k (blockProd n k) * roughPart k (blockProd n k)) := by
      rw [smoothPart_mul_roughPart k (blockProd_pos m k),
          smoothPart_mul_roughPart k (blockProd_pos n k)]
      exact hP_eq
    rw [← hR_eq] at hmul_eq
    have hmul' : (A * smoothPart k (blockProd m k)) * roughPart k (blockProd n k) =
        (B * smoothPart k (blockProd n k)) * roughPart k (blockProd n k) := by
      linarith
    exact Nat.eq_of_mul_eq_mul_right hRn_pos hmul'
  have hram_m := log_eq_log_radical_add_ramification hSm_pos
  have hram_n := log_eq_log_radical_add_ramification hSn_pos
  have hlog_eq : Real.log (smoothPart k (blockProd m k) : ℝ) -
      Real.log (smoothPart k (blockProd n k) : ℝ) = Real.log (B : ℝ) - Real.log (A : ℝ) := by
    have hR : ((A : ℝ) * (smoothPart k (blockProd m k) : ℝ)) =
        (B : ℝ) * (smoothPart k (blockProd n k) : ℝ) := by exact_mod_cast hS_eq
    have hA_pos : (0 : ℝ) < (A : ℝ) := Nat.cast_pos.mpr (by omega)
    have hB_pos : (0 : ℝ) < (B : ℝ) := Nat.cast_pos.mpr (by omega)
    have hSmR : (0 : ℝ) < (smoothPart k (blockProd m k) : ℝ) := Nat.cast_pos.mpr hSm_pos
    have hSnR : (0 : ℝ) < (smoothPart k (blockProd n k) : ℝ) := Nat.cast_pos.mpr hSn_pos
    have hl := congrArg Real.log hR
    rw [Real.log_mul hA_pos.ne' hSmR.ne', Real.log_mul hB_pos.ne' hSnR.ne'] at hl
    linarith
  have hlog_lt : Real.log (B : ℝ) - Real.log (A : ℝ) < (k : ℝ) * Real.log 4 := by
    have hLk_pos : 0 < blockLcm 0 k / k := by
      have hk_dvd : k ∣ blockLcm 0 k := (erdos677_blockDefect_exact_sandwich_and_periodicity 0 hk).2.1
      have hpos := blockLcm_pos 0 k
      exact Nat.div_pos (Nat.le_of_dvd hpos hk_dvd) (by omega)
    have hB_le : B ≤ blockLcm 0 k / k := by
      have hAB_le := Nat.le_of_dvd hLk_pos hAB_dvd
      nlinarith
    have hLk_le : blockLcm 0 k ≤ 4 ^ k := blockLcm_zero_le_four_pow k
    have hB_lt : B < 4 ^ k := by
      have hdiv_lt : blockLcm 0 k / k < blockLcm 0 k ∨ k = 1 := by
        by_cases hk1 : k = 1
        · exact Or.inr hk1
        · exact Or.inl (Nat.div_lt_self (blockLcm_pos 0 k) (by omega))
      rcases hdiv_lt with hlt | rfl
      · omega
      · -- `k = 1` impossible since `A < B` and `A * B ∣ 1`
        have h1 : blockLcm 0 1 / 1 = 1 := by decide
        rw [h1] at hAB_dvd
        have := Nat.le_of_dvd (by omega) hAB_dvd
        nlinarith
    have hB_pos : (0 : ℝ) < (B : ℝ) := Nat.cast_pos.mpr (by omega)
    have hA_ge1 : (1 : ℝ) ≤ (A : ℝ) := by exact_mod_cast hA
    have hlogA_nn : 0 ≤ Real.log (A : ℝ) := Real.log_nonneg hA_ge1
    have hlogB_lt : Real.log (B : ℝ) < Real.log ((4 : ℝ) ^ k) :=
      Real.log_lt_log hB_pos (by exact_mod_cast hB_lt)
    rw [Real.log_pow] at hlogB_lt
    linarith
  exact ⟨hR_eq, A, B, hA, hAB_lt, hcop, hAB_dvd, hS_eq, by linarith, hlog_lt⟩

/-- **Theorem 14.6 (100% Unconditional ATG — 3-Site Placed-Tensor Cauchy–Crofton Width Comparison
on the Smooth-Part Gap & Product-Gap Triangles of EVERY Erdős #677 Collision)**:
For EVERY `k ≥ 1` and EVERY `M(n, k) = M(m, k)` (`n < m`), setting
`S_n = smoothPart k (blockProd n k)` and `S_m = smoothPart k (blockProd m k)`:
1. `S_n < S_m` strictly, and
2. The 3-site placed-tensor triangle `T_smooth = {(0, 0), (S_n, 0), (0, S_m - S_n)}` satisfies
   ATG's exact Cauchy–Crofton perimeter identity and height sandwich:
   `((1 + 1/√2)/2) · S_m ≤ W(T_smooth) = (1/2) · (S_m + √(S_n² + (S_m - S_n)²)) ≤ S_m`. -/
theorem erdos677_atg_placed_tensor_smooth_rough_comparison {n m k : ℕ} (hk : 1 ≤ k) (hnm : n < m)
    (heq : blockLcm n k = blockLcm m k) :
    let Sn : ℕ := smoothPart k (blockProd n k)
    let Sm : ℕ := smoothPart k (blockProd m k)
    Sn < Sm ∧
    meanWidth ({(0, 0), ((Sn : ℝ), 0), (0, ((Sm - Sn : ℕ) : ℝ))} : Finset (ℝ × ℝ)) (by simp) =
        (1 / 2 : ℝ) * ((Sn : ℝ) + ((Sm - Sn : ℕ) : ℝ) +
          Real.sqrt ((Sn : ℝ) ^ 2 + (((Sm - Sn : ℕ) : ℝ)) ^ 2)) ∧
    ((1 + 1 / Real.sqrt 2) / 2) * (Sm : ℝ) ≤
      meanWidth ({(0, 0), ((Sn : ℝ), 0), (0, ((Sm - Sn : ℕ) : ℝ))} : Finset (ℝ × ℝ)) (by simp) ∧
    meanWidth ({(0, 0), ((Sn : ℝ), 0), (0, ((Sm - Sn : ℕ) : ℝ))} : Finset (ℝ × ℝ)) (by simp) ≤
      (Sm : ℝ) := by
  intro Sn Sm
  obtain ⟨_, A, B, hA, hAB_lt, _, _, hS_eq, _, _⟩ :=
    erdos677_rough_smooth_exact_invariance hk hnm heq
  have hSn_pos : 0 < Sn := smoothPart_pos k (blockProd n k)
  have hSn_lt : Sn < Sm := by nlinarith
  have hadd : (Sn : ℝ) + ((Sm - Sn : ℕ) : ℝ) = (Sm : ℝ) := by
    have : Sn + (Sm - Sn) = Sm := Nat.add_sub_of_le hSn_lt.le
    exact_mod_cast this
  have hSnR_pos : (0 : ℝ) < (Sn : ℝ) := Nat.cast_pos.mpr hSn_pos
  have hDiffR_pos : (0 : ℝ) < ((Sm - Sn : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega : 0 < Sm - Sn)
  have hW_eq : meanWidth ({(0, 0), ((Sn : ℝ), 0), (0, ((Sm - Sn : ℕ) : ℝ))} : Finset (ℝ × ℝ)) (by simp) =
      (1 / 2 : ℝ) * ((Sn : ℝ) + ((Sm - Sn : ℕ) : ℝ) +
        Real.sqrt ((Sn : ℝ) ^ 2 + (((Sm - Sn : ℕ) : ℝ)) ^ 2)) := by
    rw [meanWidth_triple_eq_half_perimeter]
    have h1 : ptNorm ((0, 0) - ((Sn : ℝ), 0)) = (Sn : ℝ) := by
      simp [ptNorm, Real.sqrt_sq hSnR_pos.le]
    have h2 : ptNorm (((Sn : ℝ), 0) - (0, ((Sm - Sn : ℕ) : ℝ))) =
        Real.sqrt ((Sn : ℝ) ^ 2 + (((Sm - Sn : ℕ) : ℝ)) ^ 2) := by
      simp [ptNorm]
    have h3 : ptNorm ((0, ((Sm - Sn : ℕ) : ℝ)) - (0, 0)) = ((Sm - Sn : ℕ) : ℝ) := by
      simp [ptNorm, Real.sqrt_sq hDiffR_pos.le]
    rw [h1, h2, h3]; ring
  have hW := abc_meanWidth_height_comparison hSnR_pos hDiffR_pos hadd
  exact ⟨hSn_lt, hW_eq, hW.1, hW.2.1⟩

/-- Superfactorial `∏_{j=1}^{M} j!` (the exact Vandermonde determinant of `M + 1` consecutive integers). -/
def superfact : ℕ → ℕ
  | 0 => 1
  | M + 1 => superfact M * (M + 1).factorial

lemma superfact_pos (M : ℕ) : 0 < superfact M := by
  induction M with
  | zero => decide
  | succ M ih => exact Nat.mul_pos ih (Nat.factorial_pos _)

/-- The exact cross-block resultant `Δ_cross(n, m; k, ℓ) = ∏_{i ∈ (n, n+k]} ∏_{j ∈ (m, m+ℓ]} (j - i)`. -/
def crossBlockResultant (n m k l : ℕ) : ℤ :=
  ∏ i ∈ Finset.Icc (n + 1) (n + k), ∏ j ∈ Finset.Icc (m + 1) (m + l), ((j : ℤ) - (i : ℤ))

/-- Combined shifted sequence of two disjoint blocks `[n+1, n+k]` and `[m+1, m+ℓ]` in `[0, m+ℓ-n-1]`. -/
def twoBlockSeq (n m k l : ℕ) (idx : Fin (k + l)) : ℤ :=
  if idx.1 < k then (idx.1 : ℤ) else ((m - n + (idx.1 - k) : ℕ) : ℤ)

lemma vandermondeProd_consecutive (M : ℕ) (c : ℤ) :
    vandermondeProd M (fun i : Fin (M + 1) => c + (i.1 : ℤ)) = (superfact M : ℤ) := by
  induction M with
  | zero =>
    unfold vandermondeProd superfact
    rw [Fin.prod_univ_one]
    have hempty : Finset.univ.filter (fun j : Fin 1 => (0 : Fin 1) < j) = ∅ := by decide
    rw [hempty, Finset.prod_empty]
    rfl
  | succ M ih =>
    -- Split off the last column `j = Fin.last (M + 1)`
    unfold vandermondeProd
    have hsplit : ∀ i : Fin (M + 2),
        (∏ j ∈ Finset.univ.filter (fun j : Fin (M + 2) => i < j),
          ((c + (j.1 : ℤ)) - (c + (i.1 : ℤ)))) =
        (∏ j ∈ Finset.univ.filter (fun j : Fin (M + 2) => i < j), ((j.1 : ℤ) - (i.1 : ℤ))) := by
      intro i; refine Finset.prod_congr rfl fun j _ => by ring
    simp_rw [hsplit]
    rw [Fin.prod_univ_castSucc]
    have hlast_empty : Finset.univ.filter (fun j : Fin (M + 2) => Fin.last (M + 1) < j) = ∅ := by
      ext j; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty,
        iff_false, not_lt]; exact Fin.le_last j
    rw [hlast_empty, Finset.prod_empty, mul_one]
    -- For each `i : Fin (M + 1)`, separate `j = Fin.last (M + 1)` from `j = j'.castSucc`
    have hrow : ∀ i : Fin (M + 1),
        (∏ j ∈ Finset.univ.filter (fun j : Fin (M + 2) => i.castSucc < j),
          ((j.1 : ℤ) - (i.castSucc.1 : ℤ))) =
        (((M + 1 : ℕ) : ℤ) - (i.1 : ℤ)) *
          ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), ((j.1 : ℤ) - (i.1 : ℤ)) := by
      intro i
      simp only [Fin.val_castSucc]
      set S := Finset.univ.filter (fun j : Fin (M + 2) => i.castSucc < j)
      have hmem_last : Fin.last (M + 1) ∈ S := by
        simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, Fin.lt_def, Fin.val_castSucc,
          Fin.val_last]
        omega
      rw [← Finset.mul_prod_erase S _ hmem_last]
      congr 1
      refine Finset.prod_bij (fun j hj => (⟨j.1, by
        have h1 := (Finset.mem_erase.mp hj).1
        have h2 := j.2
        have hne : j.1 ≠ M + 1 := fun h => h1 (Fin.ext h)
        omega⟩ : Fin (M + 1))) ?_ ?_ ?_ ?_
      · intro j hj
        have hlt := (Finset.mem_filter.mp (Finset.mem_erase.mp hj).2).2
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.lt_def]
        exact hlt
      · intro j1 _ j2 _ heq
        exact Fin.ext (Fin.mk.inj heq)
      · intro j hj
        refine ⟨j.castSucc, Finset.mem_erase.mpr ⟨Fin.castSucc_ne_last j,
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, Fin.castSucc_lt_castSucc_iff.mpr
            (Finset.mem_filter.mp hj).2⟩⟩, by ext; rfl⟩
      · intro j _; rfl
    simp_rw [hrow, Finset.prod_mul_distrib]
    have hfact_prod : (∏ i : Fin (M + 1), (((M + 1 : ℕ) : ℤ) - (i.1 : ℤ))) =
        ((M + 1).factorial : ℤ) := by
      rw [Fin.prod_univ_eq_prod_range (fun t => (((M + 1 : ℕ) : ℤ) - (t : ℤ)))]
      have hnat : ∀ t ∈ Finset.range (M + 1),
          (((M + 1 : ℕ) : ℤ) - (t : ℤ)) = ((M + 1 - t : ℕ) : ℤ) := by
        intro t ht; have := Finset.mem_range.mp ht; omega
      rw [Finset.prod_congr rfl hnat]
      norm_cast
      have hrev : ∏ t ∈ Finset.range (M + 1), (M + 1 - t) = ∏ t ∈ Finset.range (M + 1), (t + 1) := by
        have := Finset.prod_range_reflect (fun t => t + 1) (M + 1)
        refine (Finset.prod_congr rfl fun t ht => ?_).trans this
        have := Finset.mem_range.mp ht; omega
      rw [hrev, Finset.prod_range_add_one_eq_factorial]
    have hih : (∏ i : Fin (M + 1),
        ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), ((j.1 : ℤ) - (i.1 : ℤ))) =
        (superfact M : ℤ) := by
      have h1 : ∀ i : Fin (M + 1),
          (∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), ((j.1 : ℤ) - (i.1 : ℤ))) =
          ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j),
            ((c + (j.1 : ℤ)) - (c + (i.1 : ℤ))) := by
        intro i; refine Finset.prod_congr rfl fun j _ => by ring
      simp_rw [h1]
      exact ih
    rw [hfact_prod, hih, superfact, Nat.cast_mul, mul_comm]

lemma crossBlockResultant_pos {n m k l : ℕ} (hdisj : n + k ≤ m) :
    0 < crossBlockResultant n m k l := by
  unfold crossBlockResultant
  refine Finset.prod_pos fun i hi => Finset.prod_pos fun j hj => ?_
  have hi' := Finset.mem_Icc.mp hi
  have hj' := Finset.mem_Icc.mp hj
  omega

lemma blockLcm_dvd_crossBlockResultant {n m k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l)
    (hdisj : n + k ≤ m) (heq : blockLcm n k = blockLcm m l) :
    (blockLcm n k : ℤ) ∣ crossBlockResultant n m k l := by
  have hM_pos := blockLcm_pos n k
  have hC_pos := crossBlockResultant_pos (k := k) (l := l) hdisj
  -- Show `(blockLcm n k) ∣ (crossBlockResultant n m k l).toNat` via prime-power factorizations
  set C : ℕ := (crossBlockResultant n m k l).toNat
  have hC_eq : (C : ℤ) = crossBlockResultant n m k l := Int.toNat_of_nonneg hC_pos.le
  have hC_ne : C ≠ 0 := by omega
  suffices hdvdN : blockLcm n k ∣ C by
    rw [← hC_eq]; exact_mod_cast hdvdN
  rw [← Nat.factorization_le_iff_dvd hM_pos.ne' hC_ne]
  intro p
  by_cases hp : p.Prime
  · set e := (blockLcm n k).factorization p
    by_cases he0 : e = 0
    · omega
    · obtain ⟨i₀, hi₀_mem, hi₀_eq, _⟩ := exists_max_factorization_blockLcm (n := n) hk hp
      obtain ⟨j₀, hj₀_mem, hj₀_eq, _⟩ := exists_max_factorization_blockLcm (n := m) hl hp
      have hi₀_b := Finset.mem_Icc.mp hi₀_mem
      have hj₀_b := Finset.mem_Icc.mp hj₀_mem
      have hpe_i : p ^ e ∣ i₀ :=
        (hp.pow_dvd_iff_le_factorization (by omega)).mpr (by rw [← hi₀_eq])
      have hpe_j : p ^ e ∣ j₀ :=
        (hp.pow_dvd_iff_le_factorization (by omega)).mpr (by rw [← hj₀_eq, ← heq])
      have hpe_sub : p ^ e ∣ j₀ - i₀ := Nat.dvd_sub hpe_j hpe_i
      have hpe_Z : ((p ^ e : ℕ) : ℤ) ∣ ((j₀ : ℤ) - (i₀ : ℤ)) := by
        have hsubZ : ((j₀ - i₀ : ℕ) : ℤ) = (j₀ : ℤ) - (i₀ : ℤ) := by omega
        rw [← hsubZ]; exact_mod_cast hpe_sub
      have hfac_dvd : ((j₀ : ℤ) - (i₀ : ℤ)) ∣ crossBlockResultant n m k l := by
        unfold crossBlockResultant
        have h1 : ((j₀ : ℤ) - (i₀ : ℤ)) ∣ ∏ j ∈ Finset.Icc (m + 1) (m + l), ((j : ℤ) - (i₀ : ℤ)) :=
          Finset.dvd_prod_of_mem _ hj₀_mem
        have h2 : (∏ j ∈ Finset.Icc (m + 1) (m + l), ((j : ℤ) - (i₀ : ℤ))) ∣
            ∏ i ∈ Finset.Icc (n + 1) (n + k), ∏ j ∈ Finset.Icc (m + 1) (m + l), ((j : ℤ) - (i : ℤ)) :=
          Finset.dvd_prod_of_mem _ hi₀_mem
        exact dvd_trans h1 h2
      have hpe_C : p ^ e ∣ C := by
        have hZ := dvd_trans hpe_Z hfac_dvd
        rw [← hC_eq] at hZ
        exact_mod_cast hZ
      exact (hp.pow_dvd_iff_le_factorization hC_ne).mp hpe_C
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

/-- **Theorem 14.7 (100% Unconditional ATG — Direct Application of OpenAI Paper 5's ERH
"One Determinant for All Primes" (`Path13.erh_vandermonde_all_primes_log_bound`) to Two Disjoint
Erdős #677 Blocks)**:
For EVERY `n, m, k, ℓ` (`1 ≤ k`, `1 ≤ ℓ`, `n + k ≤ m`), applying OpenAI's all-primes Vandermonde
bound to the combined `(k + ℓ)`-element shifted sequence `y = twoBlockSeq n m k l` yields:
1. Exact factorization `|vandermondeProd (k + ℓ - 1) y| = superfact (k - 1) · superfact (ℓ - 1) · Δ_cross`,
2. Simultaneous all-primes ERH Vandermonde sandwich:
   `∑_{p ≤ k+ℓ-1} (∑_{j=1}^{k+ℓ-1} ⌊j/p⌋) log p ≤ log(superfact(k-1)·superfact(ℓ-1)·Δ_cross) ≤ C(k+ℓ, 2) log(m+ℓ-n-1)`,
3. Whenever `blockLcm n k = blockLcm m ℓ`, **`(blockLcm n k : ℤ) ∣ crossBlockResultant n m k l`**
   and `log (blockLcm n k) ≤ log Δ_cross ≤ (k * ℓ : ℝ) * log (m + ℓ - n - 1)`. -/
theorem erdos677_atg_vandermonde_two_block_log_bound {n m k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l)
    (hdisj : n + k ≤ m) :
    let M : ℕ := k + l - 1
    let y : Fin (M + 1) → ℤ := fun idx => twoBlockSeq n m k l ⟨idx.1, by omega⟩
    vandermondeProd M y =
        (superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) * crossBlockResultant n m k l ∧
      (∑ p ∈ (Finset.Icc 1 M).filter Nat.Prime,
          ((∑ j ∈ Finset.Icc 1 M, j / p : ℕ) : ℝ) * Real.log (p : ℝ)) ≤
        Real.log (((superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) *
            crossBlockResultant n m k l : ℤ) : ℝ) ∧
      Real.log (((superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) *
            crossBlockResultant n m k l : ℤ) : ℝ) ≤
        ((M + 1).choose 2 : ℝ) * Real.log ((m + l - n - 1 : ℕ) : ℝ) ∧
      (blockLcm n k = blockLcm m l →
        (blockLcm n k : ℤ) ∣ crossBlockResultant n m k l ∧
        Real.log (blockLcm n k : ℝ) ≤ Real.log (crossBlockResultant n m k l : ℝ) ∧
        Real.log (crossBlockResultant n m k l : ℝ) ≤
          ((k * l : ℕ) : ℝ) * Real.log ((m + l - n - 1 : ℕ) : ℝ)) := by
  intro M y
  have hM1 : M + 1 = k + l := by dsimp [M]; omega
  -- 1. Injectivity & range `[0, m + l - n - 1]` for `y`
  have hy_inj : Function.Injective y := by
    intro a b hab
    dsimp only [y, twoBlockSeq] at hab
    split_ifs at hab with ha hb hb
    · exact Fin.ext (by omega)
    · exfalso; omega
    · exfalso; omega
    · exact Fin.ext (by omega)
  have hy_nonneg : ∀ i, 0 ≤ y i := by
    intro i; dsimp only [y, twoBlockSeq]; split_ifs <;> omega
  have hy_le : ∀ i, y i ≤ ((m + l - n - 1 : ℕ) : ℤ) := by
    intro i; dsimp only [y, twoBlockSeq]; split_ifs <;> omega
  -- 2. Exact factorization `vandermondeProd M y = superfact (k-1) * superfact (l-1) * Δ_cross`
  have hv_fac : vandermondeProd M y =
      (superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) * crossBlockResultant n m k l := by
    unfold vandermondeProd
    -- Partition `i : Fin (M + 1)` into `i.1 < k` (block 1) and `k ≤ i.1` (block 2)
    have hsplit_outer :
        (∏ i : Fin (M + 1), ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), (y j - y i)) =
        (∏ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => i.1 < k),
            ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), (y j - y i)) *
        (∏ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => ¬ i.1 < k),
            ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), (y j - y i)) :=
      (Finset.prod_filter_mul_prod_filter_not Finset.univ (fun i : Fin (M + 1) => i.1 < k) _).symm
    rw [hsplit_outer]
    -- Split the inner product for `i.1 < k` into `j.1 < k` (block 1 internal) and `k ≤ j.1` (cross!)
    have hinner1 : ∀ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => i.1 < k),
        (∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), (y j - y i)) =
        (∏ j ∈ (Finset.univ.filter (fun j : Fin (M + 1) => i < j)).filter (fun j => j.1 < k), (y j - y i)) *
        (∏ j ∈ (Finset.univ.filter (fun j : Fin (M + 1) => i < j)).filter (fun j => ¬ j.1 < k), (y j - y i)) :=
      fun i _ => (Finset.prod_filter_mul_prod_filter_not _ (fun j : Fin (M + 1) => j.1 < k) _).symm
    rw [Finset.prod_congr rfl hinner1, Finset.prod_mul_distrib]
    -- Identify block-1 internal product as `superfact (k - 1)`
    have hB1 :
        (∏ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => i.1 < k),
          ∏ j ∈ (Finset.univ.filter (fun j : Fin (M + 1) => i < j)).filter (fun j => j.1 < k),
            (y j - y i)) = (superfact (k - 1) : ℤ) := by
      have hcon := vandermondeProd_consecutive (k - 1) 0
      unfold vandermondeProd at hcon
      rw [← hcon]
      refine Finset.prod_bij (fun i hi => (⟨i.1, by have := (Finset.mem_filter.mp hi).2; omega⟩ : Fin ((k - 1) + 1)))
        (fun _ _ => Finset.mem_univ _)
        (fun a _ b _ h => Fin.ext (Fin.mk.inj h))
        (fun i _ => ⟨⟨i.1, by omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp; omega⟩, by ext; rfl⟩)
        ?_
      intro i hi
      have hik : i.1 < k := (Finset.mem_filter.mp hi).2
      refine Finset.prod_bij (fun j hj => (⟨j.1, by have := (Finset.mem_filter.mp hj).2; omega⟩ : Fin ((k - 1) + 1)))
        ?_ (fun a _ b _ h => Fin.ext (Fin.mk.inj h)) ?_ ?_
      · intro j hj
        have hlt := (Finset.mem_filter.mp (Finset.mem_filter.mp hj).1).2
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩
      · intro j hj
        have hlt : i.1 < j.1 := (Finset.mem_filter.mp hj).2
        refine ⟨⟨j.1, by omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩,
          by dsimp; omega⟩, by ext; rfl⟩
      · intro j hj
        have hjk : j.1 < k := (Finset.mem_filter.mp hj).2
        dsimp only [y, twoBlockSeq]
        simp [hik, hjk]
    -- Identify block-2 internal product as `superfact (l - 1)`
    have hB2 :
        (∏ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => ¬ i.1 < k),
          ∏ j ∈ Finset.univ.filter (fun j : Fin (M + 1) => i < j), (y j - y i)) =
        (superfact (l - 1) : ℤ) := by
      have hcon := vandermondeProd_consecutive (l - 1) ((m - n : ℕ) : ℤ)
      unfold vandermondeProd at hcon
      rw [← hcon]
      refine Finset.prod_bij
        (fun i hi => (⟨i.1 - k, by have := (Finset.mem_filter.mp hi).2; omega⟩ : Fin ((l - 1) + 1)))
        (fun _ _ => Finset.mem_univ _)
        (fun a ha b hb h => by
          have ha' := (Finset.mem_filter.mp ha).2
          have hb' := (Finset.mem_filter.mp hb).2
          have hv := congrArg Fin.val h
          dsimp at hv; exact Fin.ext (by omega))
        (fun i _ => ⟨⟨k + i.1, by omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp; omega⟩,
          by ext; dsimp; omega⟩)
        ?_
      intro i hi
      have hik : ¬ i.1 < k := (Finset.mem_filter.mp hi).2
      refine Finset.prod_bij
        (fun j hj => (⟨j.1 - k, by have := (Finset.mem_filter.mp hj).2; omega⟩ : Fin ((l - 1) + 1)))
        ?_ (fun a ha b hb h => by
          have ha' := (Finset.mem_filter.mp ha).2
          have hb' := (Finset.mem_filter.mp hb).2
          have hv := congrArg Fin.val h
          dsimp at hv; exact Fin.ext (by omega)) ?_ ?_
      · intro j hj
        have hlt : i.1 < j.1 := (Finset.mem_filter.mp hj).2
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by show i.1 - k < j.1 - k; omega⟩
      · intro j hj
        have hlt : i.1 - k < j.1 := (Finset.mem_filter.mp hj).2
        refine ⟨⟨k + j.1, by omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          by show i.1 < k + j.1; omega⟩, by ext; dsimp; omega⟩
      · intro j hj
        have hlt : i.1 < j.1 := (Finset.mem_filter.mp hj).2
        have hjk : ¬ j.1 < k := by omega
        dsimp only [y, twoBlockSeq]
        simp only [hik, hjk, ↓reduceIte]
        omega
    -- Identify cross product as `crossBlockResultant n m k l`
    have hCross :
        (∏ i ∈ Finset.univ.filter (fun i : Fin (M + 1) => i.1 < k),
          ∏ j ∈ (Finset.univ.filter (fun j : Fin (M + 1) => i < j)).filter (fun j => ¬ j.1 < k),
            (y j - y i)) = crossBlockResultant n m k l := by
      unfold crossBlockResultant
      refine Finset.prod_bij (fun i _ => n + 1 + i.1)
        (fun i hi => Finset.mem_Icc.mpr ⟨by omega, by have := (Finset.mem_filter.mp hi).2; omega⟩)
        (fun a _ b _ h => Fin.ext (by omega))
        (fun x hx => by
          have hx' := Finset.mem_Icc.mp hx
          exact ⟨⟨x - (n + 1), by omega⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp; omega⟩,
            by dsimp; omega⟩)
        ?_
      intro i hi
      have hik : i.1 < k := (Finset.mem_filter.mp hi).2
      refine Finset.prod_bij (fun j _ => m + 1 + (j.1 - k))
        (fun j hj => Finset.mem_Icc.mpr ⟨by omega, by have := (Finset.mem_filter.mp hj).2; omega⟩)
        (fun a ha b hb h => by
          have ha' := (Finset.mem_filter.mp ha).2
          have hb' := (Finset.mem_filter.mp hb).2
          exact Fin.ext (by omega))
        (fun z hz => by
          have hz' := Finset.mem_Icc.mp hz
          refine ⟨⟨k + (z - (m + 1)), by omega⟩,
            Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, by show i.1 < k + (z - (m + 1)); omega⟩,
              by dsimp; omega⟩, by dsimp; omega⟩)
        ?_
      intro j hj
      have hjk : ¬ j.1 < k := (Finset.mem_filter.mp hj).2
      dsimp only [y, twoBlockSeq]
      simp only [hik, hjk, ↓reduceIte]
      omega
    rw [hB1, hB2, hCross]
    ring
  -- 3. Invoke OpenAI Paper 5's `erh_vandermonde_all_primes_log_bound`
  have hH_ge1 : 1 ≤ m + l - n - 1 := by omega
  have hV_erh := erh_vandermonde_all_primes_log_bound M (m + l - n - 1) hH_ge1 y hy_inj hy_nonneg hy_le
  have hprod_pos : (0 : ℝ) < (((superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) *
      crossBlockResultant n m k l : ℤ) : ℝ) := by
    have h1 : (0 : ℤ) < (superfact (k - 1) : ℤ) := Nat.cast_pos.mpr (superfact_pos _)
    have h2 : (0 : ℤ) < (superfact (l - 1) : ℤ) := Nat.cast_pos.mpr (superfact_pos _)
    have h3 : (0 : ℤ) < crossBlockResultant n m k l := crossBlockResultant_pos hdisj
    have hposZ : (0 : ℤ) < (superfact (k - 1) : ℤ) * (superfact (l - 1) : ℤ) * crossBlockResultant n m k l :=
      mul_pos (mul_pos h1 h2) h3
    exact_mod_cast hposZ
  rw [hv_fac, abs_of_pos hprod_pos] at hV_erh
  refine ⟨hv_fac, hV_erh.1, hV_erh.2, ?_⟩
  intro heq
  have hdvd := blockLcm_dvd_crossBlockResultant hk hl hdisj heq
  have hC_pos : (0 : ℝ) < (crossBlockResultant n m k l : ℝ) := by
    exact_mod_cast crossBlockResultant_pos (k := k) (l := l) hdisj
  have hM_le_C : (blockLcm n k : ℝ) ≤ (crossBlockResultant n m k l : ℝ) := by
    exact_mod_cast Int.le_of_dvd (crossBlockResultant_pos hdisj) hdvd
  have hlog_lo : Real.log (blockLcm n k : ℝ) ≤ Real.log (crossBlockResultant n m k l : ℝ) :=
    Real.log_le_log (Nat.cast_pos.mpr (blockLcm_pos n k)) hM_le_C
  -- Upper bound `crossBlockResultant n m k l ≤ (m + l - n - 1)^(k * l)`
  have hC_le_pow : crossBlockResultant n m k l ≤ ((m + l - n - 1 : ℕ) : ℤ) ^ (k * l) := by
    have hnat_eq : crossBlockResultant n m k l =
        ((∏ i ∈ Finset.Icc (n + 1) (n + k), ∏ j ∈ Finset.Icc (m + 1) (m + l), (j - i) : ℕ) : ℤ) := by
      unfold crossBlockResultant
      push_cast
      refine Finset.prod_congr rfl fun i hi => Finset.prod_congr rfl fun j hj => ?_
      have := Finset.mem_Icc.mp hi; have := Finset.mem_Icc.mp hj
      omega
    have hnat_le : (∏ i ∈ Finset.Icc (n + 1) (n + k), ∏ j ∈ Finset.Icc (m + 1) (m + l), (j - i)) ≤
        (m + l - n - 1) ^ (k * l) := by
      calc
        ∏ i ∈ Finset.Icc (n + 1) (n + k), ∏ j ∈ Finset.Icc (m + 1) (m + l), (j - i)
          ≤ ∏ _i ∈ Finset.Icc (n + 1) (n + k), ∏ _j ∈ Finset.Icc (m + 1) (m + l), (m + l - n - 1) := by
            refine Finset.prod_le_prod fun i hi => Finset.prod_le_prod fun j hj => ?_
            have := Finset.mem_Icc.mp hi; have := Finset.mem_Icc.mp hj
            omega
        _ = (m + l - n - 1) ^ (k * l) := by
            simp only [Finset.prod_const, Nat.card_Icc]
            have h1 : n + k + 1 - (n + 1) = k := by omega
            have h2 : m + l + 1 - (m + 1) = l := by omega
            rw [h1, h2, ← pow_mul, mul_comm]
    rw [hnat_eq]
    exact_mod_cast hnat_le
  have hlog_hi : Real.log (crossBlockResultant n m k l : ℝ) ≤
      ((k * l : ℕ) : ℝ) * Real.log ((m + l - n - 1 : ℕ) : ℝ) := by
    have h1 := Real.log_le_log hC_pos (by exact_mod_cast hC_le_pow :
      (crossBlockResultant n m k l : ℝ) ≤ (((m + l - n - 1 : ℕ) : ℝ) ^ (k * l)))
    rw [Real.log_pow] at h1
    exact h1
  exact ⟨hdvd, hlog_lo, hlog_hi⟩

/-- The vector of `k` consecutive integers `n + 1, ..., n + k` viewed as Smith factors `Fin k → ℕ`. -/
def blockSmithVec (n k : ℕ) : Fin k → ℕ := fun j => n + j.1 + 1

/-- **Theorem 14.8 (100% Unconditional ATG — Direct Application of OpenAI Paper 6's Simultaneous
Matrix Adelic Comparison (`Path13.atg_matrix_adelic_comparison_frobenius` & `cor:A-first`) to
Erdős #677 Block Matrices)**:
For EVERY `k ≥ 1`, EVERY `n, m : ℕ`, EVERY scale `λ > 0`, and EVERY finite set `S` of primes:
1. **Simultaneous Global Adelic Bound on Every Block**:
   `∑_{p ∈ S} matrixLocalLoss (blockSmithVec n k) p λ ≤ λ · log (√k · (n + k))`.
2. **Exact Rough-Prime Local-Loss Formula (`p > k`)**:
   `matrixLocalLoss (blockSmithVec n k) p λ = Real.log (k / ((k - 1) + p ^ (-λ · v_p(M(n, k)))))`.
3. **Exact Simultaneous Local-Loss Invariance & Smooth Concentration under Collisions**:
   Whenever `blockLcm n k = blockLcm m k`, for EVERY prime `p > k` and EVERY scale `λ > 0`,
   `matrixLocalLoss (blockSmithVec n k) p λ = matrixLocalLoss (blockSmithVec m k) p λ`,
   so the difference of simultaneous adelic losses over ANY prime set `S` is supported 100% on
   smooth primes `p ≤ k`! -/
theorem erdos677_atg_adelic_matrix_block_comparison {n m k : ℕ} (hk : 1 ≤ k)
    (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) {lam : ℝ} (hlam : 0 < lam) :
    (∑ p ∈ S, matrixLocalLoss (blockSmithVec n k) p lam ≤
        lam * Real.log (Real.sqrt (k : ℝ) * ((n + k : ℕ) : ℝ))) ∧
    (∀ p, p.Prime → k < p →
        matrixLocalLoss (blockSmithVec n k) p lam =
          Real.log ((k : ℝ) / (((k - 1 : ℕ) : ℝ) +
            (p : ℝ) ^ (-(lam * (((blockLcm n k).factorization p : ℕ) : ℝ)))))) ∧
    (blockLcm n k = blockLcm m k →
      (∀ p, p.Prime → k < p →
          matrixLocalLoss (blockSmithVec n k) p lam =
          matrixLocalLoss (blockSmithVec m k) p lam) ∧
      (∑ p ∈ S, matrixLocalLoss (blockSmithVec m k) p lam) -
          (∑ p ∈ S, matrixLocalLoss (blockSmithVec n k) p lam) =
        ∑ p ∈ S.filter (fun p => p ≤ k),
          (matrixLocalLoss (blockSmithVec m k) p lam -
           matrixLocalLoss (blockSmithVec n k) p lam)) := by
  -- 1. Apply OpenAI Paper 6's `atg_matrix_adelic_comparison_frobenius` to `Matrix.diagonal (blockSmithVec n k)`
  let Dmat : Matrix (Fin k) (Fin k) ℝ := Matrix.diagonal fun j => ((blockSmithVec n k j : ℕ) : ℝ)
  have hdet_D : ((∏ j : Fin k, blockSmithVec n k j : ℕ) : ℝ) ≤ |Dmat.det| := by
    rw [Matrix.det_diagonal]
    have hnn : (0 : ℝ) ≤ ∏ j : Fin k, ((blockSmithVec n k j : ℕ) : ℝ) :=
      Finset.prod_nonneg fun j _ => Nat.cast_nonneg _
    rw [abs_of_nonneg hnn]
    push_cast
    exact le_rfl
  have hfrob_le : frobeniusNorm Dmat ≤ Real.sqrt (k : ℝ) * ((n + k : ℕ) : ℝ) := by
    have hsq : frobeniusNormSq Dmat ≤ (k : ℝ) * ((n + k : ℕ) : ℝ) ^ 2 := by
      unfold frobeniusNormSq Dmat
      calc
        ∑ i : Fin k, ∑ j : Fin k, (Matrix.diagonal (fun t => ((blockSmithVec n k t : ℕ) : ℝ)) i j) ^ 2
          = ∑ i : Fin k, ((blockSmithVec n k i : ℕ) : ℝ) ^ 2 := by
              refine Finset.sum_congr rfl fun i _ => ?_
              rw [Finset.sum_eq_single i]
              · simp [Matrix.diagonal]
              · intro j _ hji; simp [Matrix.diagonal, hji.symm]
              · intro hi; exact absurd (Finset.mem_univ i) hi
        _ ≤ ∑ _i : Fin k, ((n + k : ℕ) : ℝ) ^ 2 := by
              refine Finset.sum_le_sum fun i _ => ?_
              have hle : (blockSmithVec n k i : ℝ) ≤ ((n + k : ℕ) : ℝ) := by
                dsimp [blockSmithVec]; exact_mod_cast (by omega : n + i.1 + 1 ≤ n + k)
              nlinarith [Nat.cast_nonneg (α := ℝ) (blockSmithVec n k i)]
        _ = (k : ℝ) * ((n + k : ℕ) : ℝ) ^ 2 := by simp
    unfold frobeniusNorm
    calc
      Real.sqrt (frobeniusNormSq Dmat)
        ≤ Real.sqrt ((k : ℝ) * ((n + k : ℕ) : ℝ) ^ 2) := Real.sqrt_le_sqrt hsq
      _ = Real.sqrt (k : ℝ) * ((n + k : ℕ) : ℝ) := by
          rw [Real.sqrt_mul (Nat.cast_nonneg k), Real.sqrt_sq (Nat.cast_nonneg _)]
  have hfrob_pos : 0 < frobeniusNorm Dmat := by
    have hsq_pos : 0 < frobeniusNormSq Dmat := by
      unfold frobeniusNormSq Dmat
      have h0 : (0 : ℝ) < (Matrix.diagonal (fun t => ((blockSmithVec n k t : ℕ) : ℝ))
          ⟨0, by omega⟩ ⟨0, by omega⟩) ^ 2 := by
        simp only [Matrix.diagonal_apply_eq, blockSmithVec]
        positivity
      have hterm_nn : ∀ i : Fin k, 0 ≤ ∑ j : Fin k,
          (Matrix.diagonal (fun t => ((blockSmithVec n k t : ℕ) : ℝ)) i j) ^ 2 :=
        fun i => Finset.sum_nonneg fun j _ => sq_nonneg _
      have h1 : (Matrix.diagonal (fun t => ((blockSmithVec n k t : ℕ) : ℝ))
          ⟨0, by omega⟩ ⟨0, by omega⟩) ^ 2 ≤
          ∑ j : Fin k, (Matrix.diagonal (fun t => ((blockSmithVec n k t : ℕ) : ℝ))
            ⟨0, by omega⟩ j) ^ 2 :=
        Finset.single_le_sum (fun j _ => sq_nonneg _) (Finset.mem_univ _)
      have h2 := Finset.single_le_sum (fun i _ => hterm_nn i) (Finset.mem_univ (⟨0, by omega⟩ : Fin k))
      linarith
    exact Real.sqrt_pos.mpr hsq_pos
  have hglobal : ∑ p ∈ S, matrixLocalLoss (blockSmithVec n k) p lam ≤
      lam * Real.log (Real.sqrt (k : ℝ) * ((n + k : ℕ) : ℝ)) := by
    have h1 := atg_matrix_adelic_comparison_frobenius hk (blockSmithVec n k)
      (fun j => by dsimp [blockSmithVec]; omega) Dmat hdet_D S hS hlam
    have h2 : Real.log (frobeniusNorm Dmat) ≤ Real.log (Real.sqrt (k : ℝ) * ((n + k : ℕ) : ℝ)) :=
      Real.log_le_log hfrob_pos hfrob_le
    nlinarith
  -- 2. Exact rough-prime local loss formula (`p > k`) for any `x`
  have hrough_formula : ∀ (x p : ℕ), p.Prime → k < p →
      matrixLocalLoss (blockSmithVec x k) p lam =
        Real.log ((k : ℝ) / (((k - 1 : ℕ) : ℝ) +
          (p : ℝ) ^ (-(lam * (((blockLcm x k).factorization p : ℕ) : ℝ))))) := by
    intro x p hp hpk
    unfold matrixLocalLoss
    congr 2
    obtain ⟨i₀, hi₀_mem, hi₀_eq, _⟩ := exists_max_factorization_blockLcm (n := x) hk hp
    have hi₀_b := Finset.mem_Icc.mp hi₀_mem
    let j₀ : Fin k := ⟨i₀ - (x + 1), by omega⟩
    have hj₀_val : blockSmithVec x k j₀ = i₀ := by dsimp [blockSmithVec, j₀]; omega
    have hother_zero : ∀ j : Fin k, j ≠ j₀ → (blockSmithVec x k j).factorization p = 0 := by
      intro j hjne
      by_contra hnz
      have hp_j : p ∣ blockSmithVec x k j :=
        (hp.dvd_iff_one_le_factorization (by dsimp [blockSmithVec]; omega)).mpr (by omega)
      have hM_ge1 : 1 ≤ (blockLcm x k).factorization p := by
        have hmem_j : blockSmithVec x k j ∈ Finset.Icc (x + 1) (x + k) :=
          Finset.mem_Icc.mpr ⟨by dsimp [blockSmithVec]; omega, by dsimp [blockSmithVec]; omega⟩
        have hdvd : p ∣ blockLcm x k :=
          dvd_trans hp_j (Finset.dvd_lcm (f := id) hmem_j)
        exact (hp.dvd_iff_one_le_factorization (blockLcm_pos x k).ne').mp hdvd
      have hp_i0 : p ∣ i₀ :=
        (hp.dvd_iff_one_le_factorization (by omega)).mpr (by rw [← hi₀_eq]; omega)
      have hne_val : blockSmithVec x k j ≠ i₀ := by
        intro heqv
        apply hjne
        ext; dsimp [blockSmithVec, j₀] at heqv ⊢; omega
      rcases lt_or_gt_of_ne hne_val with hlt | hgt
      · have hle := Nat.le_of_dvd (by omega) (Nat.dvd_sub hp_i0 hp_j)
        dsimp [blockSmithVec] at hle; omega
      · have hle := Nat.le_of_dvd (by omega) (Nat.dvd_sub hp_j hp_i0)
        dsimp [blockSmithVec] at hle; omega
    rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ j₀)]
    have hsum_rest : ∑ j ∈ Finset.univ.erase j₀,
        (p : ℝ) ^ (-(lam * (((blockSmithVec x k j).factorization p : ℕ) : ℝ))) =
        ((k - 1 : ℕ) : ℝ) := by
      have h1 : ∀ j ∈ Finset.univ.erase j₀,
          (p : ℝ) ^ (-(lam * (((blockSmithVec x k j).factorization p : ℕ) : ℝ))) = 1 := by
        intro j hj
        rw [hother_zero j (Finset.ne_of_mem_erase hj)]
        simp
      rw [Finset.sum_congr rfl h1, Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ j₀),
        Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
    rw [hsum_rest, hj₀_val, ← hi₀_eq, add_comm]
  refine ⟨hglobal, hrough_formula n, ?_⟩
  intro heq
  have hinv : ∀ p, p.Prime → k < p →
      matrixLocalLoss (blockSmithVec n k) p lam =
      matrixLocalLoss (blockSmithVec m k) p lam := by
    intro p hp hpk
    rw [hrough_formula n p hp hpk, hrough_formula m p hp hpk, heq]
  refine ⟨hinv, ?_⟩
  rw [← Finset.sum_sub_distrib, ← Finset.sum_filter_add_sum_filter_not S (fun p => p ≤ k)]
  have hzero : ∑ p ∈ S.filter (fun p => ¬ p ≤ k),
      (matrixLocalLoss (blockSmithVec m k) p lam -
       matrixLocalLoss (blockSmithVec n k) p lam) = 0 := by
    refine Finset.sum_eq_zero fun p hp => ?_
    have hp' := Finset.mem_filter.mp hp
    rw [hinv p (hS p hp'.1) (by omega), sub_self]
  rw [hzero, add_zero]

end PillarII_DirectCoreATGOnErdos677

/-! ============================================================================
    PILLAR III: 100%-UNCONDITIONAL POLYNOMIAL `d`-TH ROOT RUNGE EFFECTIVE
    FINITENESS ENGINE FOR ERDŐS #677 (ZERO `tow_6`!)
    ============================================================================ -/

section PillarIII_RungeDthRootEngine

/-- **Theorem 14.9 (100% Unconditional — Exact Polynomial `d`-th Root Decomposition in `ℚ[X]`)**:
For EVERY `d ≥ 2`, `m₀ ≥ 1`, and EVERY monic polynomial `F ∈ ℚ[X]` of degree `d * m₀`,
there exist `Q, R ∈ ℚ[X]` such that `Q` is monic of degree `m₀`, `F = Q^d + R`, and
`R = 0 ∨ R.natDegree < (d - 1) * m₀`. -/
theorem monic_poly_exact_dth_root_decomp {d m₀ : ℕ} (hd : 2 ≤ d) (hm₀ : 1 ≤ m₀)
    {F : Polynomial ℚ} (hF_monic : F.Monic) (hF_deg : F.natDegree = d * m₀) :
    ∃ Q R : Polynomial ℚ,
      Q.Monic ∧ Q.natDegree = m₀ ∧ F = Q ^ d + R ∧ (R = 0 ∨ R.natDegree < (d - 1) * m₀) := by
  have hstep : ∀ s : ℕ, s ≤ m₀ →
      ∃ Q : Polynomial ℚ, Q.Monic ∧ Q.natDegree = m₀ ∧
        (F - Q ^ d = 0 ∨ (F - Q ^ d).natDegree < d * m₀ - s) := by
    intro s
    induction s with
    | zero =>
      intro _
      refine ⟨Polynomial.X ^ m₀, Polynomial.monic_X_pow m₀, Polynomial.natDegree_X_pow m₀, ?_⟩
      by_cases h0 : F - (Polynomial.X ^ m₀) ^ d = 0
      · exact Or.inl h0
      · right
        rw [Nat.sub_zero]
        have hpow_eq : (Polynomial.X ^ m₀ : Polynomial ℚ) ^ d = Polynomial.X ^ (d * m₀) := by
          rw [← pow_mul, mul_comm]
        rw [hpow_eq] at h0 ⊢
        have hle : (F - Polynomial.X ^ (d * m₀)).natDegree ≤ d * m₀ := by
          refine le_trans (Polynomial.natDegree_sub_le _ _) ?_
          rw [hF_deg, Polynomial.natDegree_X_pow]; exact max_le le_rfl le_rfl
        have hne_deg : (F - Polynomial.X ^ (d * m₀)).natDegree ≠ d * m₀ := by
          intro heq
          have hlc_ne := Polynomial.leadingCoeff_ne_zero.mpr h0
          rw [Polynomial.leadingCoeff, heq, Polynomial.coeff_sub, ← hF_deg, ← Polynomial.leadingCoeff,
            hF_monic.leadingCoeff, hF_deg, Polynomial.coeff_X_pow_self, sub_self] at hlc_ne
          exact hlc_ne rfl
        omega
    | succ s ih =>
      intro hs
      obtain ⟨Q, hQ_mon, hQ_deg, hrem⟩ := ih (by omega)
      rcases hrem with h0 | hlt
      · exact ⟨Q, hQ_mon, hQ_deg, Or.inl h0⟩
      · by_cases hlt' : (F - Q ^ d).natDegree < d * m₀ - (s + 1)
        · exact ⟨Q, hQ_mon, hQ_deg, Or.inr hlt'⟩
        · set target : ℕ := d * m₀ - (s + 1)
          have hdeg_eq : (F - Q ^ d).natDegree = target := by omega
          set c : ℚ := (F - Q ^ d).coeff target
          set δ : Polynomial ℚ := Polynomial.C (c / (d : ℚ)) * Polynomial.X ^ (m₀ - (s + 1))
          set Q' : Polynomial ℚ := Q + δ
          have hδ_deg_lt : δ.natDegree < m₀ := by
            by_cases hc : c / (d : ℚ) = 0
            · have hδ0 : δ = 0 := by simp [δ, hc]
              rw [hδ0, Polynomial.natDegree_zero]; omega
            · rw [Polynomial.natDegree_C_mul_X_pow _ _ hc]; omega
          have hQ'_mon : Q'.Monic :=
            hQ_mon.add_of_left (Polynomial.degree_lt_degree (by rw [hQ_deg]; exact hδ_deg_lt))
          have hQ'_deg : Q'.natDegree = m₀ := by
            rw [Polynomial.natDegree_add_eq_left_of_natDegree_lt (by rw [hQ_deg]; exact hδ_deg_lt),
              hQ_deg]
          refine ⟨Q', hQ'_mon, hQ'_deg, ?_⟩
          by_cases h0' : F - Q' ^ d = 0
          · exact Or.inl h0'
          · right
            -- Show `(F - Q'^d).coeff k = 0` for all `k ≥ target`
            suffices hzero_ge : ∀ k : ℕ, target ≤ k → (F - Q' ^ d).coeff k = 0 by
              by_contra hge
              have hge' : target ≤ (F - Q' ^ d).natDegree := by omega
              have hlc := Polynomial.leadingCoeff_ne_zero.mpr h0'
              rw [Polynomial.leadingCoeff] at hlc
              exact hlc (hzero_ge _ hge')
            intro k hk
            -- Expand `Q'^d = (Q + δ)^d = Q^d + d * Q^(d-1) * δ + ∑_{j ≤ d-2} C(d,j) Q^j δ^(d-j)`
            have hbin : Q' ^ d = ∑ j ∈ Finset.range (d + 1),
                Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ) := add_pow Q δ d
            -- Split off `j = d` (`Q^d`) and `j = d - 1` (`d * Q^(d-1) * δ`)
            have hsplit_d : Q' ^ d - Q ^ d =
                (d : Polynomial ℚ) * Q ^ (d - 1) * δ +
                ∑ j ∈ Finset.range (d - 1), Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ) := by
              have h1 : d + 1 = (d - 1) + 1 + 1 := by omega
              rw [hbin, h1, Finset.sum_range_succ, Finset.sum_range_succ]
              have hlast1 : (d - 1) + 1 = d := by omega
              rw [hlast1, Nat.sub_self, pow_zero, mul_one, Nat.choose_self, Nat.cast_one, mul_one]
              have hsub1 : d - (d - 1) = 1 := by omega
              have hch : d.choose (d - 1) = d := by
                have h2 := Nat.choose_symm (by omega : 1 ≤ d)
                rw [Nat.choose_one_right] at h2
                exact h2
              rw [hsub1, pow_one, hch]
              ring
            have hdiff_eq : F - Q' ^ d = (F - Q ^ d) - (d : Polynomial ℚ) * Q ^ (d - 1) * δ -
                ∑ j ∈ Finset.range (d - 1), Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ) := by
              linear_combination -hsplit_d
            rw [hdiff_eq, Polynomial.coeff_sub, Polynomial.coeff_sub, Polynomial.finsetSum_coeff]
            -- Every tail term `j ≤ d - 2` has degree `< target ≤ k`, hence coeff `k` is `0`!
            have htail_zero : ∀ j ∈ Finset.range (d - 1),
                (Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ)).coeff k = 0 := by
              intro j hj
              have hj' : j < d - 1 := Finset.mem_range.mp hj
              have hdeg_le : (Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ)).natDegree < target := by
                have h1 : (Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ)).natDegree ≤
                    (Q ^ j * δ ^ (d - j)).natDegree + ((d.choose j : Polynomial ℚ)).natDegree :=
                  Polynomial.natDegree_mul_le
                have hnat_c : ((d.choose j : Polynomial ℚ)).natDegree = 0 := by
                  rw [← Polynomial.C_eq_natCast]; exact Polynomial.natDegree_C _
                have h2 : (Q ^ j * δ ^ (d - j)).natDegree ≤ (Q ^ j).natDegree + (δ ^ (d - j)).natDegree :=
                  Polynomial.natDegree_mul_le
                have h3 : (Q ^ j).natDegree ≤ j * m₀ := by
                  rw [← hQ_deg]; exact Polynomial.natDegree_pow_le
                have hδ_le : δ.natDegree ≤ m₀ - (s + 1) := by
                  dsimp only [δ]
                  refine le_trans Polynomial.natDegree_mul_le ?_
                  rw [Polynomial.natDegree_C, zero_add, Polynomial.natDegree_X_pow]
                have h4 : (δ ^ (d - j)).natDegree ≤ (d - j) * (m₀ - (s + 1)) :=
                  le_trans Polynomial.natDegree_pow_le (Nat.mul_le_mul_left _ hδ_le)
                have hdj : 2 ≤ d - j := by omega
                have hmul_le : (d - j) * (s + 1) ≤ d * m₀ :=
                  Nat.mul_le_mul (Nat.sub_le d j) hs
                have h5 : j * m₀ + (d - j) * (m₀ - (s + 1)) = d * m₀ - (d - j) * (s + 1) := by
                  zify [hs, show j ≤ d by omega, hmul_le]
                  ring
                have h6 : s + 1 < (d - j) * (s + 1) := by nlinarith
                calc
                  (Q ^ j * δ ^ (d - j) * (d.choose j : Polynomial ℚ)).natDegree
                    ≤ j * m₀ + (d - j) * (m₀ - (s + 1)) := by omega
                  _ = d * m₀ - (d - j) * (s + 1) := h5
                  _ < d * m₀ - (s + 1) := by omega
              exact Polynomial.coeff_eq_zero_of_natDegree_lt (lt_of_lt_of_le hdeg_le hk)
            rw [Finset.sum_eq_zero htail_zero, sub_zero]
            -- Evaluate the main cancellation `(F - Q^d).coeff k - (d * Q^(d-1) * δ).coeff k`
            have hmain_eq : (d : Polynomial ℚ) * Q ^ (d - 1) * δ =
                Polynomial.C c * (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))) := by
              have hd_ne : (d : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
              dsimp only [δ]
              rw [← Polynomial.C_eq_natCast]
              calc
                Polynomial.C (d : ℚ) * Q ^ (d - 1) * (Polynomial.C (c / (d : ℚ)) * Polynomial.X ^ (m₀ - (s + 1)))
                  = (Polynomial.C (d : ℚ) * Polynomial.C (c / (d : ℚ))) * (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))) := by ring
                _ = Polynomial.C ((d : ℚ) * (c / (d : ℚ))) * (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))) := by rw [← map_mul]
                _ = Polynomial.C c * (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))) := by rw [mul_div_cancel₀ c hd_ne]
            rw [hmain_eq, Polynomial.coeff_C_mul]
            have hQpow_mon : (Q ^ (d - 1)).Monic := hQ_mon.pow (d - 1)
            have hQpow_deg : (Q ^ (d - 1)).natDegree = (d - 1) * m₀ := by
              rw [Polynomial.natDegree_pow' (by rw [hQ_mon.leadingCoeff, one_pow]; norm_num), hQ_deg]
            have hprod_mon : (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))).Monic :=
              hQpow_mon.mul (Polynomial.monic_X_pow _)
            have hprod_deg : (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))).natDegree = target := by
              rw [hQpow_mon.natDegree_mul (Polynomial.monic_X_pow _), hQpow_deg, Polynomial.natDegree_X_pow]
              dsimp only [target]
              zify [show s + 1 ≤ m₀ by omega, show 1 ≤ d by omega, show s + 1 ≤ d * m₀ by nlinarith]
              ring
            by_cases hk_eq : k = target
            · subst hk_eq
              have hlead : (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))).coeff target = 1 := by
                rw [← hprod_deg, ← Polynomial.leadingCoeff, hprod_mon.leadingCoeff]
              rw [hlead, mul_one]
              exact sub_self c
            · have hk_gt : target < k := by omega
              have h1 : (F - Q ^ d).coeff k = 0 :=
                Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [hdeg_eq]; exact hk_gt)
              have h2 : (Q ^ (d - 1) * Polynomial.X ^ (m₀ - (s + 1))).coeff k = 0 :=
                Polynomial.coeff_eq_zero_of_natDegree_lt (by rw [hprod_deg]; exact hk_gt)
              rw [h1, h2, mul_zero, sub_zero]
  obtain ⟨Q, hQ_mon, hQ_deg, hrem⟩ := hstep m₀ le_rfl
  have hdeg_eq : d * m₀ - m₀ = (d - 1) * m₀ := by
    zify [show 1 ≤ d by omega, show m₀ ≤ d * m₀ by nlinarith]; ring
  rw [hdeg_eq] at hrem
  exact ⟨Q, F - Q ^ d, hQ_mon, hQ_deg, by ring, hrem⟩

/-- **Theorem 14.10 (100% Unconditional — Nonvanishing of the `d`-th Root Remainder of `f_k`)**:
For EVERY `k ≥ 2` and EVERY `d ≥ 2`, `risingBlockPoly ℚ k` is NEVER a `d`-th power in `ℚ[X]`,
so the remainder `R` in `risingBlockPoly ℚ k = Q^d + R` is ALWAYS nonzero! -/
theorem blockPolyQ_dth_root_remainder_ne_zero {k d : ℕ} (hk : 2 ≤ k) (hd : 2 ≤ d)
    (Q R : Polynomial ℚ) (heq : risingBlockPoly ℚ k = Q ^ d + R) : R ≠ 0 := by
  intro hR0
  rw [hR0, add_zero] at heq
  -- Evaluate at `-1`: `risingBlockPoly ℚ k` vanishes at `-1`, so `Q` vanishes at `-1`
  have hf_root : (risingBlockPoly ℚ k).eval (-1) = 0 := by
    unfold risingBlockPoly
    rw [Polynomial.eval_prod]
    exact Finset.prod_eq_zero (Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩) (by simp)
  have hQ_root : Q.eval (-1) = 0 := by
    have hpow : (Q.eval (-1)) ^ d = 0 := by
      rw [← Polynomial.eval_pow, ← heq]; exact hf_root
    exact eq_zero_of_pow_eq_zero hpow
  have hX1_dvd_Q : (Polynomial.X + 1 : Polynomial ℚ) ∣ Q := by
    have h := Polynomial.dvd_iff_isRoot.mpr hQ_root
    simpa [sub_neg_eq_add] using h
  rcases hX1_dvd_Q with ⟨U, hU⟩
  have hX1_sq_dvd : (Polynomial.X + 1 : Polynomial ℚ) ^ 2 ∣ risingBlockPoly ℚ k := by
    rw [heq, hU, mul_pow]
    refine dvd_mul_of_dvd_left ?_ _
    exact pow_dvd_pow _ hd
  -- Factor `risingBlockPoly ℚ k = (X + 1) * ∏_{i ∈ Icc 1 k \ {1}} (X + i)`
  have hfac : risingBlockPoly ℚ k = (Polynomial.X + 1 : Polynomial ℚ) *
      ∏ i ∈ (Finset.Icc 1 k).erase 1, (Polynomial.X + Polynomial.C (i : ℚ)) := by
    unfold risingBlockPoly
    have h1 : 1 ∈ Finset.Icc 1 k := Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩
    rw [← Finset.mul_prod_erase _ _ h1]
    simp
  have hX1_ne : (Polynomial.X + 1 : Polynomial ℚ) ≠ 0 := (Polynomial.monic_X_add_C (1 : ℚ)).ne_zero
  rcases hX1_sq_dvd with ⟨W, hW⟩
  rw [hfac, sq, mul_assoc] at hW
  have hcancel : ∏ i ∈ (Finset.Icc 1 k).erase 1, (Polynomial.X + Polynomial.C (i : ℚ)) =
      (Polynomial.X + 1) * W := mul_left_cancel₀ hX1_ne hW
  have heval := congrArg (fun p => p.eval (-1 : ℚ)) hcancel
  simp only [Polynomial.eval_prod, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_X,
    Polynomial.eval_one, neg_add_cancel, zero_mul] at heval
  rw [Finset.prod_eq_zero_iff] at heval
  obtain ⟨i, hi_mem, hi_zero⟩ := heval
  have hi_ne1 : i ≠ 1 := Finset.ne_of_mem_erase hi_mem
  simp only [Polynomial.eval_C] at hi_zero
  have hcast : ((i : ℕ) : ℚ) = ((1 : ℕ) : ℚ) := by push_cast; linarith
  exact hi_ne1 (Nat.cast_injective hcast)

/-- Helper: clear denominators of any `P ∈ ℚ[X]` by an explicit positive integer `D ≥ 1`. -/
lemma exists_int_poly_mul_den (P : Polynomial ℚ) :
    ∃ (D : ℕ) (PZ : Polynomial ℤ), 1 ≤ D ∧
      PZ.map (Int.castRingHom ℚ) = Polynomial.C (D : ℚ) * P := by
  set D : ℕ := ∏ i ∈ P.support, (P.coeff i).den
  have hD_pos : 1 ≤ D := Finset.prod_pos fun i _ => (P.coeff i).pos
  let PZ : Polynomial ℤ := ∑ i ∈ P.support,
    Polynomial.C (((D / (P.coeff i).den : ℕ) : ℤ) * (P.coeff i).num) * Polynomial.X ^ i
  refine ⟨D, PZ, hD_pos, ?_⟩
  ext n
  rw [Polynomial.coeff_map, Polynomial.coeff_C_mul]
  dsimp only [PZ]
  rw [Polynomial.finsetSum_coeff]
  have hterm : ∀ i ∈ P.support,
      (Polynomial.C (((D / (P.coeff i).den : ℕ) : ℤ) * (P.coeff i).num) * Polynomial.X ^ i).coeff n =
        if i = n then ((D / (P.coeff i).den : ℕ) : ℤ) * (P.coeff i).num else 0 := by
    intro i _
    rw [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
    by_cases h : n = i
    · subst h; simp
    · simp [h, Ne.symm h]
  rw [Finset.sum_congr rfl hterm]
  by_cases hn : n ∈ P.support
  · simp only [Finset.sum_ite_eq', hn, ↓reduceIte, Int.coe_castRingHom]
    have hdvd : (P.coeff n).den ∣ D := Finset.dvd_prod_of_mem _ hn
    have hmul_den : ((D / (P.coeff n).den : ℕ) : ℚ) * ((P.coeff n).den : ℚ) = (D : ℚ) := by
      exact_mod_cast Nat.div_mul_cancel hdvd
    have hden_ne : ((P.coeff n).den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (P.coeff n).den_nz
    push_cast
    calc
      ((D / (P.coeff n).den : ℕ) : ℚ) * ((P.coeff n).num : ℚ)
        = (((D / (P.coeff n).den : ℕ) : ℚ) * ((P.coeff n).den : ℚ)) *
            (((P.coeff n).num : ℚ) / ((P.coeff n).den : ℚ)) := by field_simp [hden_ne]
      _ = (D : ℚ) * P.coeff n := by rw [hmul_den, Rat.num_div_den]
  · simp only [Finset.sum_ite_eq', hn, ↓reduceIte, map_zero]
    rw [Polynomial.notMem_support_iff.mp hn, mul_zero]

/-- Elementary real polynomial magnitude bound: `|P.eval x| ≤ C * x ^ s` for all `x ≥ 1`
whenever `P.natDegree ≤ s`. -/
lemma poly_abs_eval_le_const_pow (P : Polynomial ℝ) {s : ℕ} (hs : P.natDegree ≤ s) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x : ℝ, 1 ≤ x → |P.eval x| ≤ C * x ^ s := by
  refine ⟨∑ i ∈ Finset.range (s + 1), |P.coeff i|,
    Finset.sum_nonneg fun _ _ => abs_nonneg _, ?_⟩
  intro x hx
  have hx_nn : 0 ≤ x := by linarith
  have heval : P.eval x = ∑ i ∈ Finset.range (s + 1), P.coeff i * x ^ i := by
    rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hs)]
  rw [heval]
  calc
    |∑ i ∈ Finset.range (s + 1), P.coeff i * x ^ i|
      ≤ ∑ i ∈ Finset.range (s + 1), |P.coeff i * x ^ i| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i ∈ Finset.range (s + 1), |P.coeff i| * x ^ i := by
        refine Finset.sum_congr rfl fun i _ => by rw [abs_mul, abs_of_nonneg (pow_nonneg hx_nn i)]
    _ ≤ ∑ i ∈ Finset.range (s + 1), |P.coeff i| * x ^ s := by
        refine Finset.sum_le_sum fun i hi => ?_
        have hi' : i ≤ s := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
        exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hx hi') (abs_nonneg _)
    _ = (∑ i ∈ Finset.range (s + 1), |P.coeff i|) * x ^ s := (Finset.sum_mul _ _ _).symm

/-- Elementary leading-term asymptotic error bound: for any `P ∈ ℝ[X]` of degree `r ≥ 1`,
`|P.eval x - P.leadingCoeff * x^r| ≤ C * x^(r - 1)` for all `x ≥ 1`. -/
lemma poly_leading_error_R (P : Polynomial ℝ) (hr : 1 ≤ P.natDegree) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x : ℝ, 1 ≤ x →
      |P.eval x - P.leadingCoeff * x ^ P.natDegree| ≤ C * x ^ (P.natDegree - 1) := by
  set r := P.natDegree
  refine ⟨∑ i ∈ Finset.range r, |P.coeff i|, Finset.sum_nonneg fun _ _ => abs_nonneg _, ?_⟩
  intro x hx
  have hx_nn : 0 ≤ x := by linarith
  have heval : P.eval x = (∑ i ∈ Finset.range r, P.coeff i * x ^ i) + P.leadingCoeff * x ^ r := by
    rw [Polynomial.eval_eq_sum_range, Finset.sum_range_succ, Polynomial.leadingCoeff]
  rw [heval, add_sub_cancel_right]
  calc
    |∑ i ∈ Finset.range r, P.coeff i * x ^ i|
      ≤ ∑ i ∈ Finset.range r, |P.coeff i * x ^ i| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i ∈ Finset.range r, |P.coeff i| * x ^ i := by
        refine Finset.sum_congr rfl fun i _ => by rw [abs_mul, abs_of_nonneg (pow_nonneg hx_nn i)]
    _ ≤ ∑ i ∈ Finset.range r, |P.coeff i| * x ^ (r - 1) := by
        refine Finset.sum_le_sum fun i hi => ?_
        have hi' : i ≤ r - 1 := by have := Finset.mem_range.mp hi; omega
        exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hx hi') (abs_nonneg _)
    _ = (∑ i ∈ Finset.range r, |P.coeff i|) * x ^ (r - 1) := (Finset.sum_mul _ _ _).symm

/-- Relating `blockProd n k` to `(risingBlockPoly ℤ k).eval (n : ℤ)`. -/
lemma risingBlockPoly_eval_eq_blockProd (n k : ℕ) :
    (risingBlockPoly ℤ k).eval (n : ℤ) = (blockProd n k : ℤ) := by
  rw [blockProd_eq_range]
  unfold risingBlockPoly
  rw [Polynomial.eval_prod]
  push_cast
  refine Finset.prod_bij (fun i _ => i - 1)
    (fun i hi => Finset.mem_range.mpr (by have := Finset.mem_Icc.mp hi; omega))
    (fun a ha b hb h => by have := Finset.mem_Icc.mp ha; have := Finset.mem_Icc.mp hb; omega)
    (fun j hj => ⟨j + 1, Finset.mem_Icc.mpr ⟨by omega, by have := Finset.mem_range.mp hj; omega⟩, by omega⟩)
    (fun i hi => by
      have hi' := Finset.mem_Icc.mp hi
      simp only [Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_C]
      omega)

private lemma eval_map_int_real (P : Polynomial ℤ) (x : ℕ) :
    ((P.eval (x : ℤ) : ℤ) : ℝ) = (P.map (Int.castRingHom ℝ)).eval (x : ℝ) := by
  rw [Polynomial.eval_map]
  have h := (Polynomial.eval₂_hom (f := Int.castRingHom ℝ) (p := P) (x : ℤ)).symm
  simpa only [Int.coe_castRingHom, Int.cast_natCast] using h

private lemma runge_ratio_contradiction {d m₀ r q p : ℕ}
    (hr_lt : r < d * m₀) (hq : 1 ≤ q) (hqp : q < p)
    {δ D L Qn Qm Rn Rm n m : ℝ}
    (hδ_pos : 0 < δ) (hδ_half : δ < 1 / 2)
    (hδ_ratio : ((1 + δ) / (1 - δ)) ^ (r + m₀) < (p : ℝ) / (q : ℝ))
    (hD : 0 < D) (hL : 0 < L) (hn : 0 < n) (hm_nn : 0 ≤ m)
    (hQn_hi : Qn ≤ (1 + δ) * D * n ^ m₀)
    (hQm_lo : (1 - δ) * D * m ^ m₀ ≤ Qm)
    (hRn_lo : (1 - δ) * L * n ^ r ≤ Rn)
    (hRm_hi : Rm ≤ (1 + δ) * L * m ^ r)
    (hQ_eq : (q : ℝ) * Qm = (p : ℝ) * Qn)
    (hR_eq : (p : ℝ) ^ d * Rn = (q : ℝ) ^ d * Rm) : False := by
  have h1md_pos : 0 < 1 - δ := by linarith
  have h1pd_pos : 0 < 1 + δ := by linarith
  have hq_pos : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr (by omega)
  have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
  have hrat1 : (m / n) ^ m₀ ≤ ((p : ℝ) / (q : ℝ)) * ((1 + δ) / (1 - δ)) := by
    have hmul : (q : ℝ) * ((1 - δ) * D * m ^ m₀) ≤ (p : ℝ) * ((1 + δ) * D * n ^ m₀) := by
      calc (q : ℝ) * ((1 - δ) * D * m ^ m₀)
          ≤ (q : ℝ) * Qm := mul_le_mul_of_nonneg_left hQm_lo hq_pos.le
        _ = (p : ℝ) * Qn := hQ_eq
        _ ≤ (p : ℝ) * ((1 + δ) * D * n ^ m₀) := mul_le_mul_of_nonneg_left hQn_hi hp_pos.le
    rw [div_pow, div_le_iff₀ (pow_pos hn m₀)]
    have hdenom : 0 < (q : ℝ) * (1 - δ) * D := by positivity
    rw [show ((p : ℝ) / (q : ℝ)) * ((1 + δ) / (1 - δ)) * n ^ m₀ =
        ((p : ℝ) * ((1 + δ) * D * n ^ m₀)) / ((q : ℝ) * (1 - δ) * D) by
          field_simp [hq_pos.ne', h1md_pos.ne', hD.ne']]
    rw [le_div_iff₀ hdenom]
    linarith
  have hrat2 : ((p : ℝ) / (q : ℝ)) ^ d * ((1 - δ) / (1 + δ)) ≤ (m / n) ^ r := by
    have hmul : (p : ℝ) ^ d * ((1 - δ) * L * n ^ r) ≤ (q : ℝ) ^ d * ((1 + δ) * L * m ^ r) := by
      calc (p : ℝ) ^ d * ((1 - δ) * L * n ^ r)
          ≤ (p : ℝ) ^ d * Rn := mul_le_mul_of_nonneg_left hRn_lo (pow_nonneg hp_pos.le d)
        _ = (q : ℝ) ^ d * Rm := hR_eq
        _ ≤ (q : ℝ) ^ d * ((1 + δ) * L * m ^ r) := mul_le_mul_of_nonneg_left hRm_hi (pow_nonneg hq_pos.le d)
    rw [div_pow m n r, le_div_iff₀ (pow_pos hn r)]
    have hdenom : 0 < (q : ℝ) ^ d * (1 + δ) * L := by positivity
    rw [show ((p : ℝ) / (q : ℝ)) ^ d * ((1 - δ) / (1 + δ)) * n ^ r =
        ((p : ℝ) ^ d * ((1 - δ) * L * n ^ r)) / ((q : ℝ) ^ d * (1 + δ) * L) by
          rw [div_pow]; field_simp [hq_pos.ne', h1pd_pos.ne', hL.ne']]
    rw [div_le_iff₀ hdenom]
    linarith
  have hcomb : (((p : ℝ) / (q : ℝ)) ^ d * ((1 - δ) / (1 + δ))) ^ m₀ ≤
      (((p : ℝ) / (q : ℝ)) * ((1 + δ) / (1 - δ))) ^ r := by
    calc (((p : ℝ) / (q : ℝ)) ^ d * ((1 - δ) / (1 + δ))) ^ m₀
        ≤ ((m / n) ^ r) ^ m₀ := pow_le_pow_left₀ (by positivity) hrat2 m₀
      _ = ((m / n) ^ m₀) ^ r := by rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ (((p : ℝ) / (q : ℝ)) * ((1 + δ) / (1 - δ))) ^ r :=
          pow_le_pow_left₀ (pow_nonneg (div_nonneg hm_nn hn.le) m₀) hrat1 r
  rw [mul_pow, mul_pow, ← pow_mul] at hcomb
  have hgap_ge1 : 1 ≤ d * m₀ - r := by omega
  have hstep_pow : ((p : ℝ) / (q : ℝ)) ^ (d * m₀ - r) ≤ ((1 + δ) / (1 - δ)) ^ (r + m₀) := by
    have hsplit_p : ((p : ℝ) / (q : ℝ)) ^ (d * m₀) =
        ((p : ℝ) / (q : ℝ)) ^ r * ((p : ℝ) / (q : ℝ)) ^ (d * m₀ - r) := by
      rw [← pow_add, Nat.add_sub_of_le hr_lt.le]
    have hinv_eq : ((1 - δ) / (1 + δ)) ^ m₀ * ((1 + δ) / (1 - δ)) ^ m₀ = 1 := by
      rw [← mul_pow]; field_simp [h1md_pos.ne', h1pd_pos.ne']; exact one_pow m₀
    have h1 : ((p : ℝ) / (q : ℝ)) ^ r * ((p : ℝ) / (q : ℝ)) ^ (d * m₀ - r) ≤
        ((p : ℝ) / (q : ℝ)) ^ r * ((1 + δ) / (1 - δ)) ^ (r + m₀) := by
      rw [← hsplit_p, pow_add]
      have hm := mul_le_mul_of_nonneg_right hcomb (by positivity : 0 ≤ ((1 + δ) / (1 - δ)) ^ m₀)
      calc ((p : ℝ) / (q : ℝ)) ^ (d * m₀)
          = ((p : ℝ) / (q : ℝ)) ^ (d * m₀) * (((1 - δ) / (1 + δ)) ^ m₀ * ((1 + δ) / (1 - δ)) ^ m₀) := by
              rw [hinv_eq, mul_one]
        _ = (((p : ℝ) / (q : ℝ)) ^ (d * m₀) * ((1 - δ) / (1 + δ)) ^ m₀) * ((1 + δ) / (1 - δ)) ^ m₀ := by ring
        _ ≤ (((p : ℝ) / (q : ℝ)) ^ r * ((1 + δ) / (1 - δ)) ^ r) * ((1 + δ) / (1 - δ)) ^ m₀ := hm
        _ = ((p : ℝ) / (q : ℝ)) ^ r * (((1 + δ) / (1 - δ)) ^ r * ((1 + δ) / (1 - δ)) ^ m₀) := by ring
    exact le_of_mul_le_mul_left h1 (pow_pos (div_pos hp_pos hq_pos) r)
  have hpq_ge1 : (1 : ℝ) ≤ (p : ℝ) / (q : ℝ) := by
    rw [one_le_div hq_pos]; exact_mod_cast hqp.le
  have hpq_le_pow : (p : ℝ) / (q : ℝ) ≤ ((p : ℝ) / (q : ℝ)) ^ (d * m₀ - r) := by
    simpa using pow_le_pow_right₀ hpq_ge1 hgap_ge1
  linarith

private lemma poly_abs_eval_leading_sandwich {P : Polynomial ℝ} {r : ℕ} {C L δ x : ℝ}
    (hr : 1 ≤ r) (hδ : 0 < δ) (hL_ne : L ≠ 0)
    (herr : |P.eval x - L * x ^ r| ≤ C * x ^ (r - 1))
    (hx1 : 1 ≤ x) (hx_gt : C / (δ * |L|) < x) :
    (1 - δ) * |L| * x ^ r ≤ |P.eval x| ∧ |P.eval x| ≤ (1 + δ) * |L| * x ^ r := by
  have hx0 : 0 ≤ x := by linarith
  have hlc_pos : 0 < |L| := abs_pos.mpr hL_ne
  have hC_le : C ≤ δ * |L| * x := by
    have := (div_lt_iff₀ (mul_pos hδ hlc_pos)).mp hx_gt; linarith
  have hpow_eq : x * x ^ (r - 1) = x ^ r := by rw [← pow_succ', Nat.sub_add_cancel hr]
  have herr2 : |P.eval x - L * x ^ r| ≤ δ * |L| * x ^ r := by
    calc |P.eval x - L * x ^ r| ≤ C * x ^ (r - 1) := herr
      _ ≤ (δ * |L| * x) * x ^ (r - 1) := mul_le_mul_of_nonneg_right hC_le (pow_nonneg hx0 _)
      _ = δ * |L| * x ^ r := by rw [mul_assoc, hpow_eq]
  have htri1 : |L * x ^ r| - |P.eval x| ≤ |P.eval x - L * x ^ r| := by
    rw [abs_sub_comm]; exact abs_sub_abs_le_abs_sub _ _
  have htri2 : |P.eval x| - |L * x ^ r| ≤ |P.eval x - L * x ^ r| := abs_sub_abs_le_abs_sub _ _
  have habs_lead : |L * x ^ r| = |L| * x ^ r := by rw [abs_mul, abs_of_nonneg (pow_nonneg hx0 _)]
  rw [habs_lead] at htri1 htri2
  exact ⟨by linarith, by linarith⟩

private lemma runge_linear_bound {k d q p n m : ℕ} (hk : 2 ≤ k) (hd : 2 ≤ d) (hdk : d ≤ k)
    (hq : 1 ≤ q) (hqp : q < p) (heq : q ^ d * blockProd m k = p ^ d * blockProd n k) :
    n < m ∧ m ≤ p * (n + k) := by
  have hlt_nm : n < m := by
    by_contra hge
    have hm_le_n : m ≤ n := by omega
    have hP_le : blockProd m k ≤ blockProd n k := by
      rw [blockProd_eq_range, blockProd_eq_range]
      exact Finset.prod_le_prod fun i _ => by omega
    have hqd_lt : q ^ d < p ^ d := Nat.pow_lt_pow_left hqp (by omega)
    have h1 : q ^ d * blockProd m k < p ^ d * blockProd n k :=
      lt_of_le_of_lt (Nat.mul_le_mul_left _ hP_le) (Nat.mul_lt_mul_of_pos_right hqd_lt (blockProd_pos n k))
    omega
  have hm1_pow : (m + 1) ^ k ≤ blockProd m k := by
    rw [blockProd_eq_range]
    calc (m + 1) ^ k = ∏ _i ∈ Finset.range k, (m + 1) := by simp
      _ ≤ ∏ i ∈ Finset.range k, (m + 1 + i) := Finset.prod_le_prod fun i _ => by omega
  have hn_pow : blockProd n k ≤ (n + k) ^ k := by
    rw [blockProd_eq_range]
    calc ∏ i ∈ Finset.range k, (n + 1 + i) ≤ ∏ _i ∈ Finset.range k, (n + k) :=
          Finset.prod_le_prod fun i hi => by have := Finset.mem_range.mp hi; omega
      _ = (n + k) ^ k := by simp
  have hp_pow : p ^ d ≤ p ^ k := Nat.pow_le_pow_right (by omega) hdk
  have hpow_le : (m + 1) ^ k ≤ (p * (n + k)) ^ k := by
    rw [mul_pow]
    calc (m + 1) ^ k ≤ blockProd m k := hm1_pow
      _ ≤ q ^ d * blockProd m k := Nat.le_mul_of_pos_left _ (pow_pos (by omega) d)
      _ = p ^ d * blockProd n k := heq
      _ ≤ p ^ k * (n + k) ^ k := Nat.mul_le_mul hp_pow hn_pow
  have hm1_le : m + 1 ≤ p * (n + k) := (Nat.pow_le_pow_iff_left (by omega : k ≠ 0)).mp hpow_le
  exact ⟨hlt_nm, by omega⟩

private lemma runge_delta_exists (M : ℕ) {q p : ℕ} (hq : 1 ≤ q) (hqp : q < p) :
    ∃ δ : ℝ, 0 < δ ∧ δ < 1 / 2 ∧ ((1 + δ) / (1 - δ)) ^ M < (p : ℝ) / (q : ℝ) := by
  have hcont : ContinuousAt (fun x : ℝ => ((1 + x) / (1 - x)) ^ M) 0 :=
    ((continuousAt_const.add continuousAt_id).div (continuousAt_const.sub continuousAt_id) (by norm_num)).pow _
  have hgt1 : (1 : ℝ) < (p : ℝ) / (q : ℝ) := by
    rw [one_lt_div (Nat.cast_pos.mpr (by omega))]; exact_mod_cast hqp
  have hlim : Filter.Tendsto (fun x : ℝ => ((1 + x) / (1 - x)) ^ M) (nhds 0) (nhds 1) := by
    have h := hcont.tendsto; norm_num at h; exact h
  have hev := hlim.eventually (gt_mem_nhds hgt1)
  rw [Metric.eventually_nhds_iff] at hev
  obtain ⟨r₀, hr₀_pos, hr₀⟩ := hev
  set δ : ℝ := min (r₀ / 2) (1 / 4)
  have hδ_pos : 0 < δ := lt_min (by linarith) (by norm_num)
  have hδ_lt_half : δ < 1 / 2 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hδ_dist : dist δ 0 < r₀ := by
    rw [Real.dist_eq, sub_zero, abs_of_pos hδ_pos]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  exact ⟨δ, hδ_pos, hδ_lt_half, hr₀ hδ_dist⟩

private lemma runge_solution_n_bound {k d m₀ q p D : ℕ}
    (hd : 2 ≤ d) (hm₀ : 1 ≤ m₀) (hq : 1 ≤ q) (hqp : q < p) (hD_pos : 1 ≤ D)
    {QZ RZ : Polynomial ℤ} {QR RR : Polynomial ℝ}
    (hRZ_ne : RZ ≠ 0) (hRZ_deg_lt : RZ.natDegree < (d - 1) * m₀)
    (hRR_lc_ne : RR.leadingCoeff ≠ 0)
    (hQR_eval : ∀ x : ℕ, ((QZ.eval (x : ℤ) : ℤ) : ℝ) = QR.eval (x : ℝ))
    (hRR_eval : ∀ x : ℕ, ((RZ.eval (x : ℤ) : ℤ) : ℝ) = RR.eval (x : ℝ))
    (hD_id : ∀ x : ℕ, (D : ℤ) ^ d * (blockProd x k : ℤ) = (QZ.eval (x : ℤ)) ^ d + RZ.eval (x : ℤ))
    {CQ CR_abs CR1 δ : ℝ}
    (hCR_nn : 0 ≤ CR_abs)
    (hδ_pos : 0 < δ) (hδ_half : δ < 1 / 2)
    (hδ_ratio : ((1 + δ) / (1 - δ)) ^ (RZ.natDegree + m₀) < (p : ℝ) / (q : ℝ))
    (hCQ_err : ∀ x : ℝ, 1 ≤ x → |QR.eval x - (D : ℝ) * x ^ m₀| ≤ CQ * x ^ (m₀ - 1))
    (hCR_abs : ∀ x : ℝ, 1 ≤ x → |RR.eval x| ≤ CR_abs * x ^ ((d - 1) * m₀ - 1))
    (hCR1_err : 1 ≤ RZ.natDegree →
      ∀ x : ℝ, 1 ≤ x → |RR.eval x - RR.leadingCoeff * x ^ RZ.natDegree| ≤ CR1 * x ^ (RZ.natDegree - 1))
    (hm_linear : ∀ {n m : ℕ}, q ^ d * blockProd m k = p ^ d * blockProd n k → n < m ∧ m ≤ p * (n + k)) :
    ∃ N₀ : ℕ, ∀ n m : ℕ, q ^ d * blockProd m k = p ^ d * blockProd n k → n ≤ N₀ := by
  let M_lin : ℝ := ((p * (k + 1) : ℕ) : ℝ)
  let c_rhs : ℝ := ((p : ℝ) ^ d + (q : ℝ) ^ d * M_lin ^ ((d - 1) * m₀ - 1)) * CR_abs
  let c_lhs : ℝ := ((p : ℝ) * (D : ℝ) / 2) ^ (d - 1)
  have hc_lhs_pos : 0 < c_lhs := by
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr (by omega)
    have hD_pos_R : (0 : ℝ) < (D : ℝ) := Nat.cast_pos.mpr (by omega)
    exact pow_pos (by positivity) _
  let N1 : ℕ := Nat.ceil (CQ / (δ * (D : ℝ))) + 2
  let N2 : ℕ := Nat.ceil (c_rhs / c_lhs) + 2
  let N3 : ℕ := Nat.ceil (CR1 / (δ * |RR.leadingCoeff|)) + 2
  refine ⟨max N1 (max N2 N3), ?_⟩
  intro n m heq
  by_contra hgt
  have hn_gt : max N1 (max N2 N3) < n := by omega
  have hn1_N : 1 ≤ n := by omega
  have hn1 : 1 ≤ (n : ℝ) := by exact_mod_cast hn1_N
  obtain ⟨hlt_nm, hm_le⟩ := hm_linear heq
  have hm1 : 1 ≤ (m : ℝ) := by exact_mod_cast (show 1 ≤ m by omega)
  have hm_le_lin : (m : ℝ) ≤ M_lin * (n : ℝ) := by
    have h1 : m ≤ p * (k + 1) * n := by
      have hk_le : k ≤ k * n := Nat.le_mul_of_pos_right k (by omega)
      have hnk : n + k ≤ (k + 1) * n := by nlinarith
      calc m ≤ p * (n + k) := hm_le
        _ ≤ p * ((k + 1) * n) := Nat.mul_le_mul_left p hnk
        _ = p * (k + 1) * n := by ring
    dsimp only [M_lin]
    rw [← Nat.cast_mul]
    exact_mod_cast h1
  have hQR_sand : ∀ x : ℝ, (N1 : ℝ) ≤ x →
      (1 - δ) * (D : ℝ) * x ^ m₀ ≤ QR.eval x ∧ QR.eval x ≤ (1 + δ) * (D : ℝ) * x ^ m₀ := by
    intro x hx
    have hx1 : 1 ≤ x := le_trans (by exact_mod_cast (show 1 ≤ N1 by dsimp [N1]; omega)) hx
    have herr := hCQ_err x hx1
    have hx_gt : CQ / (δ * (D : ℝ)) < x := by
      have h1 : CQ / (δ * (D : ℝ)) ≤ (Nat.ceil (CQ / (δ * (D : ℝ))) : ℝ) := Nat.le_ceil _
      have h2 : (Nat.ceil (CQ / (δ * (D : ℝ))) : ℝ) < (N1 : ℝ) := by
        dsimp only [N1]; push_cast; linarith
      linarith
    have hδD_pos : 0 < δ * (D : ℝ) := by positivity
    have hCQ_le : CQ ≤ δ * (D : ℝ) * x := by
      have := (div_lt_iff₀ hδD_pos).mp hx_gt; linarith
    have hpow_eq : x * x ^ (m₀ - 1) = x ^ m₀ := by
      rw [← pow_succ', Nat.sub_add_cancel hm₀]
    have herr2 : |QR.eval x - (D : ℝ) * x ^ m₀| ≤ δ * (D : ℝ) * x ^ m₀ := by
      calc |QR.eval x - (D : ℝ) * x ^ m₀| ≤ CQ * x ^ (m₀ - 1) := herr
        _ ≤ (δ * (D : ℝ) * x) * x ^ (m₀ - 1) :=
            mul_le_mul_of_nonneg_right hCQ_le (pow_nonneg (by linarith) _)
        _ = δ * (D : ℝ) * x ^ m₀ := by rw [mul_assoc, hpow_eq]
    rw [abs_le] at herr2
    exact ⟨by linarith, by linarith⟩
  have hn_N1 : (N1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast (show N1 ≤ n by omega)
  have hm_N1 : (N1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast (show N1 ≤ m by omega)
  obtain ⟨hQn_lo, hQn_hi⟩ := hQR_sand (n : ℝ) hn_N1
  obtain ⟨hQm_lo, hQm_hi⟩ := hQR_sand (m : ℝ) hm_N1
  have hZ_id : ((q : ℤ) * QZ.eval (m : ℤ)) ^ d - ((p : ℤ) * QZ.eval (n : ℤ)) ^ d =
      (p : ℤ) ^ d * RZ.eval (n : ℤ) - (q : ℤ) ^ d * RZ.eval (m : ℤ) := by
    have heqZ : (q : ℤ) ^ d * (blockProd m k : ℤ) = (p : ℤ) ^ d * (blockProd n k : ℤ) := by
      exact_mod_cast heq
    have hmulD : (q : ℤ) ^ d * ((D : ℤ) ^ d * (blockProd m k : ℤ)) =
        (p : ℤ) ^ d * ((D : ℤ) ^ d * (blockProd n k : ℤ)) := by linear_combination (D : ℤ) ^ d * heqZ
    rw [hD_id m, hD_id n] at hmulD
    rw [mul_pow, mul_pow]
    linarith
  have hfac_Z : ((q : ℤ) * QZ.eval (m : ℤ) - (p : ℤ) * QZ.eval (n : ℤ)) *
      (∑ j ∈ Finset.range d, ((q : ℤ) * QZ.eval (m : ℤ)) ^ j * ((p : ℤ) * QZ.eval (n : ℤ)) ^ (d - 1 - j)) =
      (p : ℤ) ^ d * RZ.eval (n : ℤ) - (q : ℤ) ^ d * RZ.eval (m : ℤ) := by
    have hgeom := geom_sum₂_mul ((q : ℤ) * QZ.eval (m : ℤ)) ((p : ℤ) * QZ.eval (n : ℤ)) d
    rw [mul_comm, hgeom]
    exact hZ_id
  have hQn_ge_half : (D : ℝ) / 2 * (n : ℝ) ^ m₀ ≤ QR.eval (n : ℝ) := by
    have h1 : (D : ℝ) / 2 * (n : ℝ) ^ m₀ ≤ (1 - δ) * (D : ℝ) * (n : ℝ) ^ m₀ := by
      have hDn : (0 : ℝ) ≤ (D : ℝ) * (n : ℝ) ^ m₀ := by positivity
      have hcoef : (1 / 2 : ℝ) ≤ 1 - δ := by linarith
      have := mul_le_mul_of_nonneg_right hcoef hDn
      linarith
    exact le_trans h1 hQn_lo
  have hQm_pos : 0 ≤ QR.eval (m : ℝ) := by
    have h1 : (0 : ℝ) ≤ (1 - δ) * (D : ℝ) * (m : ℝ) ^ m₀ := by
      have h1md : 0 ≤ 1 - δ := by linarith
      positivity
    exact le_trans h1 hQm_lo
  have hsum_ge : c_lhs * (n : ℝ) ^ ((d - 1) * m₀) ≤
      ∑ j ∈ Finset.range d, ((q : ℝ) * QR.eval (m : ℝ)) ^ j * ((p : ℝ) * QR.eval (n : ℝ)) ^ (d - 1 - j) := by
    have h0_mem : 0 ∈ Finset.range d := Finset.mem_range.mpr (by omega)
    have hterm_nn : ∀ j ∈ Finset.range d,
        0 ≤ ((q : ℝ) * QR.eval (m : ℝ)) ^ j * ((p : ℝ) * QR.eval (n : ℝ)) ^ (d - 1 - j) := by
      intro j _
      have hQn_nn : 0 ≤ QR.eval (n : ℝ) := le_trans (by positivity) hQn_ge_half
      exact mul_nonneg (pow_nonneg (mul_nonneg (Nat.cast_nonneg q) hQm_pos) j)
        (pow_nonneg (mul_nonneg (Nat.cast_nonneg p) hQn_nn) _)
    have h0_le := Finset.single_le_sum hterm_nn h0_mem
    simp only [pow_zero, one_mul, Nat.sub_zero] at h0_le
    have hbase_le : (p : ℝ) * (D : ℝ) / 2 * (n : ℝ) ^ m₀ ≤ (p : ℝ) * QR.eval (n : ℝ) := by
      have h1 := mul_le_mul_of_nonneg_left hQn_ge_half (Nat.cast_nonneg (α := ℝ) p)
      linarith
    calc c_lhs * (n : ℝ) ^ ((d - 1) * m₀)
        = ((p : ℝ) * (D : ℝ) / 2 * (n : ℝ) ^ m₀) ^ (d - 1) := by
            dsimp only [c_lhs]; rw [mul_pow, ← pow_mul, mul_comm m₀ (d - 1)]
      _ ≤ ((p : ℝ) * QR.eval (n : ℝ)) ^ (d - 1) :=
            pow_le_pow_left₀ (by positivity) hbase_le (d - 1)
      _ ≤ _ := h0_le
  have hrhs_le : |(p : ℝ) ^ d * RR.eval (n : ℝ) - (q : ℝ) ^ d * RR.eval (m : ℝ)| ≤
      c_rhs * (n : ℝ) ^ ((d - 1) * m₀ - 1) := by
    have hRn := hCR_abs (n : ℝ) hn1
    have hRm := hCR_abs (m : ℝ) hm1
    have hpd_nn : (0 : ℝ) ≤ (p : ℝ) ^ d := pow_nonneg (Nat.cast_nonneg p) d
    have hqd_nn : (0 : ℝ) ≤ (q : ℝ) ^ d := pow_nonneg (Nat.cast_nonneg q) d
    have hm_pow : (m : ℝ) ^ ((d - 1) * m₀ - 1) ≤ M_lin ^ ((d - 1) * m₀ - 1) * (n : ℝ) ^ ((d - 1) * m₀ - 1) := by
      rw [← mul_pow]; exact pow_le_pow_left₀ (by positivity) hm_le_lin _
    calc |(p : ℝ) ^ d * RR.eval (n : ℝ) - (q : ℝ) ^ d * RR.eval (m : ℝ)|
        ≤ |(p : ℝ) ^ d * RR.eval (n : ℝ)| + |(q : ℝ) ^ d * RR.eval (m : ℝ)| := abs_sub _ _
      _ = (p : ℝ) ^ d * |RR.eval (n : ℝ)| + (q : ℝ) ^ d * |RR.eval (m : ℝ)| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hpd_nn, abs_of_nonneg hqd_nn]
      _ ≤ (p : ℝ) ^ d * (CR_abs * (n : ℝ) ^ ((d - 1) * m₀ - 1)) +
          (q : ℝ) ^ d * (CR_abs * (m : ℝ) ^ ((d - 1) * m₀ - 1)) :=
          add_le_add (mul_le_mul_of_nonneg_left hRn hpd_nn)
            (mul_le_mul_of_nonneg_left hRm hqd_nn)
      _ ≤ (p : ℝ) ^ d * (CR_abs * (n : ℝ) ^ ((d - 1) * m₀ - 1)) +
          (q : ℝ) ^ d * (CR_abs * (M_lin ^ ((d - 1) * m₀ - 1) * (n : ℝ) ^ ((d - 1) * m₀ - 1))) :=
          add_le_add le_rfl (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hm_pow hCR_nn) hqd_nn)
      _ = c_rhs * (n : ℝ) ^ ((d - 1) * m₀ - 1) := by dsimp only [c_rhs]; ring
  have hQ_eq_Z : (q : ℤ) * QZ.eval (m : ℤ) = (p : ℤ) * QZ.eval (n : ℤ) := by
    by_contra hne
    have hdiff_ge1 : (1 : ℝ) ≤ |((q : ℤ) * QZ.eval (m : ℤ) - (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| := by
      have h1 : (1 : ℤ) ≤ |(q : ℤ) * QZ.eval (m : ℤ) - (p : ℤ) * QZ.eval (n : ℤ)| :=
        Int.one_le_abs (sub_ne_zero.mpr hne)
      exact_mod_cast h1
    have hfac_R : ((q : ℝ) * QR.eval (m : ℝ) - (p : ℝ) * QR.eval (n : ℝ)) *
        (∑ j ∈ Finset.range d, ((q : ℝ) * QR.eval (m : ℝ)) ^ j * ((p : ℝ) * QR.eval (n : ℝ)) ^ (d - 1 - j)) =
        (p : ℝ) ^ d * RR.eval (n : ℝ) - (q : ℝ) ^ d * RR.eval (m : ℝ) := by
      have h := congrArg (Int.cast : ℤ → ℝ) hfac_Z
      push_cast at h
      simpa [hQR_eval, hRR_eval] using h
    have hprod_ge : c_lhs * (n : ℝ) ^ ((d - 1) * m₀) ≤
        |(p : ℝ) ^ d * RR.eval (n : ℝ) - (q : ℝ) ^ d * RR.eval (m : ℝ)| := by
      rw [← hfac_R, abs_mul]
      have hdiff_eq : |((q : ℤ) * QZ.eval (m : ℤ) - (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| =
          |(q : ℝ) * QR.eval (m : ℝ) - (p : ℝ) * QR.eval (n : ℝ)| := by
        push_cast; simp [hQR_eval]
      rw [hdiff_eq] at hdiff_ge1
      have hsum_nn : 0 ≤ ∑ j ∈ Finset.range d,
          ((q : ℝ) * QR.eval (m : ℝ)) ^ j * ((p : ℝ) * QR.eval (n : ℝ)) ^ (d - 1 - j) :=
        le_trans (by positivity) hsum_ge
      rw [abs_of_nonneg hsum_nn]
      calc c_lhs * (n : ℝ) ^ ((d - 1) * m₀)
          = 1 * (c_lhs * (n : ℝ) ^ ((d - 1) * m₀)) := (one_mul _).symm
        _ ≤ |(q : ℝ) * QR.eval (m : ℝ) - (p : ℝ) * QR.eval (n : ℝ)| * _ :=
            mul_le_mul hdiff_ge1 hsum_ge (by positivity) (abs_nonneg _)
    have hpow_step : (n : ℝ) * (n : ℝ) ^ ((d - 1) * m₀ - 1) = (n : ℝ) ^ ((d - 1) * m₀) := by
      rw [← pow_succ', Nat.sub_add_cancel (Nat.mul_pos (by omega : 0 < d - 1) hm₀)]
    have hn_N2 : c_rhs / c_lhs < (n : ℝ) := by
      have h1 : c_rhs / c_lhs ≤ (Nat.ceil (c_rhs / c_lhs) : ℝ) := Nat.le_ceil _
      have h2 : (Nat.ceil (c_rhs / c_lhs) : ℝ) < (N2 : ℝ) := by dsimp [N2]; push_cast; linarith
      have h3 : (N2 : ℝ) ≤ (n : ℝ) := by exact_mod_cast (show N2 ≤ n by omega)
      linarith
    have hcrhs_lt : c_rhs < c_lhs * (n : ℝ) := by
      have := (div_lt_iff₀ hc_lhs_pos).mp hn_N2; linarith
    have hcontra : c_rhs * (n : ℝ) ^ ((d - 1) * m₀ - 1) < c_lhs * (n : ℝ) ^ ((d - 1) * m₀) := by
      rw [← hpow_step, ← mul_assoc]
      exact mul_lt_mul_of_pos_right hcrhs_lt (pow_pos (by linarith) _)
    linarith
  have hR_eq_Z : (p : ℤ) ^ d * RZ.eval (n : ℤ) = (q : ℤ) ^ d * RZ.eval (m : ℤ) := by
    rw [hQ_eq_Z, sub_self, zero_mul] at hfac_Z
    linarith
  by_cases hr0 : RZ.natDegree = 0
  · have hconst := Polynomial.eq_C_of_natDegree_eq_zero hr0
    have hc_ne : RZ.coeff 0 ≠ 0 := by
      intro hc0; apply hRZ_ne; rw [hconst, hc0, map_zero]
    rw [hconst, Polynomial.eval_C, Polynomial.eval_C] at hR_eq_Z
    have hpow_eq : (p : ℤ) ^ d = (q : ℤ) ^ d := mul_right_cancel₀ hc_ne hR_eq_Z
    have hpow_N : p ^ d = q ^ d := by exact_mod_cast hpow_eq
    have hlt_pow : q ^ d < p ^ d := Nat.pow_lt_pow_left hqp (by omega)
    omega
  · have hr1 : 1 ≤ RZ.natDegree := by omega
    have hRR_sand : ∀ x : ℝ, (N3 : ℝ) ≤ x →
        (1 - δ) * |RR.leadingCoeff| * x ^ RZ.natDegree ≤ |RR.eval x| ∧
        |RR.eval x| ≤ (1 + δ) * |RR.leadingCoeff| * x ^ RZ.natDegree := by
      intro x hx
      have hx1 : 1 ≤ x := le_trans (by exact_mod_cast (show 1 ≤ N3 by dsimp [N3]; omega)) hx
      have hx_gt : CR1 / (δ * |RR.leadingCoeff|) < x := by
        have h1 : CR1 / (δ * |RR.leadingCoeff|) ≤ (Nat.ceil (CR1 / (δ * |RR.leadingCoeff|)) : ℝ) := Nat.le_ceil _
        have h2 : (Nat.ceil (CR1 / (δ * |RR.leadingCoeff|)) : ℝ) < (N3 : ℝ) := by dsimp [N3]; push_cast; linarith
        linarith
      exact poly_abs_eval_leading_sandwich hr1 hδ_pos hRR_lc_ne (hCR1_err hr1 x hx1) hx1 hx_gt
    have hn_N3 : (N3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast (show N3 ≤ n by omega)
    have hm_N3 : (N3 : ℝ) ≤ (m : ℝ) := by exact_mod_cast (show N3 ≤ m by omega)
    obtain ⟨hRn_lo, _⟩ := hRR_sand (n : ℝ) hn_N3
    obtain ⟨_, hRm_hi⟩ := hRR_sand (m : ℝ) hm_N3
    have hQ_eq_R : (q : ℝ) * QR.eval (m : ℝ) = (p : ℝ) * QR.eval (n : ℝ) := by
      have h := congrArg (Int.cast : ℤ → ℝ) hQ_eq_Z
      push_cast at h; simpa [hQR_eval] using h
    have hR_eq_R : (p : ℝ) ^ d * |RR.eval (n : ℝ)| = (q : ℝ) ^ d * |RR.eval (m : ℝ)| := by
      have h := congrArg (fun z : ℤ => |(z : ℝ)|) hR_eq_Z
      push_cast at h
      have hp_abs : |(p : ℝ) ^ d| = (p : ℝ) ^ d := abs_of_nonneg (pow_nonneg (Nat.cast_nonneg p) d)
      have hq_abs : |(q : ℝ) ^ d| = (q : ℝ) ^ d := abs_of_nonneg (pow_nonneg (Nat.cast_nonneg q) d)
      rw [abs_mul, abs_mul, hp_abs, hq_abs] at h
      simpa [hRR_eval] using h
    exact runge_ratio_contradiction
      (lt_of_lt_of_le hRZ_deg_lt (Nat.mul_le_mul_right m₀ (by omega))) hq hqp
      hδ_pos hδ_half hδ_ratio
      (Nat.cast_pos.mpr (by omega)) (abs_pos.mpr hRR_lc_ne)
      (Nat.cast_pos.mpr (by omega)) (Nat.cast_nonneg m)
      hQn_hi hQm_lo hRn_lo hRm_hi hQ_eq_R hR_eq_R

/-- **Theorem 14.11 (100% Unconditional — General `d`-th Root Runge Effective Finiteness for
Erdős #677 Ratio Curves, ZERO `tow_6`, ZERO ATG Conjectures!)**:
For EVERY `k ≥ 2`, EVERY `d ≥ 2` dividing `k`, and EVERY `p > q ≥ 1`, the integer Erdős #677
ratio curve `q^d · blockProd m k = p^d · blockProd n k` has ONLY FINITELY MANY solutions
`(n, m) ∈ ℕ × ℕ` (`Set.Finite`) with an explicit effective bound!

Covers an infinite family of genuine Erdős #677 defect-ratio curves:
`k = 9 (1, 8)`, `k = 10 (1,4), (1,9), (1,36), (4,9)`, `k = 14`, `k = 15`, `k = 16`, `k = 18`, `k = 20`, ... -/
theorem runge_dth_power_ratio_effective_finite {k d q p : ℕ} (hk : 2 ≤ k) (hd : 2 ≤ d)
    (hdk : d ∣ k) (hq : 1 ≤ q) (hqp : q < p) :
    Set.Finite {pair : ℕ × ℕ | q ^ d * blockProd pair.2 k = p ^ d * blockProd pair.1 k} := by
  rcases hdk with ⟨m₀, hk_eq⟩
  have hm₀ : 1 ≤ m₀ := by
    by_contra h0; have hm0 : m₀ = 0 := by omega
    rw [hm0, mul_zero] at hk_eq; omega
  have hfQ_mon : (risingBlockPoly ℚ k).Monic := by
    unfold risingBlockPoly
    exact Polynomial.monic_prod_of_monic _ _ fun i _ => Polynomial.monic_X_add_C _
  have hfQ_deg : (risingBlockPoly ℚ k).natDegree = d * m₀ := by
    rw [← hk_eq]
    unfold risingBlockPoly
    rw [Polynomial.natDegree_prod _ _ (fun i _ => (Polynomial.monic_X_add_C _).ne_zero)]
    rw [Finset.sum_congr rfl fun i _ => Polynomial.natDegree_X_add_C _]
    simp
  obtain ⟨Q, R, hQ_mon, hQ_deg, hF_eq, hR_deg_or⟩ :=
    monic_poly_exact_dth_root_decomp hd hm₀ hfQ_mon hfQ_deg
  have hR_ne : R ≠ 0 := blockPolyQ_dth_root_remainder_ne_zero hk hd Q R hF_eq
  have hR_deg_lt : R.natDegree < (d - 1) * m₀ := hR_deg_or.resolve_left hR_ne
  obtain ⟨D, QZ, hD_pos, hQZ_map⟩ := exists_int_poly_mul_den Q
  let fZ : Polynomial ℤ := risingBlockPoly ℤ k
  let RZ : Polynomial ℤ := Polynomial.C ((D : ℤ) ^ d) * fZ - QZ ^ d
  have hfZ_map : fZ.map (Int.castRingHom ℚ) = risingBlockPoly ℚ k := by
    unfold fZ risingBlockPoly
    rw [Polynomial.map_prod]
    refine Finset.prod_congr rfl fun i _ => by simp
  have hRZ_map : RZ.map (Int.castRingHom ℚ) = Polynomial.C ((D : ℚ) ^ d) * R := by
    dsimp only [RZ]
    rw [Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, hfZ_map,
      hQZ_map, mul_pow, ← map_pow, hF_eq]
    simp only [Int.coe_castRingHom, Int.cast_pow, Int.cast_natCast]
    ring
  have hDd_ne : ((D : ℚ) ^ d) ≠ 0 := pow_ne_zero d (Nat.cast_ne_zero.mpr (by omega))
  have hD_ne : (D : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hQZ_deg : QZ.natDegree = m₀ := by
    have h1 := congrArg Polynomial.natDegree hQZ_map
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective,
        Polynomial.natDegree_C_mul hD_ne, hQ_deg] at h1
    exact h1
  have hQZ_lc : QZ.leadingCoeff = (D : ℤ) := by
    have h1 := congrArg Polynomial.leadingCoeff hQZ_map
    rw [Polynomial.leadingCoeff_map_of_injective Int.cast_injective, Int.coe_castRingHom,
        Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C, hQ_mon.leadingCoeff, mul_one] at h1
    dsimp only at h1
    exact_mod_cast h1
  have hRZ_ne : RZ ≠ 0 := by
    intro h0
    rw [h0, Polynomial.map_zero] at hRZ_map
    have h1 : R = 0 := (mul_eq_zero.mp hRZ_map.symm).resolve_left (Polynomial.C_ne_zero.mpr hDd_ne)
    exact hR_ne h1
  have hRZ_deg : RZ.natDegree = R.natDegree := by
    have h1 := congrArg Polynomial.natDegree hRZ_map
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective,
        Polynomial.natDegree_C_mul hDd_ne] at h1
    exact h1
  have hRZ_deg_lt : RZ.natDegree < (d - 1) * m₀ := by rw [hRZ_deg]; exact hR_deg_lt
  set QR : Polynomial ℝ := QZ.map (Int.castRingHom ℝ)
  set RR : Polynomial ℝ := RZ.map (Int.castRingHom ℝ)
  have hQR_deg : QR.natDegree = m₀ := by
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective, hQZ_deg]
  have hQR_lc : QR.leadingCoeff = (D : ℝ) := by
    rw [Polynomial.leadingCoeff_map_of_injective Int.cast_injective, hQZ_lc]; simp
  have hRR_deg : RR.natDegree = RZ.natDegree :=
    Polynomial.natDegree_map_eq_of_injective Int.cast_injective RZ
  have hRR_lc_ne : RR.leadingCoeff ≠ 0 := by
    rw [Polynomial.leadingCoeff_map_of_injective Int.cast_injective, Int.coe_castRingHom]
    exact Int.cast_ne_zero.mpr (Polynomial.leadingCoeff_ne_zero.mpr hRZ_ne)
  obtain ⟨CQ, _, hCQ_err⟩ := poly_leading_error_R QR (by rw [hQR_deg]; exact hm₀)
  rw [hQR_deg, hQR_lc] at hCQ_err
  obtain ⟨CR_abs, hCR_nn, hCR_abs⟩ := poly_abs_eval_le_const_pow RR (s := (d - 1) * m₀ - 1)
    (by rw [hRR_deg]; omega)
  have hdk_le : d ≤ k := by rw [hk_eq]; exact Nat.le_mul_of_pos_right d (by omega)
  have hm_linear : ∀ {n m : ℕ}, q ^ d * blockProd m k = p ^ d * blockProd n k →
      n < m ∧ m ≤ p * (n + k) :=
    fun heq => runge_linear_bound hk hd hdk_le hq hqp heq
  obtain ⟨δ, hδ_pos, hδ_half, hδ_ratio⟩ := runge_delta_exists (RZ.natDegree + m₀) hq hqp
  have hCR_lead : ∃ CR1 : ℝ, 0 ≤ CR1 ∧ (1 ≤ RZ.natDegree →
      ∀ x : ℝ, 1 ≤ x → |RR.eval x - RR.leadingCoeff * x ^ RZ.natDegree| ≤ CR1 * x ^ (RZ.natDegree - 1)) := by
    by_cases hr1 : 1 ≤ RZ.natDegree
    · obtain ⟨C, hCnn, hC⟩ := poly_leading_error_R RR (by rw [hRR_deg]; exact hr1)
      rw [hRR_deg] at hC
      exact ⟨C, hCnn, fun _ => hC⟩
    · exact ⟨0, le_rfl, fun h => absurd h hr1⟩
  obtain ⟨CR1, _, hCR1_err⟩ := hCR_lead
  have hD_id : ∀ x : ℕ, (D : ℤ) ^ d * (blockProd x k : ℤ) = (QZ.eval (x : ℤ)) ^ d + RZ.eval (x : ℤ) := by
    intro x
    have h1 := congrArg (fun poly => poly.eval (x : ℤ)) (show RZ = Polynomial.C ((D : ℤ) ^ d) * fZ - QZ ^ d from rfl)
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
      fZ, risingBlockPoly_eval_eq_blockProd] at h1
    linarith
  obtain ⟨N₀, hN₀⟩ := runge_solution_n_bound hd hm₀ hq hqp hD_pos hRZ_ne hRZ_deg_lt hRR_lc_ne
    (fun x => eval_map_int_real QZ x) (fun x => eval_map_int_real RZ x) hD_id
    hCR_nn hδ_pos hδ_half hδ_ratio hCQ_err hCR_abs hCR1_err hm_linear
  refine ((Finset.range (N₀ + 1) ×ˢ Finset.range (p * (N₀ + k) + 1) : Finset (ℕ × ℕ)).finite_toSet).subset ?_
  intro ⟨n, m⟩ hmem
  have hn_le := hN₀ n m hmem
  have hm_le := (hm_linear hmem).2
  simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Finset.mem_range]
  exact ⟨by omega, by nlinarith⟩

private def k9Q9 (x : ℕ) : ℕ :=
  x ^ 3 + 15 * x ^ 2 + 65 * x + 75

private def k9R9 (x : ℕ) : ℕ :=
  27 * x ^ 5 + 675 * x ^ 4 + 6570 * x ^ 3 + 31050 * x ^ 2 + 70299 * x + 58995

/-- **Theorem 14.12 (100% Unconditional — Complete Zero-Solution Elimination of the `k = 9`,
`(A, B) = (1, 8)` Erdős #677 Ratio Curve via Exact Integer Cubic Runge Decomposition)**:
For **EVERY** `n, m : ℕ` (even overlapping!), `blockProd m 9 ≠ 8 * blockProd n 9`!
Powered by the exact integer identity
`f_9(x) = (x³ + 15 x² + 65 x + 75)³ - (27 x⁵ + 675 x⁴ + 6570 x³ + 31050 x² + 70299 x + 58995)`. -/
theorem erdos677_k9_ratio_1_8_no_solutions (n m : ℕ) :
    blockProd m 9 ≠ 8 * blockProd n 9 := by
  have hP9 : ∀ x : ℕ, blockProd x 9 =
      (x + 1) * (x + 2) * (x + 3) * (x + 4) * (x + 5) * (x + 6) * (x + 7) * (x + 8) * (x + 9) := by
    intro x
    rw [blockProd_eq_range]
    simp only [Finset.prod_range_succ, Finset.prod_range_zero, one_mul]
  have hf9 : ∀ x : ℕ, blockProd x 9 + k9R9 x = k9Q9 x ^ 3 := by
    intro x
    rw [hP9 x]
    unfold k9Q9 k9R9
    ring
  intro heq
  -- Small range `n < 17` checked directly via exact monotonicity & a single arithmetic `decide`
  have hn_ge17 : 17 ≤ n := by
    by_contra hlt
    have hlt17 : n < 17 := by omega
    have hm_lt : m < 31 := by
      have hm_pow : (m + 1) ^ 9 ≤ blockProd m 9 := by
        rw [blockProd_eq_range]
        calc
          (m + 1) ^ 9 = ∏ _i ∈ Finset.range 9, (m + 1) := by simp
          _ ≤ ∏ i ∈ Finset.range 9, (m + 1 + i) := Finset.prod_le_prod fun _ _ => by omega
      have hn_pow : blockProd n 9 ≤ (n + 9) ^ 9 := by
        rw [blockProd_eq_range]
        calc
          ∏ i ∈ Finset.range 9, (n + 1 + i) ≤ ∏ _i ∈ Finset.range 9, (n + 9) :=
            Finset.prod_le_prod fun i hi => by have := Finset.mem_range.mp hi; omega
          _ = (n + 9) ^ 9 := by simp
      have h1 : (m + 1) ^ 9 ≤ 8 * 25 ^ 9 := by
        have h2 : (n + 9) ^ 9 ≤ 25 ^ 9 := Nat.pow_le_pow_left (by omega) 9
        calc (m + 1) ^ 9 ≤ blockProd m 9 := hm_pow
          _ = 8 * blockProd n 9 := heq
          _ ≤ 8 * (n + 9) ^ 9 := Nat.mul_le_mul_left 8 hn_pow
          _ ≤ 8 * 25 ^ 9 := Nat.mul_le_mul_left 8 h2
      by_contra hge
      have h32 : 32 ^ 9 ≤ (m + 1) ^ 9 := Nat.pow_le_pow_left (by omega) 9
      have hbad : ¬ (32 ^ 9 ≤ 8 * 25 ^ 9) := by decide
      exact hbad (le_trans h32 h1)
    have hsmall : ∀ a < 17, ∀ b < 31,
        (b + 1) * (b + 2) * (b + 3) * (b + 4) * (b + 5) * (b + 6) * (b + 7) * (b + 8) * (b + 9) ≠
        8 * ((a + 1) * (a + 2) * (a + 3) * (a + 4) * (a + 5) * (a + 6) * (a + 7) * (a + 8) * (a + 9)) := by
      decide
    rw [hP9 m, hP9 n] at heq
    exact hsmall n hlt17 m hm_lt heq
  -- For `n ≥ 17`: show all three trichotomy cases on `k9Q9 m` vs `2 * k9Q9 n` fail!
  have hfn := hf9 n
  have hfm := hf9 m
  have hcub : k9Q9 m ^ 3 + 8 * k9R9 n = (2 * k9Q9 n) ^ 3 + k9R9 m := by
    have h1 : 8 * (blockProd n 9 + k9R9 n) = 8 * k9Q9 n ^ 3 := congrArg (8 * ·) hfn
    rw [mul_add, ← heq] at h1
    have h2 : (2 * k9Q9 n) ^ 3 = 8 * k9Q9 n ^ 3 := by ring
    linarith
  -- For `n ≥ 17`, `8 * k9R9 n + 6 * k9Q9 n < 12 * k9Q9 n ^ 2 + 1`
  have hgap_lo : 8 * k9R9 n + 6 * k9Q9 n < 12 * k9Q9 n ^ 2 + 1 := by
    obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn_ge17
    have hsum : 12 * k9Q9 (17 + t) ^ 2 + 1 =
        (8 * k9R9 (17 + t) + 6 * k9Q9 (17 + t)) +
        (12 * t ^ 6 + 1368 * t ^ 5 + 63120 * t ^ 4 + 1490394 * t ^ 3 +
          18565284 * t ^ 2 + 109982580 * t + 207105625) := by
      unfold k9Q9 k9R9; ring
    rw [hsum]
    exact Nat.lt_add_of_pos_right (Nat.add_pos_right _ (by decide))
  rcases lt_trichotomy (k9Q9 m) (2 * k9Q9 n) with hlt | heqQ | hgt
  · -- Case 1: `k9Q9 m ≤ 2 * k9Q9 n - 1` ⟹ `(2*k9Q9 n)^3 - k9Q9 m^3 ≥ 12*k9Q9 n^2 - 6*k9Q9 n + 1 > 8*k9R9 n`
    have hQpos : 1 ≤ k9Q9 n := by unfold k9Q9; omega
    have hle1 : k9Q9 m + 1 ≤ 2 * k9Q9 n := by omega
    have hle2 : k9Q9 m ^ 3 ≤ (2 * k9Q9 n - 1) ^ 3 := Nat.pow_le_pow_left (by omega) 3
    have hid : (2 * k9Q9 n - 1) ^ 3 + (12 * k9Q9 n ^ 2 + 1) = (2 * k9Q9 n) ^ 3 + 6 * k9Q9 n := by
      zify [show 1 ≤ 2 * k9Q9 n by omega]
      ring
    linarith
  · -- Case 2: `k9Q9 m = 2 * k9Q9 n` ⟹ `8 * k9R9 n = k9R9 m`, impossible since `2 * m ≤ 3 * n + 5`!
    have hR_eq : 8 * k9R9 n = k9R9 m := by rw [heqQ] at hcub; linarith
    have hm_bound : 2 * m ≤ 3 * n + 5 := by
      by_contra hgt_m
      have hm_ge : 3 * n + 6 ≤ 2 * m := by omega
      have h8Q : 8 * k9Q9 m = 16 * k9Q9 n := by omega
      have hlow : (2 * m) ^ 3 + 30 * (2 * m) ^ 2 + 260 * (2 * m) + 600 = 8 * k9Q9 m := by
        unfold k9Q9; ring
      have hge_eval : (3 * n + 6) ^ 3 + 30 * (3 * n + 6) ^ 2 + 260 * (3 * n + 6) + 600 ≤ 8 * k9Q9 m := by
        rw [← hlow]; gcongr
      have hstrict : 16 * k9Q9 n < (3 * n + 6) ^ 3 + 30 * (3 * n + 6) ^ 2 + 260 * (3 * n + 6) + 600 := by
        have hsum : (3 * n + 6) ^ 3 + 30 * (3 * n + 6) ^ 2 + 260 * (3 * n + 6) + 600 =
            16 * k9Q9 n + (11 * n ^ 3 + 192 * n ^ 2 + 1144 * n + 2256) := by
          unfold k9Q9; ring
        rw [hsum]
        exact Nat.lt_add_of_pos_right (Nat.add_pos_right _ (by decide))
      linarith
    have hR_lt : 32 * k9R9 m < 256 * k9R9 n := by
      have h32 : 32 * k9R9 m = 27 * (2 * m) ^ 5 + 1350 * (2 * m) ^ 4 + 26280 * (2 * m) ^ 3 +
          248400 * (2 * m) ^ 2 + 1124784 * (2 * m) + 1887840 := by unfold k9R9; ring
      have hle_R : 32 * k9R9 m ≤ 27 * (3 * n + 5) ^ 5 + 1350 * (3 * n + 5) ^ 4 +
          26280 * (3 * n + 5) ^ 3 + 248400 * (3 * n + 5) ^ 2 + 1124784 * (3 * n + 5) + 1887840 := by
        rw [h32]; gcongr
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn_ge17
      have hstrict :
          27 * (3 * (17 + t) + 5) ^ 5 + 1350 * (3 * (17 + t) + 5) ^ 4 +
          26280 * (3 * (17 + t) + 5) ^ 3 + 248400 * (3 * (17 + t) + 5) ^ 2 +
          1124784 * (3 * (17 + t) + 5) + 1887840 < 256 * k9R9 (17 + t) := by
        have hsum : 256 * k9R9 (17 + t) =
            (27 * (3 * (17 + t) + 5) ^ 5 + 1350 * (3 * (17 + t) + 5) ^ 4 +
              26280 * (3 * (17 + t) + 5) ^ 3 + 248400 * (3 * (17 + t) + 5) ^ 2 +
              1124784 * (3 * (17 + t) + 5) + 1887840) +
            (351 * t ^ 5 + 38610 * t ^ 4 + 1672200 * t ^ 3 +
              35616240 * t ^ 2 + 372318192 * t + 1522626336) := by
          unfold k9R9; ring
        rw [hsum]
        exact Nat.lt_add_of_pos_right (Nat.add_pos_right _ (by decide))
      exact lt_of_le_of_lt hle_R hstrict
    linarith
  · -- Case 3: `k9Q9 m ≥ 2 * k9Q9 n + 1` ⟹ `k9R9 m ≥ 12*k9Q9 n^2 + 6*k9Q9 n + 1 + 8*k9R9 n`,
    -- contradicted by `3 * m ≤ 4 * n + 33` (from `8 * 3^9 < 4^9`) for all `n ≥ 17`!
    have hge1 : 2 * k9Q9 n + 1 ≤ k9Q9 m := by omega
    have hRm_ge : 12 * k9Q9 n ^ 2 + 6 * k9Q9 n + 1 + 8 * k9R9 n ≤ k9R9 m := by
      have hpow : (2 * k9Q9 n + 1) ^ 3 ≤ k9Q9 m ^ 3 := Nat.pow_le_pow_left hge1 3
      have hexp : (2 * k9Q9 n + 1) ^ 3 = (2 * k9Q9 n) ^ 3 + (12 * k9Q9 n ^ 2 + 6 * k9Q9 n + 1) := by ring
      linarith
    have hm_tight : 3 * m ≤ 4 * n + 33 := by
      by_contra hgt_m
      have hlin : 4 * (n + 9) ≤ 3 * (m + 1) := by omega
      have h1 : (m + 1) ^ 9 ≤ blockProd m 9 := by
        rw [blockProd_eq_range]
        calc
          (m + 1) ^ 9 = ∏ _i ∈ Finset.range 9, (m + 1) := by simp
          _ ≤ ∏ i ∈ Finset.range 9, (m + 1 + i) := Finset.prod_le_prod fun _ _ => by omega
      have h2 : blockProd n 9 ≤ (n + 9) ^ 9 := by
        rw [blockProd_eq_range]
        calc
          ∏ i ∈ Finset.range 9, (n + 1 + i) ≤ ∏ _i ∈ Finset.range 9, (n + 9) :=
            Finset.prod_le_prod fun i hi => by have := Finset.mem_range.mp hi; omega
          _ = (n + 9) ^ 9 := by simp
      have hpow_cmp : 4 ^ 9 * (n + 9) ^ 9 ≤ 3 ^ 9 * (m + 1) ^ 9 := by
        rw [← mul_pow, ← mul_pow]; exact Nat.pow_le_pow_left hlin 9
      have hconst : 8 * 3 ^ 9 < 4 ^ 9 := by decide
      have hpos_n : 0 < (n + 9) ^ 9 := pow_pos (by omega) 9
      have hmul_lt : (8 * 3 ^ 9) * (n + 9) ^ 9 < 4 ^ 9 * (n + 9) ^ 9 :=
        Nat.mul_lt_mul_of_pos_right hconst hpos_n
      have hstrict : 3 ^ 9 * (8 * (n + 9) ^ 9) < 3 ^ 9 * (m + 1) ^ 9 := by
        calc 3 ^ 9 * (8 * (n + 9) ^ 9) = (8 * 3 ^ 9) * (n + 9) ^ 9 := by ring
          _ < 4 ^ 9 * (n + 9) ^ 9 := hmul_lt
          _ ≤ 3 ^ 9 * (m + 1) ^ 9 := hpow_cmp
      have hfinal : 8 * (n + 9) ^ 9 < (m + 1) ^ 9 := Nat.lt_of_mul_lt_mul_left hstrict
      have hle_eq : (m + 1) ^ 9 ≤ 8 * (n + 9) ^ 9 := by
        calc (m + 1) ^ 9 ≤ blockProd m 9 := h1
          _ = 8 * blockProd n 9 := heq
          _ ≤ 8 * (n + 9) ^ 9 := Nat.mul_le_mul_left 8 h2
      omega
    have hR_lt : 243 * k9R9 m < 243 * (12 * k9Q9 n ^ 2 + 6 * k9Q9 n + 1 + 8 * k9R9 n) := by
      have h243 : 243 * k9R9 m = 27 * (3 * m) ^ 5 + 2025 * (3 * m) ^ 4 + 59130 * (3 * m) ^ 3 +
          838350 * (3 * m) ^ 2 + 5694219 * (3 * m) + 14335785 := by unfold k9R9; ring
      have hle_R : 243 * k9R9 m ≤ 27 * (4 * n + 33) ^ 5 + 2025 * (4 * n + 33) ^ 4 +
          59130 * (4 * n + 33) ^ 3 + 838350 * (4 * n + 33) ^ 2 +
          5694219 * (4 * n + 33) + 14335785 := by
        rw [h243]; gcongr
      obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn_ge17
      have hstrict :
          27 * (4 * (17 + t) + 33) ^ 5 + 2025 * (4 * (17 + t) + 33) ^ 4 +
          59130 * (4 * (17 + t) + 33) ^ 3 + 838350 * (4 * (17 + t) + 33) ^ 2 +
          5694219 * (4 * (17 + t) + 33) + 14335785 <
          243 * (12 * k9Q9 (17 + t) ^ 2 + 6 * k9Q9 (17 + t) + 1 + 8 * k9R9 (17 + t)) := by
        have hsum : 243 * (12 * k9Q9 (17 + t) ^ 2 + 6 * k9Q9 (17 + t) + 1 + 8 * k9R9 (17 + t)) =
            (27 * (4 * (17 + t) + 33) ^ 5 + 2025 * (4 * (17 + t) + 33) ^ 4 +
              59130 * (4 * (17 + t) + 33) ^ 3 + 838350 * (4 * (17 + t) + 33) ^ 2 +
              5694219 * (4 * (17 + t) + 33) + 14335785) +
            (2916 * t ^ 6 + 409752 * t ^ 5 + 22876560 * t ^ 4 +
              637136658 * t ^ 3 + 8909160948 * t ^ 2 +
              51155099748 * t + 19305398763) := by
          unfold k9Q9 k9R9; ring
        rw [hsum]
        exact Nat.lt_add_of_pos_right (Nat.add_pos_right _ (by decide))
      exact lt_of_le_of_lt hle_R hstrict
    linarith

/-- Helper: in a UFD (`ℚ[X]`), if `uQ ^ 2 * vQ = W ^ 2` with `Squarefree vQ` and `W ≠ 0`,
then `IsUnit vQ` (hence `vQ.natDegree = 0`). -/
lemma natDegree_eq_zero_of_sq_mul_squarefree_eq_sq {uQ vQ W : Polynomial ℚ}
    (hv_sqf : Squarefree vQ) (hW_ne : W ≠ 0) (heq : uQ ^ 2 * vQ = W ^ 2) :
    vQ.natDegree = 0 := by
  by_contra hne0
  have hv_ne : vQ ≠ 0 := hv_sqf.ne_zero
  have hv_nonunit : ¬ IsUnit vQ := fun hu => hne0 (Polynomial.natDegree_eq_zero_of_isUnit hu)
  obtain ⟨π, hπ_irr, hπ_dvd_v⟩ := WfDvdMonoid.exists_irreducible_factor hv_nonunit hv_ne
  have hπ_pr : Prime π := hπ_irr.prime
  -- Cancel the maximal power `π^e` dividing `uQ` (`uQ ≠ 0` since `W ≠ 0`)
  have huQ_ne : uQ ≠ 0 := by
    intro h0; rw [h0, zero_pow (by norm_num), zero_mul] at heq
    exact hW_ne (eq_zero_of_pow_eq_zero heq.symm)
  -- Compare `multiplicity π` (equivalently `emultiplicity π`) on both sides of `uQ^2 * vQ = W^2`!
  -- Even simpler: prove by strong induction on `W.natDegree` that `¬ (π ∣ vQ ∧ uQ^2 * vQ = W^2)`!
  have hgen : ∀ N : ℕ, ∀ u w : Polynomial ℚ, w.natDegree ≤ N → w ≠ 0 → u ^ 2 * vQ = w ^ 2 → False := by
    intro N
    induction N with
    | zero =>
      intro u w hw_deg hw_ne huw
      have hw_unit : IsUnit w := by
        rw [Polynomial.eq_C_of_natDegree_eq_zero (Nat.le_zero.mp hw_deg)]
        exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hw_ne (by
          rw [Polynomial.eq_C_of_natDegree_eq_zero (Nat.le_zero.mp hw_deg), hc, map_zero]))
      have hv_unit : IsUnit vQ := isUnit_of_dvd_unit ⟨u ^ 2, by rw [mul_comm]; exact huw.symm⟩ (hw_unit.pow 2)
      exact hv_nonunit hv_unit
    | succ N ih =>
      intro u w hw_deg hw_ne huw
      have hπ_w2 : π ∣ w ^ 2 := dvd_trans hπ_dvd_v ⟨u ^ 2, by rw [mul_comm]; exact huw.symm⟩
      have hπ_w : π ∣ w := hπ_pr.dvd_of_dvd_pow hπ_w2
      rcases hπ_w with ⟨w₁, hw₁⟩
      have hπ2_u2v : π ^ 2 ∣ u ^ 2 * vQ := ⟨w₁ ^ 2, by rw [huw, hw₁, mul_pow]⟩
      have hπ_u2 : π ∣ u ^ 2 := by
        -- Write `vQ = π * v₁` (`¬ π ∣ v₁` since `vQ` is squarefree)
        rcases hπ_dvd_v with ⟨v₁, hv₁⟩
        have hπ_not_v1 : ¬ π ∣ v₁ := fun hd => by
          rcases hd with ⟨v₂, hv₂⟩
          exact hπ_irr.not_isUnit (hv_sqf π ⟨v₂, by rw [hv₁, hv₂]; ring⟩)
        rcases hπ2_u2v with ⟨k, hk⟩
        rw [hv₁, sq] at hk
        have h1 : u ^ 2 * v₁ = π * k := by
          have h2 : π * (u ^ 2 * v₁) = π * (π * k) := by linear_combination hk
          exact mul_left_cancel₀ hπ_pr.ne_zero h2
        exact (hπ_pr.dvd_or_dvd ⟨k, h1⟩).resolve_right hπ_not_v1
      have hπ_u : π ∣ u := hπ_pr.dvd_of_dvd_pow hπ_u2
      rcases hπ_u with ⟨u₁, hu₁⟩
      have huw₁ : u₁ ^ 2 * vQ = w₁ ^ 2 := by
        have h1 : π ^ 2 * (u₁ ^ 2 * vQ) = π ^ 2 * w₁ ^ 2 := by
          calc
            π ^ 2 * (u₁ ^ 2 * vQ) = (π * u₁) ^ 2 * vQ := by ring
            _ = u ^ 2 * vQ := by rw [← hu₁]
            _ = w ^ 2 := huw
            _ = (π * w₁) ^ 2 := by rw [hw₁]
            _ = π ^ 2 * w₁ ^ 2 := by ring
        exact mul_left_cancel₀ (pow_ne_zero 2 hπ_pr.ne_zero) h1
      have hw1_ne : w₁ ≠ 0 := fun h0 => hw_ne (by rw [hw₁, h0, mul_zero])
      have hπ_deg : 1 ≤ π.natDegree := by
        by_contra hlt
        have h0 : π.natDegree = 0 := by omega
        apply hπ_irr.not_isUnit
        rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
        exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hπ_pr.ne_zero (by
          rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero]))
      have hw1_deg : w₁.natDegree ≤ N := by
        have hdeg := congrArg Polynomial.natDegree hw₁
        rw [Polynomial.natDegree_mul hπ_pr.ne_zero hw1_ne] at hdeg
        omega
      exact ih u₁ w₁ hw1_deg hw1_ne huw₁
  exact hgen W.natDegree uQ W le_rfl hW_ne heq

/-- **Theorem 14.13 (100% Unconditional — Cross-Length Runge Effective Finiteness for ALL Even
`k = 2s ≥ 4`, `ℓ = 2`, and ALL Square Ratios `(p/q)²` Except `(k, q/p) = (4, 2)`)**:
Combining our exact quadratic Runge decomposition `f_{2s} = Q² + R` (`deg R < s`) with Path 12's
100%-unconditional squarefree-kernel theorem (`Path12.cross_length_l2_squarefree_kernel_Q`):
for EVERY `s ≥ 2` and EVERY `p, q ≥ 1` with `¬ (s = 2 ∧ q = 2 * p)`, the cross-length Erdős #677
curve `q² · blockProd m 2 = p² · blockProd n (2 * s)` has ONLY FINITELY MANY integer solutions
(`Set.Finite`) with an explicit effective bound! -/
theorem runge_cross_length_even_l2_effective_finite {s q p : ℕ} (hs : 2 ≤ s) (hq : 1 ≤ q) (hp : 1 ≤ p)
    (hnondeg : ¬ (s = 2 ∧ q = 2 * p)) :
    Set.Finite {pair : ℕ × ℕ | q ^ 2 * blockProd pair.2 2 = p ^ 2 * blockProd pair.1 (2 * s)} := by
  have hk_mon : (risingBlockPoly ℚ (2 * s)).Monic := by
    unfold risingBlockPoly
    exact Polynomial.monic_prod_of_monic _ _ fun i _ => Polynomial.monic_X_add_C _
  have hk_deg : (risingBlockPoly ℚ (2 * s)).natDegree = 2 * s := by
    unfold risingBlockPoly
    rw [Polynomial.natDegree_prod _ _ (fun i _ => (Polynomial.monic_X_add_C _).ne_zero)]
    rw [Finset.sum_congr rfl fun i _ => Polynomial.natDegree_X_add_C _]
    simp
  obtain ⟨Q, R, hQ_mon, hQ_deg, hF_eq, hR_deg_or⟩ :=
    monic_poly_exact_dth_root_decomp (d := 2) (m₀ := s) le_rfl (by omega) hk_mon hk_deg
  obtain ⟨D, QZ, hD_pos, hQZ_map⟩ := exists_int_poly_mul_den Q
  let fZ : Polynomial ℤ := risingBlockPoly ℤ (2 * s)
  let RZ : Polynomial ℤ := Polynomial.C ((D : ℤ) ^ 2) * fZ - QZ ^ 2
  let HZ : Polynomial ℤ := Polynomial.C (4 * (p : ℤ) ^ 2) * RZ + Polynomial.C ((q : ℤ) ^ 2 * (D : ℤ) ^ 2)
  -- 1. Prove `HZ ≠ 0` in 6 lines from `Path12.cross_length_l2_squarefree_kernel_Q`!
  have hHZ_ne : HZ ≠ 0 := by
    intro hHZ0
    have hnondeg' : ¬ (2 * s = 4 ∧ q ^ 2 = 4 * p ^ 2) := by
      rintro ⟨hs4, hqp2⟩
      apply hnondeg
      exact ⟨by omega, by nlinarith⟩
    obtain ⟨uQ, vQ, hv_sqf, hv_deg, hker⟩ :=
      cross_length_l2_squarefree_kernel_Q (k := 2 * s) (A := p ^ 2) (B := q ^ 2)
        (by omega) (Nat.one_le_pow 2 p (by omega)) (Nat.one_le_pow 2 q (by omega)) hnondeg'
    have hfZ_map : fZ.map (Int.castRingHom ℚ) = risingBlockPoly ℚ (2 * s) := by
      unfold fZ risingBlockPoly
      rw [Polynomial.map_prod]
      refine Finset.prod_congr rfl fun i _ => by simp
    have hHZ_map : HZ.map (Int.castRingHom ℚ) = 0 := by rw [hHZ0, Polynomial.map_zero]
    have h4p2_eq : Polynomial.C (4 * (p : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) +
        Polynomial.C ((q : ℚ) ^ 2) = (Polynomial.C (2 * (p : ℚ)) * Q) ^ 2 := by
      dsimp only [HZ, RZ] at hHZ_map
      rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_mul,
        Polynomial.map_C, Polynomial.map_C, Polynomial.map_C, Polynomial.map_pow, hfZ_map, hQZ_map] at hHZ_map
      simp only [Int.coe_castRingHom, Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_natCast] at hHZ_map
      have hD2_ne : ((D : ℚ) ^ 2) ≠ 0 := pow_ne_zero 2 (Nat.cast_ne_zero.mpr (by omega))
      have hmulD2 : Polynomial.C ((D : ℚ) ^ 2) *
          (Polynomial.C (4 * (p : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) + Polynomial.C ((q : ℚ) ^ 2) -
            (Polynomial.C (2 * (p : ℚ)) * Q) ^ 2) = 0 := by
        have hcast_eq : Polynomial.C ((D : ℚ) ^ 2) *
            (Polynomial.C (4 * (p : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) + Polynomial.C ((q : ℚ) ^ 2) -
              (Polynomial.C (2 * (p : ℚ)) * Q) ^ 2) =
            Polynomial.C (4 * (p : ℚ) ^ 2) *
              (Polynomial.C ((D : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) - (Polynomial.C (D : ℚ) * Q) ^ 2) +
            Polynomial.C ((q : ℚ) ^ 2 * (D : ℚ) ^ 2) := by
          simp only [map_mul, map_pow, map_ofNat]
          ring
        rw [hcast_eq]; exact hHZ_map
      have hsub0 : Polynomial.C (4 * (p : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) +
          Polynomial.C ((q : ℚ) ^ 2) - (Polynomial.C (2 * (p : ℚ)) * Q) ^ 2 = 0 :=
        (mul_eq_zero.mp hmulD2).resolve_left (Polynomial.C_ne_zero.mpr hD2_ne)
      exact sub_eq_zero.mp hsub0
    -- Multiply by `C (q^2)` to match `hker`: `uQ^2 * vQ = (C (2 * p * q) * Q)^2`!
    have hsq_eq : uQ ^ 2 * vQ = (Polynomial.C (2 * (p : ℚ) * (q : ℚ)) * Q) ^ 2 := by
      have h1 : Polynomial.C (4 * ((p ^ 2 : ℕ) : ℚ) * ((q ^ 2 : ℕ) : ℚ)) * risingBlockPoly ℚ (2 * s) +
          Polynomial.C (((q ^ 2 : ℕ) : ℚ) ^ 2) =
          Polynomial.C ((q : ℚ) ^ 2) *
            (Polynomial.C (4 * (p : ℚ) ^ 2) * risingBlockPoly ℚ (2 * s) + Polynomial.C ((q : ℚ) ^ 2)) := by
        push_cast; simp only [map_mul, map_pow, map_ofNat]; ring
      rw [← hker, h1, h4p2_eq]
      simp only [map_mul, map_pow, map_ofNat]
      ring
    have hW_ne : Polynomial.C (2 * (p : ℚ) * (q : ℚ)) * Q ≠ 0 := by
      have hc_ne : (2 * (p : ℚ) * (q : ℚ)) ≠ 0 := by positivity
      exact mul_ne_zero (Polynomial.C_ne_zero.mpr hc_ne) hQ_mon.ne_zero
    have hv0 := natDegree_eq_zero_of_sq_mul_squarefree_eq_sq hv_sqf hW_ne hsq_eq
    omega
  -- 2. For sufficiently large `n ≥ N₀`, every solution `(n, m)` satisfies `HZ.eval (n : ℤ) = 0`!
  have hD_ne : (D : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hQZ_deg : QZ.natDegree = s := by
    have h1 := congrArg Polynomial.natDegree hQZ_map
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective,
        Polynomial.natDegree_C_mul hD_ne, hQ_deg] at h1
    exact h1
  have hQZ_lc : QZ.leadingCoeff = (D : ℤ) := by
    have h1 := congrArg Polynomial.leadingCoeff hQZ_map
    rw [Polynomial.leadingCoeff_map_of_injective Int.cast_injective, Int.coe_castRingHom,
        Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C, hQ_mon.leadingCoeff, mul_one] at h1
    dsimp only at h1
    exact_mod_cast h1
  have hRZ_deg_le : RZ.natDegree ≤ s - 1 := by
    have hfZ_map : fZ.map (Int.castRingHom ℚ) = risingBlockPoly ℚ (2 * s) := by
      unfold fZ risingBlockPoly; rw [Polynomial.map_prod]
      exact Finset.prod_congr rfl fun i _ => by simp
    have hRZ_map : RZ.map (Int.castRingHom ℚ) = Polynomial.C ((D : ℚ) ^ 2) * R := by
      dsimp only [RZ]
      rw [Polynomial.map_sub, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, hfZ_map,
        hQZ_map, mul_pow, ← map_pow, hF_eq]
      simp only [Int.coe_castRingHom, Int.cast_pow, Int.cast_natCast]; ring
    rcases hR_deg_or with hR0 | hRlt
    · rw [hR0, mul_zero] at hRZ_map
      have hRZ0 : RZ = 0 := Polynomial.map_injective (Int.castRingHom ℚ) Int.cast_injective (by simpa using hRZ_map)
      rw [hRZ0, Polynomial.natDegree_zero]; omega
    · have h1 := congrArg Polynomial.natDegree hRZ_map
      rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective,
          Polynomial.natDegree_C_mul (pow_ne_zero 2 hD_ne)] at h1
      omega
  set QR : Polynomial ℝ := QZ.map (Int.castRingHom ℝ)
  set HR : Polynomial ℝ := HZ.map (Int.castRingHom ℝ)
  have hQR_deg : QR.natDegree = s := by
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective, hQZ_deg]
  have hQR_lc : QR.leadingCoeff = (D : ℝ) := by
    rw [Polynomial.leadingCoeff_map_of_injective Int.cast_injective, hQZ_lc]; simp
  have hHR_deg_le : HR.natDegree ≤ s - 1 := by
    rw [Polynomial.natDegree_map_eq_of_injective Int.cast_injective]
    dsimp only [HZ]
    refine le_trans (Polynomial.natDegree_add_le _ _) (max_le ?_ ?_)
    · exact le_trans (Polynomial.natDegree_C_mul_le _ _) hRZ_deg_le
    · rw [Polynomial.natDegree_C]; omega
  obtain ⟨CQ, _, hCQ_err⟩ := poly_leading_error_R QR (by rw [hQR_deg]; omega)
  rw [hQR_deg, hQR_lc] at hCQ_err
  obtain ⟨CH, hCH_nn, hCH_abs⟩ := poly_abs_eval_le_const_pow HR hHR_deg_le
  set N₀ : ℕ := max (Nat.ceil (2 * CQ / (D : ℝ)) + 2) (Nat.ceil (CH / ((p : ℝ) * (D : ℝ))) + 2)
  -- Every solution `(n, m)` with `N₀ < n` satisfies `HZ.eval (n : ℤ) = 0`!
  have hroot_large : ∀ {n m : ℕ}, q ^ 2 * blockProd m 2 = p ^ 2 * blockProd n (2 * s) →
      N₀ < n → HZ.eval (n : ℤ) = 0 := by
    intro n m heq hn_gt
    have hn1 : 1 ≤ (n : ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
    have hD_pos_R : (0 : ℝ) < (D : ℝ) := Nat.cast_pos.mpr (by omega)
    have hQn_ge : (D : ℝ) / 2 * (n : ℝ) ^ s ≤ QR.eval (n : ℝ) := by
      have herr := hCQ_err (n : ℝ) hn1
      have hn_c : 2 * CQ / (D : ℝ) < (n : ℝ) := by
        have h1 : 2 * CQ / (D : ℝ) ≤ (Nat.ceil (2 * CQ / (D : ℝ)) : ℝ) := Nat.le_ceil _
        have h2 : (Nat.ceil (2 * CQ / (D : ℝ)) : ℝ) < (N₀ : ℝ) := by
          have : Nat.ceil (2 * CQ / (D : ℝ)) + 2 ≤ N₀ := le_max_left _ _
          exact_mod_cast (by omega : Nat.ceil (2 * CQ / (D : ℝ)) < N₀)
        have h3 : (N₀ : ℝ) < (n : ℝ) := by exact_mod_cast hn_gt
        linarith
      have hCQ_le : CQ ≤ (D : ℝ) / 2 * (n : ℝ) := by
        have := (div_lt_iff₀ hD_pos_R).mp hn_c; linarith
      have hpow : (n : ℝ) * (n : ℝ) ^ (s - 1) = (n : ℝ) ^ s := by
        rw [← pow_succ', Nat.sub_add_cancel (by omega : 1 ≤ s)]
      have herr2 : |QR.eval (n : ℝ) - (D : ℝ) * (n : ℝ) ^ s| ≤ (D : ℝ) / 2 * (n : ℝ) ^ s := by
        calc
          |QR.eval (n : ℝ) - (D : ℝ) * (n : ℝ) ^ s| ≤ CQ * (n : ℝ) ^ (s - 1) := herr
          _ ≤ ((D : ℝ) / 2 * (n : ℝ)) * (n : ℝ) ^ (s - 1) :=
              mul_le_mul_of_nonneg_right hCQ_le (pow_nonneg (by linarith) _)
          _ = (D : ℝ) / 2 * (n : ℝ) ^ s := by rw [mul_assoc, hpow]
      rw [abs_le] at herr2; linarith
    -- Exact difference-of-squares identity in `ℤ`
    have hZ_diff : ((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) - 2 * (p : ℤ) * QZ.eval (n : ℤ)) *
        ((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) + 2 * (p : ℤ) * QZ.eval (n : ℤ)) =
        HZ.eval (n : ℤ) := by
      have h2m : 4 * (blockProd m 2 : ℤ) = (2 * (m : ℤ) + 3) ^ 2 - 1 := by
        rw [blockProd_eq_range]; simp [Finset.prod_range_succ]; ring
      have hfnZ : (D : ℤ) ^ 2 * (blockProd n (2 * s) : ℤ) = (QZ.eval (n : ℤ)) ^ 2 + RZ.eval (n : ℤ) := by
        have h1 := congrArg (fun poly => poly.eval (n : ℤ))
          (show RZ = Polynomial.C ((D : ℤ) ^ 2) * fZ - QZ ^ 2 from rfl)
        simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
          fZ, risingBlockPoly_eval_eq_blockProd] at h1
        linarith
      have hHZ_ev : HZ.eval (n : ℤ) = 4 * (p : ℤ) ^ 2 * RZ.eval (n : ℤ) + (q : ℤ) ^ 2 * (D : ℤ) ^ 2 := by
        dsimp only [HZ]; simp
      have heqZ : (q : ℤ) ^ 2 * (blockProd m 2 : ℤ) = (p : ℤ) ^ 2 * (blockProd n (2 * s) : ℤ) := by
        exact_mod_cast heq
      rw [hHZ_ev]
      linear_combination -(q : ℤ) ^ 2 * (D : ℤ) ^ 2 * h2m + 4 * (p : ℤ) ^ 2 * hfnZ +
        4 * (D : ℤ) ^ 2 * heqZ
    -- Show the first factor vanishes!
    have hfac1 : (q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) - 2 * (p : ℤ) * QZ.eval (n : ℤ) = 0 := by
      by_contra hne
      have h1_le : (1 : ℝ) ≤ |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) - 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| := by
        exact_mod_cast Int.one_le_abs hne
      have hsum_ge : (p : ℝ) * (D : ℝ) * (n : ℝ) ^ s ≤
          |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) + 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| := by
        have hQR_ev : ((QZ.eval (n : ℤ) : ℤ) : ℝ) = QR.eval (n : ℝ) :=
          eval_map_int_real QZ n
        have hpos_sum : (p : ℝ) * (D : ℝ) * (n : ℝ) ^ s ≤
            ((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) + 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ) := by
          push_cast; rw [hQR_ev]
          have h1 : (0 : ℝ) ≤ (q : ℝ) * (D : ℝ) * (2 * (m : ℝ) + 3) := by positivity
          have hp_nn : (0 : ℝ) ≤ (p : ℝ) := Nat.cast_nonneg p
          nlinarith
        exact le_trans hpos_sum (le_abs_self _)
      have hHR_ev : ((HZ.eval (n : ℤ) : ℤ) : ℝ) = HR.eval (n : ℝ) :=
        eval_map_int_real HZ n
      have habs_H : |HR.eval (n : ℝ)| ≤ CH * (n : ℝ) ^ (s - 1) := hCH_abs (n : ℝ) hn1
      have hprod_eq : |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) - 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| *
          |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) + 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| =
          |HR.eval (n : ℝ)| := by
        rw [← abs_mul, ← hHR_ev]
        have h := congrArg (fun z : ℤ => |(z : ℝ)|) hZ_diff
        push_cast at h; exact h
      have hge_H : (p : ℝ) * (D : ℝ) * (n : ℝ) ^ s ≤ CH * (n : ℝ) ^ (s - 1) := by
        calc
          (p : ℝ) * (D : ℝ) * (n : ℝ) ^ s
            = 1 * ((p : ℝ) * (D : ℝ) * (n : ℝ) ^ s) := (one_mul _).symm
          _ ≤ |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) - 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| *
              |((q : ℤ) * (D : ℤ) * (2 * (m : ℤ) + 3) + 2 * (p : ℤ) * QZ.eval (n : ℤ) : ℝ)| :=
              mul_le_mul h1_le hsum_ge (by positivity) (abs_nonneg _)
          _ = |HR.eval (n : ℝ)| := hprod_eq
          _ ≤ CH * (n : ℝ) ^ (s - 1) := habs_H
      have hn_c2 : CH / ((p : ℝ) * (D : ℝ)) < (n : ℝ) := by
        have h1 : CH / ((p : ℝ) * (D : ℝ)) ≤ (Nat.ceil (CH / ((p : ℝ) * (D : ℝ))) : ℝ) := Nat.le_ceil _
        have h2 : (Nat.ceil (CH / ((p : ℝ) * (D : ℝ))) : ℝ) < (N₀ : ℝ) := by
          have : Nat.ceil (CH / ((p : ℝ) * (D : ℝ))) + 2 ≤ N₀ := le_max_right _ _
          exact_mod_cast (by omega : Nat.ceil (CH / ((p : ℝ) * (D : ℝ))) < N₀)
        have h3 : (N₀ : ℝ) < (n : ℝ) := by exact_mod_cast hn_gt
        linarith
      have hCH_lt : CH < (p : ℝ) * (D : ℝ) * (n : ℝ) := by
        have := (div_lt_iff₀ (by positivity : 0 < (p : ℝ) * (D : ℝ))).mp hn_c2; linarith
      have hpow : (n : ℝ) * (n : ℝ) ^ (s - 1) = (n : ℝ) ^ s := by
        rw [← pow_succ', Nat.sub_add_cancel (by omega : 1 ≤ s)]
      have hlt_H : CH * (n : ℝ) ^ (s - 1) < (p : ℝ) * (D : ℝ) * (n : ℝ) ^ s := by
        rw [← hpow, ← mul_assoc]
        exact mul_lt_mul_of_pos_right hCH_lt (pow_pos (by linarith) _)
      linarith
    rw [hfac1, zero_mul] at hZ_diff
    exact hZ_diff.symm
  -- 3. Combine: `n` lies in the finite set `Iic N₀ ∪ {n | (n : ℤ) ∈ HZ.roots}`, and `m` is unique per `n`!
  have hfin_n : Set.Finite {n : ℕ | ∃ m : ℕ, q ^ 2 * blockProd m 2 = p ^ 2 * blockProd n (2 * s)} := by
    have hroots_fin : Set.Finite {n : ℕ | HZ.eval (n : ℤ) = 0} := by
      have hsub : {n : ℕ | HZ.eval (n : ℤ) = 0} ⊆ (HZ.roots.toFinset.image Int.toNat : Finset ℕ) := by
        intro n hn
        simp only [Finset.mem_coe, Finset.mem_image, Multiset.mem_toFinset, Polynomial.mem_roots hHZ_ne,
          Polynomial.IsRoot]
        exact ⟨(n : ℤ), hn, rfl⟩
      exact (Finset.finite_toSet _).subset hsub
    refine ((Finset.range (N₀ + 1)).finite_toSet.union hroots_fin).subset ?_
    rintro n ⟨m, hm⟩
    by_cases hle : n ≤ N₀
    · exact Or.inl (Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega)))
    · exact Or.inr (hroot_large hm (by omega))
  -- For each `n`, `m` is uniquely determined since `blockProd m 2 = (m+1)*(m+2)` is strictly increasing!
  have hm_inj : ∀ {n m₁ m₂ : ℕ},
      q ^ 2 * blockProd m₁ 2 = p ^ 2 * blockProd n (2 * s) →
      q ^ 2 * blockProd m₂ 2 = p ^ 2 * blockProd n (2 * s) → m₁ = m₂ := by
    intro n m₁ m₂ h1 h2
    have hP_eq : blockProd m₁ 2 = blockProd m₂ 2 := Nat.eq_of_mul_eq_mul_left (pow_pos (by omega) 2) (h1.trans h2.symm)
    have hf2 : ∀ x, blockProd x 2 = (x + 1) * (x + 2) := fun x => by
      rw [blockProd_eq_range]; simp [Finset.prod_range_succ]
    rw [hf2 m₁, hf2 m₂] at hP_eq
    nlinarith
  -- Map `pair ↦ pair.1` is injective on the solution set with finite image `⊆ hfin_n`!
  refine Set.Finite.of_finite_image (f := Prod.fst) ?_ ?_
  · refine hfin_n.subset ?_
    rintro n ⟨⟨n', m'⟩, hmem, rfl⟩
    exact ⟨m', hmem⟩
  · rintro ⟨n₁, m₁⟩ h1 ⟨n₂, m₂⟩ h2 heq_fst
    dsimp only at heq_fst
    subst heq_fst
    exact Prod.ext rfl (hm_inj h1 h2)

end PillarIII_RungeDthRootEngine

/-! ============================================================================
    PILLAR IV: 100%-UNCONDITIONAL FUNCTION-FIELD ATG (`Path10.poly_ATG_theoremB`)
    APPLIED TO POLYNOMIAL ERDŐS–WOODS / RADICAL ERDŐS #677
    ============================================================================ -/

section PillarIV_PolyErdosWoodsATG

/-- Consecutive block polynomial evaluated at a polynomial `A ∈ K[t]`:
`blockPolyComp k A = ∏_{i=1}^k (A + i)`. -/
noncomputable def blockPolyComp {K : Type*} [CommRing K] (k : ℕ) (A : Polynomial K) : Polynomial K :=
  ∏ i ∈ Finset.range k, (A + Polynomial.C ((i + 1 : ℕ) : K))

/-- Two polynomials `P, Q ∈ K[t]` have the exact same irreducible factors (the polynomial
Erdős–Woods / radical-equality relation). -/
def SameIrredFactors {K : Type*} [Field K] (P Q : Polynomial K) : Prop :=
  ∀ q : Polynomial K, Irreducible q → (q ∣ P ↔ q ∣ Q)

private lemma coeff_derivative_top_ne_zero {K : Type*} [Field K] [CharZero K]
    {q : Polynomial K} (hq_deg : 1 ≤ q.natDegree) : q.derivative ≠ 0 := by
  intro h0
  have hcast : ((q.natDegree - 1 : ℕ) : K) + 1 = (q.natDegree : K) := by
    exact_mod_cast Nat.sub_add_cancel hq_deg
  have hq_ne : q ≠ 0 := fun h => by rw [h, Polynomial.natDegree_zero] at hq_deg; omega
  have hcoeff : q.derivative.coeff (q.natDegree - 1) = (q.natDegree : K) * q.leadingCoeff := by
    rw [Polynomial.coeff_derivative, Nat.sub_add_cancel hq_deg, Polynomial.leadingCoeff, hcast]
    ring
  rw [h0, Polynomial.coeff_zero] at hcoeff
  exact mul_ne_zero (Nat.cast_ne_zero.mpr (by omega))
    (Polynomial.leadingCoeff_ne_zero.mpr hq_ne) hcoeff.symm

private lemma irred_not_dvd_derivative {K : Type*} [Field K] [CharZero K]
    {q : Polynomial K} (hq : Irreducible q) : ¬ q ∣ q.derivative := by
  have hq_deg : 1 ≤ q.natDegree := by
    by_contra hlt
    have h0 : q.natDegree = 0 := by omega
    apply hq.not_isUnit
    rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
    exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hq.ne_zero (by
      rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero]))
  intro hdvd
  have hle := Polynomial.natDegree_le_of_dvd hdvd (coeff_derivative_top_ne_zero hq_deg)
  have hlt := Polynomial.natDegree_derivative_lt (by omega : q.natDegree ≠ 0)
  omega

/-! Clean standalone proof of `radPoly_dvd_iff_of_irred` and `polyRadDeg_eq_of_sameIrredFactors`. -/
lemma radPoly_dvd_iff_of_irred {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {P q : Polynomial K} (hP : P ≠ 0) (hq : Irreducible q) :
    q ∣ radPoly P ↔ q ∣ P := by
  classical
  have hmul : radPoly P * EuclideanDomain.gcd P P.derivative = P := Path10.radPoly_mul_gcd' hP
  constructor
  · intro h; exact dvd_trans h ⟨_, hmul.symm⟩
  · intro hqP
    -- Extract maximal `m ≥ 1` with `q^m ∣ P` and `¬ q^(m+1) ∣ P`
    have hq_deg : 1 ≤ q.natDegree := by
      by_contra hlt; have h0 : q.natDegree = 0 := by omega
      apply hq.not_isUnit
      rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
      exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hq.ne_zero (by
        rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero]))
    have hbound : ∀ m : ℕ, q ^ m ∣ P → m ≤ P.natDegree := by
      intro m hm
      have hle := Polynomial.natDegree_le_of_dvd hm hP
      rw [Polynomial.natDegree_pow] at hle; nlinarith
    have hne : ((Finset.range (P.natDegree + 1)).filter fun m => q ^ m ∣ P).Nonempty :=
      ⟨1, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound 1 (by simpa using hqP))),
        by simpa using hqP⟩⟩
    obtain ⟨m, hm_mem, hm_max⟩ := Finset.exists_max_image _ id hne
    have hm_dvd : q ^ m ∣ P := (Finset.mem_filter.mp hm_mem).2
    have hm_ge1 : 1 ≤ m := hm_max 1 (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound 1 (by simpa using hqP))), by simpa using hqP⟩)
    rcases hm_dvd with ⟨R, hPR⟩
    have hqR : ¬ q ∣ R := by
      intro ⟨R', hR'⟩
      have hm1 : q ^ (m + 1) ∣ P := ⟨R', by rw [hPR, hR', pow_succ]; ring⟩
      have := hm_max (m + 1) (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound (m + 1) hm1)), hm1⟩)
      dsimp only [id] at this
      omega
    -- `¬ q^m ∣ gcd P P'`
    have hnot_gcd : ¬ q ^ m ∣ EuclideanDomain.gcd P P.derivative := by
      intro hqm_gcd
      have hqm_P' : q ^ m ∣ P.derivative := dvd_trans hqm_gcd (EuclideanDomain.gcd_dvd_right P P.derivative)
      have hP'_eq : P.derivative = q ^ (m - 1) * ((m : Polynomial K) * q.derivative * R + q * R.derivative) := by
        rw [hPR, Polynomial.derivative_mul, Polynomial.derivative_pow]
        have hqm : q ^ m = q ^ (m - 1) * q := by rw [← pow_succ, Nat.sub_add_cancel hm_ge1]
        conv_lhs => rw [hqm]
        rw [Polynomial.C_eq_natCast]
        ring
      rw [hP'_eq, show q ^ m = q ^ (m - 1) * q by rw [← pow_succ, Nat.sub_add_cancel hm_ge1]] at hqm_P'
      rcases hqm_P' with ⟨w, hw⟩
      have hq_sum : q ∣ (m : Polynomial K) * q.derivative * R + q * R.derivative :=
        ⟨w, mul_left_cancel₀ (pow_ne_zero (m - 1) hq.ne_zero) (by linear_combination hw)⟩
      have hq_first : q ∣ (m : Polynomial K) * q.derivative * R :=
        (dvd_add_left (dvd_mul_right q R.derivative)).mp hq_sum
      have hm_unit : IsUnit (m : Polynomial K) := by
        rw [← Polynomial.C_eq_natCast]
        exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr (by omega)))
      rcases hm_unit.exists_left_inv with ⟨u, hu⟩
      rcases hq_first with ⟨w', hw'⟩
      have hq_q'R : q ∣ q.derivative * R := by
        refine ⟨u * w', ?_⟩
        calc
          q.derivative * R = 1 * (q.derivative * R) := (one_mul _).symm
          _ = u * ((m : Polynomial K) * q.derivative * R) := by rw [← hu]; ring
          _ = q * (u * w') := by rw [hw']; ring
      rcases hq.prime.dvd_or_dvd hq_q'R with h1 | h2
      · exact irred_not_dvd_derivative hq h1
      · exact hqR h2
    -- Since `q^m ∣ radPoly P * gcd P P'` and `¬ q^m ∣ gcd P P'`, `q ∣ radPoly P`!
    by_contra hnot_rad
    have hcop : IsCoprime (q ^ m) (radPoly P) :=
      (hq.prime.coprime_iff_not_dvd.mpr hnot_rad).pow_left
    exact hnot_gcd (hcop.dvd_of_dvd_mul_left (by rw [hmul]; exact ⟨R, hPR⟩))

lemma radPoly_squarefree_charZero {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {P : Polynomial K} (hP : P ≠ 0) : Squarefree (radPoly P) := by
  classical
  have hmul : radPoly P * EuclideanDomain.gcd P P.derivative = P := Path10.radPoly_mul_gcd' hP
  have hrad_ne : radPoly P ≠ 0 := fun h0 => hP (by rw [← hmul, h0, zero_mul])
  intro d hd2
  by_contra hnu
  have hd_ne : d ≠ 0 := fun h0 => hrad_ne (by
    rcases hd2 with ⟨k, hk⟩; rw [h0, zero_mul, zero_mul] at hk; exact hk)
  obtain ⟨q, hq_irr, hq_d⟩ := WfDvdMonoid.exists_irreducible_factor hnu hd_ne
  have hq2_rad : q ^ 2 ∣ radPoly P := dvd_trans (by rw [sq]; exact mul_dvd_mul hq_d hq_d) hd2
  have hqP : q ∣ P := dvd_trans (dvd_trans (dvd_pow_self q (by norm_num)) hq2_rad) ⟨_, hmul.symm⟩
  have hq_deg : 1 ≤ q.natDegree := by
    by_contra hlt; have h0 : q.natDegree = 0 := by omega
    apply hq_irr.not_isUnit
    rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
    exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hq_irr.ne_zero (by
      rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero]))
  have hbound : ∀ m : ℕ, q ^ m ∣ P → m ≤ P.natDegree := by
    intro m hm
    have hle := Polynomial.natDegree_le_of_dvd hm hP
    rw [Polynomial.natDegree_pow] at hle; nlinarith
  have hne : ((Finset.range (P.natDegree + 1)).filter fun m => q ^ m ∣ P).Nonempty :=
    ⟨1, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound 1 (by simpa using hqP))),
      by simpa using hqP⟩⟩
  obtain ⟨m, hm_mem, hm_max⟩ := Finset.exists_max_image _ id hne
  have hm_dvd : q ^ m ∣ P := (Finset.mem_filter.mp hm_mem).2
  have hm_ge1 : 1 ≤ m := hm_max 1 (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound 1 (by simpa using hqP))), by simpa using hqP⟩)
  rcases hm_dvd with ⟨R, hPR⟩
  have hqR : ¬ q ∣ R := by
    intro ⟨R', hR'⟩
    have hm1 : q ^ (m + 1) ∣ P := ⟨R', by rw [hPR, hR', pow_succ]; ring⟩
    have := hm_max (m + 1) (Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hbound (m + 1) hm1)), hm1⟩)
    dsimp only [id] at this
    omega
  have hP'_eq : P.derivative = q ^ (m - 1) * ((m : Polynomial K) * q.derivative * R + q * R.derivative) := by
    rw [hPR, Polynomial.derivative_mul, Polynomial.derivative_pow]
    have hqm : q ^ m = q ^ (m - 1) * q := by rw [← pow_succ, Nat.sub_add_cancel hm_ge1]
    conv_lhs => rw [hqm]
    rw [Polynomial.C_eq_natCast]
    ring
  have hqm1_gcd : q ^ (m - 1) ∣ EuclideanDomain.gcd P P.derivative :=
    EuclideanDomain.dvd_gcd
      ⟨q * R, by rw [hPR, ← mul_assoc, ← pow_succ, Nat.sub_add_cancel hm_ge1]⟩ ⟨_, hP'_eq⟩
  have hqm1_P : q ^ (m + 1) ∣ P := by
    rw [← hmul, show q ^ (m + 1) = q ^ 2 * q ^ (m - 1) by rw [← pow_add]; congr 1; omega]
    exact mul_dvd_mul hq2_rad hqm1_gcd
  rcases hqm1_P with ⟨w, hw⟩
  rw [hPR, pow_succ] at hw
  exact hqR ⟨w, mul_left_cancel₀ (pow_ne_zero m hq_irr.ne_zero) (by linear_combination hw)⟩

lemma squarefree_dvd_of_irred_dvd {K : Type*} [Field K] {A B : Polynomial K}
    (hA_sqf : Squarefree A) (himp : ∀ q : Polynomial K, Irreducible q → q ∣ A → q ∣ B) :
    A ∣ B := by
  have hgen : ∀ N : ℕ, ∀ a b : Polynomial K, a.natDegree ≤ N → Squarefree a →
      (∀ q, Irreducible q → q ∣ a → q ∣ b) → a ∣ b := by
    intro N
    induction N with
    | zero =>
      intro a b ha_deg ha_sqf _
      have ha_ne : a ≠ 0 := ha_sqf.ne_zero
      have ha_unit : IsUnit a := by
        rw [Polynomial.eq_C_of_natDegree_eq_zero (Nat.le_zero.mp ha_deg)]
        exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => ha_ne (by
          rw [Polynomial.eq_C_of_natDegree_eq_zero (Nat.le_zero.mp ha_deg), hc, map_zero]))
      exact ha_unit.dvd
    | succ N ih =>
      intro a b ha_deg ha_sqf h
      by_cases hu : IsUnit a
      · exact hu.dvd
      · obtain ⟨q, hq_irr, hq_a⟩ := WfDvdMonoid.exists_irreducible_factor hu ha_sqf.ne_zero
        have hq_b : q ∣ b := h q hq_irr hq_a
        rcases hq_a with ⟨a₁, ha₁⟩
        rcases hq_b with ⟨b₁, hb₁⟩
        have ha1_sqf : Squarefree a₁ := by
          rw [ha₁] at ha_sqf
          exact ha_sqf.of_mul_right
        have hq_not_a1 : ¬ q ∣ a₁ := fun ⟨w, hw⟩ =>
          hq_irr.not_isUnit (ha_sqf q ⟨w, by rw [ha₁, hw]; ring⟩)
        have hq_deg : 1 ≤ q.natDegree := by
          by_contra hlt; have h0 : q.natDegree = 0 := by omega
          apply hq_irr.not_isUnit
          rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
          exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun hc => hq_irr.ne_zero (by
            rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero]))
        have ha1_deg : a₁.natDegree ≤ N := by
          have h1 := congrArg Polynomial.natDegree ha₁
          rw [Polynomial.natDegree_mul hq_irr.ne_zero ha1_sqf.ne_zero] at h1
          omega
        have ha1_b1 : a₁ ∣ b₁ := by
          refine ih a₁ b₁ ha1_deg ha1_sqf fun r hr hra1 => ?_
          have hr_b : r ∣ b := h r hr (dvd_trans hra1 ⟨q, by rw [mul_comm]; exact ha₁⟩)
          rw [hb₁] at hr_b
          rcases hr.prime.dvd_or_dvd hr_b with hrq | hrb1
          · exfalso
            -- `r ∣ q` and both irreducible ⟹ `q ∣ r ∣ a₁`, contradicting `¬ q ∣ a₁`!
            rcases hrq with ⟨u, hu⟩
            have hu_unit : IsUnit u := (hq_irr.isUnit_or_isUnit hu).resolve_left hr.not_isUnit
            rcases hu_unit.exists_left_inv with ⟨v, hv⟩
            have hqr : q ∣ r := ⟨v, by rw [hu, mul_assoc, mul_comm u v, hv, mul_one]⟩
            exact hq_not_a1 (dvd_trans hqr hra1)
          · exact hrb1
        rw [ha₁, hb₁]
        exact mul_dvd_mul_left q ha1_b1
  exact hgen A.natDegree A B le_rfl hA_sqf himp

lemma polyRadDeg_eq_of_sameIrredFactors {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {P Q : Polynomial K} (hP : P ≠ 0) (hQ : Q ≠ 0) (hsame : SameIrredFactors P Q) :
    polyRadDeg P = polyRadDeg Q := by
  have h1 : radPoly P ∣ radPoly Q :=
    squarefree_dvd_of_irred_dvd (radPoly_squarefree_charZero hP) fun q hq hqP =>
      (radPoly_dvd_iff_of_irred hQ hq).mpr ((hsame q hq).mp ((radPoly_dvd_iff_of_irred hP hq).mp hqP))
  have h2 : radPoly Q ∣ radPoly P :=
    squarefree_dvd_of_irred_dvd (radPoly_squarefree_charZero hQ) fun q hq hqQ =>
      (radPoly_dvd_iff_of_irred hP hq).mpr ((hsame q hq).mpr ((radPoly_dvd_iff_of_irred hQ hq).mp hqQ))
  have hrP_ne : radPoly P ≠ 0 := (radPoly_squarefree_charZero hP).ne_zero
  have hrQ_ne : radPoly Q ≠ 0 := (radPoly_squarefree_charZero hQ).ne_zero
  have hdeg_rad : ∀ R : Polynomial K, R ≠ 0 → (radPoly R).natDegree = polyRadDeg R := by
    intro R hR
    have hmul := Path10.radPoly_mul_gcd' hR
    have hrR_ne : radPoly R ≠ 0 := (radPoly_squarefree_charZero hR).ne_zero
    have hgR_ne : EuclideanDomain.gcd R R.derivative ≠ 0 := Path10.gcd_deriv_ne_zero hR
    have hdeg := congrArg Polynomial.natDegree hmul
    rw [Polynomial.natDegree_mul hrR_ne hgR_ne] at hdeg
    unfold polyRadDeg; omega
  have hle1 := Polynomial.natDegree_le_of_dvd h1 hrQ_ne
  have hle2 := Polynomial.natDegree_le_of_dvd h2 hrP_ne
  rw [hdeg_rad P hP, hdeg_rad Q hQ] at hle1 hle2
  omega

/-- **Theorem 14.14 (100% Unconditional Function-Field ATG — Polynomial Erdős–Woods / Radical
Erdős #677 Degree-Locking Sandwich via `Path10.poly_ATG_theoremB`)**:
Over ANY characteristic-0 field `K`, for EVERY `k, ℓ ≥ 2` and EVERY nonconstant `A, B ∈ K[t]`
whose consecutive blocks `f_k(A)` and `f_ℓ(B)` share the exact same irreducible factors
(`SameIrredFactors (blockPolyComp k A) (blockPolyComp l B)`):
`(k - 1) * A.natDegree + 1 ≤ l * B.natDegree` AND `(l - 1) * B.natDegree + 1 ≤ k * A.natDegree`! -/
theorem poly_erdos_woods_degree_sandwich {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {k l : ℕ} (hk : 2 ≤ k) (hl : 2 ≤ l) {A B : Polynomial K}
    (hA_deg : 1 ≤ A.natDegree) (hB_deg : 1 ≤ B.natDegree)
    (hsame : SameIrredFactors (blockPolyComp k A) (blockPolyComp l B)) :
    (k - 1) * A.natDegree + 1 ≤ l * B.natDegree ∧
    (l - 1) * B.natDegree + 1 ≤ k * A.natDegree := by
  have hdeg_comp : ∀ (m : ℕ) (P : Polynomial K), 1 ≤ P.natDegree →
      (blockPolyComp m P).natDegree = m * P.natDegree ∧ blockPolyComp m P ≠ 0 := by
    intro m P hP
    have hfac_ne : ∀ i ∈ Finset.range m, P + Polynomial.C ((i + 1 : ℕ) : K) ≠ 0 := by
      intro i _ h0
      have hd : (P + Polynomial.C ((i + 1 : ℕ) : K)).natDegree = P.natDegree := Polynomial.natDegree_add_C
      rw [h0, Polynomial.natDegree_zero] at hd; omega
    have hne : blockPolyComp m P ≠ 0 := Finset.prod_ne_zero_iff.mpr hfac_ne
    have hdeg : (blockPolyComp m P).natDegree = m * P.natDegree := by
      unfold blockPolyComp
      rw [Polynomial.natDegree_prod _ _ hfac_ne]
      rw [Finset.sum_congr rfl fun i _ => Polynomial.natDegree_add_C]
      simp
    exact ⟨hdeg, hne⟩
  obtain ⟨hdegA, hneA⟩ := hdeg_comp k A hA_deg
  obtain ⟨hdegB, hneB⟩ := hdeg_comp l B hB_deg
  have hrad_eq : polyRadDeg (blockPolyComp k A) = polyRadDeg (blockPolyComp l B) :=
    polyRadDeg_eq_of_sameIrredFactors hneA hneB hsame
  have hrad_lo : ∀ (m : ℕ) (hm : 2 ≤ m) (P : Polynomial K) (hP : 1 ≤ P.natDegree),
      (m - 1) * P.natDegree + 1 ≤ polyRadDeg (blockPolyComp m P) := by
    intro m hm P hP
    let α : Fin m → K := fun i => -((i.1 + 1 : ℕ) : K)
    have hα_inj : Function.Injective α := by
      intro i j hij
      dsimp only [α] at hij
      have h1 : ((i.1 + 1 : ℕ) : K) = ((j.1 + 1 : ℕ) : K) := by linear_combination -hij
      have h2 : i.1 + 1 = j.1 + 1 := Nat.cast_injective h1
      exact Fin.ext (by omega)
    have hP_ne : P ≠ 0 := fun h0 => by rw [h0, Polynomial.natDegree_zero] at hP; omega
    have h1_ne : (1 : Polynomial K) ≠ 0 := one_ne_zero
    have hcop : IsCoprime P (1 : Polynomial K) := isCoprime_one_right
    have hmax : max P.natDegree (1 : Polynomial K).natDegree = P.natDegree := by
      rw [Polynomial.natDegree_one]; omega
    have hfac_ne : ∀ i : Fin m, P - Polynomial.C (α i) * 1 ≠ 0 := by
      intro i h0
      have hd : (P - Polynomial.C (α i) * 1).natDegree = P.natDegree := by
        rw [mul_one]; exact Polynomial.natDegree_sub_C
      rw [h0, Polynomial.natDegree_zero] at hd; omega
    have hB_thm := Path10.poly_ATG_theoremB hm α hα_inj hP_ne h1_ne hcop (by rw [hmax]; exact hP) hfac_ne
    rw [hmax, one_mul] at hB_thm
    have hprod_eq : (∏ i : Fin m, (P - Polynomial.C (α i) * 1)) = blockPolyComp m P := by
      unfold blockPolyComp
      rw [Fin.prod_univ_eq_prod_range (fun t => P - Polynomial.C (-((t + 1 : ℕ) : K)) * 1)]
      refine Finset.prod_congr rfl fun t _ => by simp; ring
    rw [hprod_eq] at hB_thm
    exact hB_thm
  have hrad_le_deg : ∀ R : Polynomial K, polyRadDeg R ≤ R.natDegree := fun R => by
    unfold polyRadDeg; omega
  have h1 : (k - 1) * A.natDegree + 1 ≤ l * B.natDegree := by
    calc
      (k - 1) * A.natDegree + 1 ≤ polyRadDeg (blockPolyComp k A) := hrad_lo k hk A hA_deg
      _ = polyRadDeg (blockPolyComp l B) := hrad_eq
      _ ≤ (blockPolyComp l B).natDegree := hrad_le_deg _
      _ = l * B.natDegree := hdegB
  have h2 : (l - 1) * B.natDegree + 1 ≤ k * A.natDegree := by
    calc
      (l - 1) * B.natDegree + 1 ≤ polyRadDeg (blockPolyComp l B) := hrad_lo l hl B hB_deg
      _ = polyRadDeg (blockPolyComp k A) := hrad_eq.symm
      _ ≤ (blockPolyComp k A).natDegree := hrad_le_deg _
      _ = k * A.natDegree := hdegA
  exact ⟨h1, h2⟩

/-- **Corollary 14.15 (100% Unconditional Function-Field ATG — Equal Degree Forces Equal Length)**:
If `deg A = deg B ≥ 1` and `f_k(A)` and `f_ℓ(B)` have the same irreducible factors (`k, ℓ ≥ 2`),
then **`k = ℓ`**! -/
theorem poly_erdos_woods_equal_deg_forces_equal_len {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {k l : ℕ} (hk : 2 ≤ k) (hl : 2 ≤ l) {A B : Polynomial K}
    (hA_deg : 1 ≤ A.natDegree) (hdeg_eq : A.natDegree = B.natDegree)
    (hsame : SameIrredFactors (blockPolyComp k A) (blockPolyComp l B)) : k = l := by
  obtain ⟨h1, h2⟩ := poly_erdos_woods_degree_sandwich hk hl hA_deg (by omega) hsame
  rw [← hdeg_eq] at h1 h2
  have hk1 : (k - 1) * A.natDegree + A.natDegree = k * A.natDegree := by
    have h : (k - 1) + 1 = k := by omega
    conv_rhs => rw [← h]
    ring
  have hl1 : (l - 1) * A.natDegree + A.natDegree = l * A.natDegree := by
    have h : (l - 1) + 1 = l := by omega
    conv_rhs => rw [← h]
    ring
  nlinarith

/-- **Corollary 14.16 (100% Unconditional Function-Field ATG — Complete Classification of Linear-Base
Polynomial Erdős–Woods over EVERY Characteristic-0 Field `K`)**:
For EVERY `k ≥ 2`, if `deg A = 1`, `1 ≤ deg B`, and `blockPolyComp k A` and `blockPolyComp k B`
have the same irreducible factors over ANY `CharZero` field `K`, then `deg B = 1` AND
**`B = A ∨ B = -A - Polynomial.C ((k + 1 : ℕ) : K)`**! -/
theorem poly_erdos_woods_linear_complete_classification {K : Type*} [Field K] [DecidableEq K] [CharZero K]
    {k : ℕ} (hk : 2 ≤ k) {A B : Polynomial K}
    (hA_deg : A.natDegree = 1) (hB_deg : 1 ≤ B.natDegree)
    (hsame : SameIrredFactors (blockPolyComp k A) (blockPolyComp k B)) :
    B = A ∨ B = -A - Polynomial.C ((k + 1 : ℕ) : K) := by
  -- Step 1: `poly_erdos_woods_degree_sandwich` immediately locks `B.natDegree = 1`!
  obtain ⟨_, h2⟩ := poly_erdos_woods_degree_sandwich hk hk (by omega) hB_deg hsame
  rw [hA_deg, mul_one] at h2
  have hB1 : B.natDegree = 1 := by
    have hk1 : (k - 1) * B.natDegree + B.natDegree = k * B.natDegree := by
      have h : (k - 1) + 1 = k := by omega
      conv_rhs => rw [← h]
      ring
    nlinarith
  -- Step 2: Write `A = C a₁ * X + C a₀`, `B = C b₁ * X + C b₀` with `a₁, b₁ ≠ 0`
  have hlin : ∀ P : Polynomial K, P.natDegree = 1 →
      ∃ c₁ c₀ : K, c₁ ≠ 0 ∧ P = Polynomial.C c₁ * Polynomial.X + Polynomial.C c₀ := by
    intro P hP
    refine ⟨P.coeff 1, P.coeff 0, ?_, ?_⟩
    · have hneP : P ≠ 0 := fun h0 => by rw [h0, Polynomial.natDegree_zero] at hP; omega
      have hlc := Polynomial.leadingCoeff_ne_zero.mpr hneP
      rw [Polynomial.leadingCoeff, hP] at hlc
      exact hlc
    · ext n
      rcases n with _ | (_ | n)
      · simp
      · simp
      · rw [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega : P.natDegree < n + 2)]
        simp
  obtain ⟨a₁, a₀, ha₁, hA_eq⟩ := hlin A hA_deg
  obtain ⟨b₁, b₀, hb₁, hB_eq⟩ := hlin B hB1
  -- Step 3: Root sets `{(-a₀ - (i+1))/a₁ : i < k}` and `{(-b₀ - (j+1))/b₁ : j < k}` are EQUAL!
  let rA : ℕ → K := fun i => (-a₀ - ((i + 1 : ℕ) : K)) / a₁
  let rB : ℕ → K := fun j => (-b₀ - ((j + 1 : ℕ) : K)) / b₁
  have hSA_eq_SB : (Finset.range k).image rA = (Finset.range k).image rB := by
    have hroot_iff : ∀ (c₁ c₀ z : K) (hc₁ : c₁ ≠ 0),
        (Polynomial.X - Polynomial.C z) ∣ blockPolyComp k (Polynomial.C c₁ * Polynomial.X + Polynomial.C c₀) ↔
        z ∈ (Finset.range k).image (fun i => (-c₀ - ((i + 1 : ℕ) : K)) / c₁) := by
      intro c₁ c₀ z hc₁
      rw [Polynomial.dvd_iff_isRoot, Polynomial.IsRoot]
      unfold blockPolyComp
      rw [Polynomial.eval_prod, Finset.prod_eq_zero_iff, Finset.mem_image]
      constructor
      · rintro ⟨i, hi, hev⟩
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X] at hev
        refine ⟨i, hi, ?_⟩
        field_simp [hc₁]; linear_combination -hev
      · rintro ⟨i, hi, rfl⟩
        refine ⟨i, hi, ?_⟩
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X]
        field_simp [hc₁]; ring
    ext z
    rw [← hroot_iff a₁ a₀ z ha₁, ← hroot_iff b₁ b₀ z hb₁, ← hA_eq, ← hB_eq]
    exact hsame (Polynomial.X - Polynomial.C z) (Polynomial.irreducible_X_sub_C z)
  have hrA_inj : Set.InjOn rA (Finset.range k : Set ℕ) := by
    intro i _ j _ heq
    dsimp only [rA] at heq
    have h1 : -a₀ - ((i + 1 : ℕ) : K) = -a₀ - ((j + 1 : ℕ) : K) :=
      (div_left_inj' ha₁).mp heq
    have h2 : ((i + 1 : ℕ) : K) = ((j + 1 : ℕ) : K) := by linear_combination -h1
    have h3 : i + 1 = j + 1 := Nat.cast_injective h2
    omega
  have hrB_inj : Set.InjOn rB (Finset.range k : Set ℕ) := by
    intro i _ j _ heq
    dsimp only [rB] at heq
    have h1 : -b₀ - ((i + 1 : ℕ) : K) = -b₀ - ((j + 1 : ℕ) : K) :=
      (div_left_inj' hb₁).mp heq
    have h2 : ((i + 1 : ℕ) : K) = ((j + 1 : ℕ) : K) := by linear_combination -h1
    have h3 : i + 1 = j + 1 := Nat.cast_injective h2
    omega
  -- Step 4: Compare sum of roots (means) and sum of squared centered roots!
  have hsum_eq : ∑ i ∈ Finset.range k, rA i = ∑ j ∈ Finset.range k, rB j := by
    have h1 := congrArg (fun S : Finset K => ∑ z ∈ S, z) hSA_eq_SB
    rw [Finset.sum_image hrA_inj, Finset.sum_image hrB_inj] at h1
    exact h1
  have hsum_range : ∀ c₁ c₀ : K,
      ∑ i ∈ Finset.range k, (-c₀ - ((i + 1 : ℕ) : K)) / c₁ =
        (k : K) * (-2 * c₀ - ((k + 1 : ℕ) : K)) / (2 * c₁) := by
    intro c₁ c₀
    have hsum_id : ∑ i ∈ Finset.range k, ((i + 1 : ℕ) : K) =
        (k : K) * ((k + 1 : ℕ) : K) / 2 := by
      have hN_all : ∀ m : ℕ, 2 * ∑ i ∈ Finset.range m, (i + 1) = m * (m + 1) := by
        intro m
        induction m with
        | zero => simp
        | succ m ih => rw [Finset.sum_range_succ, mul_add, ih]; ring
      have hN : 2 * ∑ i ∈ Finset.range k, (i + 1) = k * (k + 1) := hN_all k
      have hK : (2 : K) * ∑ i ∈ Finset.range k, ((i + 1 : ℕ) : K) =
          (k : K) * ((k + 1 : ℕ) : K) := by exact_mod_cast hN
      have h2ne : (2 : K) ≠ 0 := two_ne_zero
      field_simp [h2ne]
      linear_combination hK
    have h1 : ∑ i ∈ Finset.range k, (-c₀ - ((i + 1 : ℕ) : K)) / c₁ =
        (∑ i ∈ Finset.range k, (-c₀ - ((i + 1 : ℕ) : K))) / c₁ := (Finset.sum_div _ _ _).symm
    rw [h1, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, hsum_id]
    have h2ne : (2 : K) ≠ 0 := two_ne_zero
    by_cases hc : c₁ = 0
    · simp [hc]
    · field_simp [hc, h2ne]
  rw [hsum_range a₁ a₀, hsum_range b₁ b₀] at hsum_eq
  have hk_ne : (k : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have h2_ne : (2 : K) ≠ 0 := two_ne_zero
  set μ : K := (-2 * a₀ - ((k + 1 : ℕ) : K)) / (2 * a₁)
  have hμ_eq : μ = (-2 * b₀ - ((k + 1 : ℕ) : K)) / (2 * b₁) := by
    dsimp only [μ]
    have h1 : (k : K) * ((-2 * a₀ - ((k + 1 : ℕ) : K)) / (2 * a₁)) =
        (k : K) * ((-2 * b₀ - ((k + 1 : ℕ) : K)) / (2 * b₁)) := by
      simpa [mul_div_assoc] using hsum_eq
    exact mul_left_cancel₀ hk_ne h1
  -- Compare `∑ (z - μ)^2` on the equal root sets!
  have hsq_sum_eq : ∑ i ∈ Finset.range k, (rA i - μ) ^ 2 = ∑ j ∈ Finset.range k, (rB j - μ) ^ 2 := by
    have h1 := congrArg (fun S : Finset K => ∑ z ∈ S, (z - μ) ^ 2) hSA_eq_SB
    rw [Finset.sum_image hrA_inj, Finset.sum_image hrB_inj] at h1
    exact h1
  have hcenter : ∀ (c₁ c₀ : K) (hc₁ : c₁ ≠ 0),
      μ = (-2 * c₀ - ((k + 1 : ℕ) : K)) / (2 * c₁) →
      ∑ i ∈ Finset.range k, (((-c₀ - ((i + 1 : ℕ) : K)) / c₁) - μ) ^ 2 =
        (1 / (4 * c₁ ^ 2)) * ∑ i ∈ Finset.range k, (((k - 1 : ℕ) : K) - 2 * (i : K)) ^ 2 := by
    intro c₁ c₀ hc₁ hμc
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hμc]
    have hkm1 : ((k - 1 : ℕ) : K) = (k : K) - 1 := by
      have h : (k - 1 : ℕ) + 1 = k := by omega
      have hK : ((k - 1 : ℕ) : K) + 1 = (k : K) := by exact_mod_cast h
      linear_combination hK
    rw [hkm1]
    push_cast
    field_simp [hc₁, h2_ne]
    ring
  rw [hcenter a₁ a₀ ha₁ rfl, hcenter b₁ b₀ hb₁ hμ_eq] at hsq_sum_eq
  -- Show `∑ i ∈ range k, ((k - 1) - 2 * i)^2 ≠ 0` in `CharZero K` (the `i = 0` term is `(k-1)^2 ≥ 1`, all terms are squares of integers!)
  have hvar_ne : (∑ i ∈ Finset.range k, (((k - 1 : ℕ) : K) - 2 * (i : K)) ^ 2) ≠ 0 := by
    have hZ_pos : (0 : ℤ) < ∑ i ∈ Finset.range k, (((k - 1 : ℕ) : ℤ) - 2 * (i : ℤ)) ^ 2 := by
      have h0_mem : 0 ∈ Finset.range k := Finset.mem_range.mpr (by omega)
      have h0_pos : (0 : ℤ) < (((k - 1 : ℕ) : ℤ) - 2 * ((0 : ℕ) : ℤ)) ^ 2 := by
        have : (1 : ℤ) ≤ ((k - 1 : ℕ) : ℤ) := by omega
        simp only [Nat.cast_zero, mul_zero, sub_zero]
        nlinarith
      have hle := Finset.single_le_sum (f := fun i : ℕ => (((k - 1 : ℕ) : ℤ) - 2 * (i : ℤ)) ^ 2)
        (fun i _ => sq_nonneg _) h0_mem
      linarith
    have hcast : (∑ i ∈ Finset.range k, (((k - 1 : ℕ) : K) - 2 * (i : K)) ^ 2) =
        ((∑ i ∈ Finset.range k, (((k - 1 : ℕ) : ℤ) - 2 * (i : ℤ)) ^ 2 : ℤ) : K) := by
      push_cast; rfl
    rw [hcast]
    exact Int.cast_ne_zero.mpr hZ_pos.ne'
  have hinv_eq : (1 : K) / (4 * a₁ ^ 2) = 1 / (4 * b₁ ^ 2) :=
    mul_right_cancel₀ hvar_ne hsq_sum_eq
  have h4a_ne : (4 : K) * a₁ ^ 2 ≠ 0 := by
    have h4 : (4 : K) ≠ 0 := by norm_num
    exact mul_ne_zero h4 (pow_ne_zero 2 ha₁)
  have h4b_ne : (4 : K) * b₁ ^ 2 ≠ 0 := by
    have h4 : (4 : K) ≠ 0 := by norm_num
    exact mul_ne_zero h4 (pow_ne_zero 2 hb₁)
  have hsq_eq : a₁ ^ 2 = b₁ ^ 2 := by
    field_simp [h4a_ne, h4b_ne] at hinv_eq
    exact hinv_eq.symm
  have hsign : b₁ = a₁ ∨ b₁ = -a₁ := by
    have h0 : (b₁ - a₁) * (b₁ + a₁) = 0 := by linear_combination -hsq_eq
    rcases mul_eq_zero.mp h0 with h1 | h2
    · exact Or.inl (sub_eq_zero.mp h1)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h2)
  rcases hsign with rfl | rfl
  · left
    have h0 : b₀ = a₀ := by
      dsimp only [μ] at hμ_eq
      field_simp [ha₁, h2_ne] at hμ_eq
      linear_combination hμ_eq / 2
    rw [hA_eq, hB_eq, h0]
  · right
    have h0 : b₀ = -a₀ - ((k + 1 : ℕ) : K) := by
      dsimp only [μ] at hμ_eq
      field_simp [ha₁, h2_ne] at hμ_eq
      linear_combination -hμ_eq / 2
    rw [hA_eq, hB_eq, h0]
    simp only [map_neg, map_sub]
    ring

/-- **Proposition 14.17 (100% Unconditional — Sharpness Witness for the Function-Field ATG
Polynomial Erdős–Woods Degree Sandwich at `(k, ℓ) = (2, 3)`)**:
For `A = X² - 2` and `B = X - 2` over `ℚ[X]`, `blockPolyComp 2 A = (X² - 1) X²` and
`blockPolyComp 3 B = (X - 1) X (X + 1)` have the **EXACT SAME IRREDUCIBLE FACTORS**, sharply
attaining equality `(2 - 1) · deg A + 1 = 3 = 3 · deg B` in Theorem 14.14! -/
theorem poly_erdos_woods_2_3_sharp_witness :
    let A : Polynomial ℚ := Polynomial.X ^ 2 - Polynomial.C 2
    let B : Polynomial ℚ := Polynomial.X - Polynomial.C 2
    SameIrredFactors (blockPolyComp 2 A) (blockPolyComp 3 B) ∧
    (2 - 1) * A.natDegree + 1 = 3 * B.natDegree := by
  intro A B
  have hC2 : Polynomial.C (2 : ℚ) = (2 : Polynomial ℚ) := map_ofNat Polynomial.C 2
  have hA_eq : blockPolyComp 2 A = Polynomial.X ^ 2 * (Polynomial.X - 1) * (Polynomial.X + 1) := by
    unfold blockPolyComp; dsimp only [A]
    simp [Finset.prod_range_succ, hC2]
    ring
  have hB_eq : blockPolyComp 3 B = Polynomial.X * (Polynomial.X - 1) * (Polynomial.X + 1) := by
    unfold blockPolyComp; dsimp only [B]
    simp [Finset.prod_range_succ, hC2]
    ring
  have hsame : SameIrredFactors (blockPolyComp 2 A) (blockPolyComp 3 B) := by
    intro q hq
    rw [hA_eq, hB_eq]
    constructor
    · intro h
      have h1 : q ∣ Polynomial.X ^ 2 ∨ q ∣ Polynomial.X - 1 ∨ q ∣ Polynomial.X + 1 := by
        rcases hq.prime.dvd_or_dvd h with h12 | h3
        · rcases hq.prime.dvd_or_dvd h12 with h1 | h2
          · exact Or.inl h1
          · exact Or.inr (Or.inl h2)
        · exact Or.inr (Or.inr h3)
      rcases h1 with hX2 | hXm | hXp
      · have hX := hq.prime.dvd_of_dvd_pow hX2
        exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hX _) _
      · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hXm _) _
      · exact dvd_mul_of_dvd_right hXp _
    · intro h
      have hdiv : (Polynomial.X * (Polynomial.X - 1) * (Polynomial.X + 1) : Polynomial ℚ) ∣
          Polynomial.X ^ 2 * (Polynomial.X - 1) * (Polynomial.X + 1) :=
        ⟨Polynomial.X, by ring⟩
      exact dvd_trans h hdiv
  have hdegA : A.natDegree = 2 := by
    dsimp only [A]; rw [Polynomial.natDegree_sub_C, Polynomial.natDegree_X_pow]
  have hdegB : B.natDegree = 1 := by
    dsimp only [B]; rw [Polynomial.natDegree_sub_C, Polynomial.natDegree_X]
  exact ⟨hsame, by omega⟩

end PillarIV_PolyErdosWoodsATG

end ATGBreakthroughs.Path14

