import ATGBreakthroughs.Path10_UnconditionalATG
import ATGBreakthroughs.Path11_Erdos677ATG
import ATGBreakthroughs.Path12_Erdos677Deep
import ATGBreakthroughs.Path13_ATGDeepTransferErdos677
import ATGBreakthroughs.Path14_UnconditionalATGErdos677
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-!
# Path 15: Higher-Dimensional Function-Field ATG, Core ATG Tensor Geometry, Sharp Nair–Hanson LCM & Exact `k = 8` Runge Resolutions

This module is **100% pure-Mathlib unconditional** — zero ATG conjecture hypotheses, zero ERH
hypotheses, zero Baker hypotheses, zero `sorry`s, zero custom axioms (`#print axioms` strictly
within `[propext, Classical.choice, Quot.sound]`). Every one of its **17 headline theorems**
re-exports cleanly into `ATGBreakthroughs.Unconditional`.

## Four Unconditional Pillars

### Pillar I — 100%-Unconditional Higher-Dimensional Function-Field ATG: Cartan / Vojta on `ℙ^{r-1}`
Elevates Path 10's `ℙ¹` function-field ATG (`mason_stothers`, `poly_ATG_theoremB`) to **arbitrary
projective dimension `ℙ^{r-1}` (`r ≥ 2`)** over EVERY characteristic-0 field `K`:
1. `wronskian_ne_zero_iff_linearIndependent` — Pure algebraic Wronskian nonvanishing criterion
   `wronskian g ≠ 0 ↔ LinearIndependent K g` over any `CharZero` field `K`.
2. `truncRadDeg_properties` — Exact algebraic properties of the `m`-truncated counting function
   `truncRadDeg m f := f.natDegree - (iterDerivGcd m f).natDegree`: exact coincidence at `m = 1`
   (`truncRadDeg 1 f = polyRadDeg f`), linear truncation bound `truncRadDeg m f ≤ m * polyRadDeg f`,
   and sharp power truncation bound `truncRadDeg m (f ^ n) ≤ min n m * f.natDegree`.
3. `cartan_vojta_hyperplanes_Pn` — **Cartan's Truncated Second Main Theorem / Function-Field ATG
   Vojta Theorem for Hyperplanes in General Position on `ℙ^{r-1}`**: for ALL `r ≥ 2`, `q > r`
   hyperplanes in general position, and `K`-linearly independent `g : Fin r → K[t]` with no common
   irreducible factor,
   `(q - r) · max_j deg(g_j) + r(r - 1)/2 ≤ ∑_k truncRadDeg (r - 1) (L_k)`.
4. `brownawell_masser_truncated_abc` — **Brownawell–Masser Truncated `(r + 1)`-Term Polynomial
   *abc* Theorem** (arbitrary `r ≥ 2`): `max_j deg(f_j) + r(r - 1)/2 ≤ ∑_j truncRadDeg (r - 1) (f_j)`.
5. `polynomial_fermat_waring_Pn` — **Higher-Dimensional `(r + 1)`-Term Polynomial Fermat–Catalan /
   Fermat–Waring Theorem on `ℙ^{r-1}`**: whenever `∑_j (r - 1) / m_j ≤ 1` (in particular, equal
   exponent `m ≥ r² - 1`: `r = 2 ⇒ m ≥ 3` FLT; `r = 3 ⇒ m ≥ 8` four-term Fermat), ZERO nonconstant
   linearly-independent coprime solutions to `∑_j g_j^{m_j} = 0`.
6. `polynomial_higher_sUnit_effective_bound` — **Effective `(r + 1)`-Term Polynomial `S`-Unit
   Theorem on `ℙ^{r-1}`**: `max_j deg(f_j) + r(r - 1)/2 ≤ r(r - 1) · polyRadDeg S` (and sharper
   `(r - 1) · polyRadDeg S` for pairwise coprime terms).

### Pillar II — 100%-Unconditional Core ATG Theory: General `N`-Site Convex Polygon Cauchy–Crofton & Kronecker Tensor-Power Adelic Amplification
7. `meanWidth_convex_polygon_eq_half_perimeter` — Exact **Cauchy–Crofton perimeter theorem for
   EVERY convex `N`-gon (`N ≥ 3`)**: `W(S) = (1/2) · ∑_i ‖P_{(i+1) mod N} - P_i‖₂`.
8. `meanWidth_regular_polygon_exact` — Exact regular `N`-gon ATG mean-width `N · r · sin(π / N)`
   (proving via `N = 2m → ∞` that the constant `π / 2` in `Path10.meanWidth_le_pi_div_two_mul_diam`
   is asymptotically sharp!).
9. `atg_local_loss_direct_sum_and_kronecker` — Exact **Kronecker tensor additivity** of OpenAI's
   `matrixLocalLoss` (`L(d₁ ⊗ d₂; p, λ) = L(d₁; p, λ) + L(d₂; p, λ)`), convex weighted subadditivity
   under direct sums, AND exact truncation-envelope tensor calculus (`min`-loss same-scale
   subadditivity, scale-split superadditivity, and Fenchel–Legendre dual).
10. `atg_kronecker_frobenius_and_det_exact` — Exact Kronecker matrix multiplicativity:
    `frobeniusNorm (A ⊗ B) = frobeniusNorm A * frobeniusNorm B` and `det (A ⊗ B) = det A ^ r * det B ^ q`.
11. `atg_tensor_power_adelic_amplification` — **ATG Tensor-Power Adelic Amplification Theorem**:
    exact `m`-fold Kronecker tensor power scaling of `matrixLocalLoss`, `frobeniusNorm`, and
    simultaneous adelic comparison across all primes and all scales `λ > 0`.

### Pillar III — 100%-Unconditional Sharp Nair–Hanson LCM Sandwich & Universal Erdős #677 Factor-3 Exclusion
12. `blockLcm_zero_ge_two_pow` — **Nair's Theorem (1982), Pure Algebraic Proof**: `∀ k ≥ 7, 2^k ≤ blockLcm 0 k`
    via the exact rational finite-difference identity (zero integrals!).
13. `blockLcm_zero_lt_three_pow` — **Hanson's Theorem (1972), Pure Elementary Multinomial Proof**:
    `∀ k ≥ 1, blockLcm 0 k < 3^k` via the 5-term Sylvester Egyptian fraction `1/2 + 1/3 + 1/7 + 1/43 + 1/1806 = 1`
    and pure-`ℕ` nested binomial expansion (zero Stirling's formula, zero real analysis!).
14. `erdos677_uniform_three_factor_exclusion` — **Sharp Universal Erdős #677 Factor-3 Exclusion**:
    for ALL `k ≥ 1` and ALL collisions `M(n, k) = M(m, k)` (`n < m`), proves **`m + 1 < 3 · (n + k)`**
    (sharpening Path 12's `4 · (n + k)`) AND the sharpened polynomial gap bound
    `k^(k-1) (n+1)^k ≤ 3^(2k-2) (m - n + k - 1)^(2k-1)` for all disjoint `m ≥ n + k`.

### Pillar IV — 100%-Unconditional Exact `k = 8` Runge Resolutions & Erdős–Selfridge (`k = 4, 6, 8`)
15. `erdos677_k8_exact_diff_of_squares_and_not_square` — Exact difference-of-squares identity
    `P(x, 8) = (x⁴ + 18x³ + 111x² + 270x + 204)² - 16(2x + 9)²` and complete Erdős–Selfridge
    non-squareness for `k = 4, 6, 8` (`∀ n y, P(n, k) ≠ y²`).
16. `erdos677_k8_square_ratio_explicit_bound` — Uniform **square-root-in-`p`** explicit Runge bound
    `(p + q) · (2n + 9)² < 256 p² + 42 (p + q)` (hence `(2n + 9)² < 256 p + 42`) for EVERY solution
    to `q² P(m, 8) = p² P(n, 8)` across ALL `p > q ≥ 1` (zero `tow_6`!).
17. `erdos677_k8_four_square_ratios_complete` — Complete classification of four `k = 8` square-ratio
    equations: ZERO solutions for `(1, 4)`, `(1, 16)`, `(4, 9)`, and `P(m, 8) = 9 P(n, 8) ↔ n = 0 ∧ m = 1`
    (zero disjoint solutions!).
-/

open scoped BigOperators Matrix
open Polynomial Matrix MeasureTheory
open ATGBreakthroughs.Path10 ATGBreakthroughs.Path11 ATGBreakthroughs.Path12 ATGBreakthroughs.Path13
  ATGBreakthroughs.Path14

namespace ATGBreakthroughs.Path15

/-! ============================================================================
    PILLAR I: 100%-UNCONDITIONAL HIGHER-DIMENSIONAL FUNCTION-FIELD ATG
    (WRONSKIAN CRITERION, CARTAN / VOJTA ON `ℙ^{r-1}`, BROWNAWELL–MASSER,
     HIGHER-DIMENSIONAL FERMAT–WARING & POLYNOMIAL `S`-UNITS)
    ============================================================================ -/

section PillarI_CartanVojtaPn

variable {K : Type*} [Field K] [DecidableEq K] [CharZero K]

/-- The `r × r` Wronskian matrix `((derivative^[i]) (g j))_{0 ≤ i, j < r}` of `r` polynomials. -/
noncomputable def wronskianMatrix {r : ℕ} (g : Fin r → Polynomial K) :
    Matrix (Fin r) (Fin r) (Polynomial K) :=
  Matrix.of (fun i j => (Polynomial.derivative^[i.val]) (g j))

/-- The Wronskian determinant `W(g₀, …, g_{r-1}) ∈ K[X]`. -/
noncomputable def wronskian {r : ℕ} (g : Fin r → Polynomial K) : Polynomial K :=
  (wronskianMatrix g).det

/-- Iterated derivative GCD `G_m(f) := gcd(f, f', …, f^{(m)})` in `K[X]`. -/
noncomputable def iterDerivGcd : ℕ → Polynomial K → Polynomial K
  | 0, f => f
  | m + 1, f => EuclideanDomain.gcd (iterDerivGcd m f) ((Polynomial.derivative^[m + 1]) f)

/-- The `m`-truncated radical degree (counting function `N^{(m)}(f)`) in `K[X]`:
`truncRadDeg m f := deg f - deg gcd(f, f', …, f^{(m)})`.
For `m = 1`, this coincides definitionally with `Path10.polyRadDeg f`. -/
noncomputable def truncRadDeg (m : ℕ) (f : Polynomial K) : ℕ :=
  f.natDegree - (iterDerivGcd m f).natDegree

omit [DecidableEq K] [CharZero K] in
private lemma iterDeriv_C_mul (c : K) (f : Polynomial K) (k : ℕ) :
    (Polynomial.derivative^[k]) (C c * f) = C c * (Polynomial.derivative^[k]) f := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, Polynomial.derivative_C_mul, Function.iterate_succ_apply']

omit [DecidableEq K] [CharZero K] in
private lemma iterDeriv_sum {ι : Type*} (s : Finset ι) (f : ι → Polynomial K) (k : ℕ) :
    (Polynomial.derivative^[k]) (∑ i ∈ s, f i) = ∑ i ∈ s, (Polynomial.derivative^[k]) (f i) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Function.iterate_succ_apply']

omit [DecidableEq K] in
private lemma deriv_eq_zero_iff_natDegree_eq_zero {f : Polynomial K} :
    f.derivative = 0 ↔ f.natDegree = 0 := by
  constructor
  · intro h0
    by_contra hne
    have hpos : 1 ≤ f.natDegree := Nat.pos_of_ne_zero hne
    have hf_ne : f ≠ 0 := by intro h; rw [h, Polynomial.natDegree_zero] at hne; exact hne rfl
    have hcast : ((f.natDegree - 1 : ℕ) : K) + 1 = (f.natDegree : K) := by
      exact_mod_cast Nat.sub_add_cancel hpos
    have hcoeff : f.derivative.coeff (f.natDegree - 1) = (f.natDegree : K) * f.leadingCoeff := by
      rw [Polynomial.coeff_derivative, Nat.sub_add_cancel hpos, Polynomial.leadingCoeff, hcast]
      ring
    rw [h0, Polynomial.coeff_zero] at hcoeff
    exact mul_ne_zero (Nat.cast_ne_zero.mpr hne) (Polynomial.leadingCoeff_ne_zero.mpr hf_ne)
      hcoeff.symm
  · intro h0
    rw [Polynomial.eq_C_of_natDegree_eq_zero h0, Polynomial.derivative_C]

/-- If `W ≠ 0` and `W * h' = W' * h` in `K[X]` (`CharZero K`), then `h = C c * W` for some `c : K`. -/
private lemma exists_C_mul_of_deriv_ratio_eq {W h : Polynomial K} (hW : W ≠ 0)
    (heq : W * h.derivative = W.derivative * h) :
    ∃ c : K, h = C c * W := by
  by_cases hh : h = 0
  · exact ⟨0, by simp [hh]⟩
  set g := EuclideanDomain.gcd W h with hg_def
  have hg_ne : g ≠ 0 := by
    intro h0
    have hdvd : g ∣ W := EuclideanDomain.gcd_dvd_left W h
    rw [h0, zero_dvd_iff] at hdvd
    exact hW hdvd
  rcases EuclideanDomain.gcd_dvd_left W h with ⟨a, ha⟩
  rcases EuclideanDomain.gcd_dvd_right W h with ⟨b, hb⟩
  have ha' : W = g * a := ha
  have hb' : h = g * b := hb
  have ha_ne : a ≠ 0 := fun h0 => hW (by rw [ha', h0, mul_zero])
  have hb_ne : b ≠ 0 := fun h0 => hh (by rw [hb', h0, mul_zero])
  -- `IsCoprime a b` via Bézout
  have hcop : IsCoprime a b := by
    have hbez : g = W * EuclideanDomain.gcdA W h + h * EuclideanDomain.gcdB W h :=
      EuclideanDomain.gcd_eq_gcd_ab W h
    have hmul : g * (a * EuclideanDomain.gcdA W h + b * EuclideanDomain.gcdB W h) = g * 1 := by
      calc
        g * (a * EuclideanDomain.gcdA W h + b * EuclideanDomain.gcdB W h)
            = (g * a) * EuclideanDomain.gcdA W h + (g * b) * EuclideanDomain.gcdB W h := by ring
        _ = W * EuclideanDomain.gcdA W h + h * EuclideanDomain.gcdB W h := by rw [← ha', ← hb']
        _ = g := hbez.symm
        _ = g * 1 := (mul_one g).symm
    have h1 := mul_left_cancel₀ hg_ne hmul
    exact ⟨EuclideanDomain.gcdA W h, EuclideanDomain.gcdB W h, by linear_combination h1⟩
  -- Substitute `W = g * a`, `h = g * b` into `W * h' = W' * h` to get `a * b' = a' * b`
  have hab : a * b.derivative = a.derivative * b := by
    have hw' : W.derivative = g.derivative * a + g * a.derivative := by
      rw [ha', Polynomial.derivative_mul]
    have hh' : h.derivative = g.derivative * b + g * b.derivative := by
      rw [hb', Polynomial.derivative_mul]
    have heq' : (g * a) * (g.derivative * b + g * b.derivative) =
        (g.derivative * a + g * a.derivative) * (g * b) := by
      rw [← ha', ← hb', ← hw', ← hh']; exact heq
    have h1 : g * g * (a * b.derivative) = g * g * (a.derivative * b) := by
      linear_combination heq'
    exact mul_left_cancel₀ (mul_ne_zero hg_ne hg_ne) h1
  -- Since `IsCoprime a b` and `a ∣ a' * b`, we get `a ∣ a'`, forcing `a' = 0`!
  have ha_dvd_a' : a ∣ a.derivative :=
    hcop.dvd_of_dvd_mul_right ⟨b.derivative, by linear_combination -hab⟩
  have ha'_zero : a.derivative = 0 := by
    by_contra hne
    have hle := Polynomial.natDegree_le_of_dvd ha_dvd_a' hne
    have hdeg_pos : a.natDegree ≠ 0 := fun h0 => hne (deriv_eq_zero_iff_natDegree_eq_zero.mpr h0)
    have hlt := Polynomial.natDegree_derivative_lt hdeg_pos
    omega
  have ha_deg : a.natDegree = 0 := deriv_eq_zero_iff_natDegree_eq_zero.mp ha'_zero
  have hb'_zero : b.derivative = 0 := by
    rw [ha'_zero, zero_mul] at hab
    exact (mul_eq_zero.mp hab).resolve_left ha_ne
  have hb_deg : b.natDegree = 0 := deriv_eq_zero_iff_natDegree_eq_zero.mp hb'_zero
  have haC : a = C (a.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero ha_deg
  have hbC : b = C (b.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero hb_deg
  have ha0 : a.coeff 0 ≠ 0 := fun h0 => ha_ne (by rw [haC, h0, map_zero])
  refine ⟨b.coeff 0 * (a.coeff 0)⁻¹, ?_⟩
  calc
    h = g * b := hb'
    _ = g * C (b.coeff 0) := congrArg (g * ·) hbC
    _ = C (b.coeff 0 * (a.coeff 0)⁻¹ * a.coeff 0) * g := by
      rw [mul_assoc, inv_mul_cancel₀ ha0, mul_one]; ring
    _ = C (b.coeff 0 * (a.coeff 0)⁻¹) * (g * C (a.coeff 0)) := by
      rw [map_mul]; ring
    _ = C (b.coeff 0 * (a.coeff 0)⁻¹) * (g * a) := by rw [← haC]
    _ = C (b.coeff 0 * (a.coeff 0)⁻¹) * W := by rw [← ha']

omit [DecidableEq K] [CharZero K] in
/-- Determinant of a matrix with a zero right-kernel column relation on the last column. -/
private lemma wronskian_last_row_eq_of_det_zero {r : ℕ} (M : Matrix (Fin (r + 1)) (Fin (r + 1)) (Polynomial K))
    (hdet : M.det = 0)
    (h : Fin r → Polynomial K) (W₀ : Polynomial K)
    (hW₀_eq : (Matrix.of fun i j : Fin r => M i.castSucc j.castSucc).det = W₀)
    (hW₀_ne : W₀ ≠ 0)
    (hrel : ∀ i : Fin r, ∑ j : Fin r, h j * M i.castSucc j.castSucc = W₀ * M i.castSucc (Fin.last r)) :
    ∑ j : Fin r, h j * M (Fin.last r) j.castSucc = W₀ * M (Fin.last r) (Fin.last r) := by
  let v : Fin (r + 1) → Polynomial K :=
    fun i => W₀ * M i (Fin.last r) - ∑ j : Fin r, h j * M i j.castSucc
  let N : Matrix (Fin (r + 1)) (Fin (r + 1)) (Polynomial K) := M.updateCol (Fin.last r) v
  have hN_det : N.det = W₀ * M.det := by
    have hv_eq : v = W₀ • (fun i => M i (Fin.last r)) +
        ∑ j : Fin r, (-h j) • (fun i => M i j.castSucc) := by
      ext i
      simp only [v, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_apply, neg_mul,
        Finset.sum_neg_distrib, sub_eq_add_neg]
    dsimp only [N]
    rw [hv_eq, Matrix.det_updateCol_add, Matrix.det_updateCol_smul]
    have hcol_self : M.updateCol (Fin.last r) (fun i => M i (Fin.last r)) = M := by
      ext i j; by_cases hj : j = Fin.last r <;> simp [hj]
    rw [hcol_self]
    have hsum_zero :
        (M.updateCol (Fin.last r) (∑ j : Fin r, (-h j) • (fun i => M i j.castSucc))).det = 0 := by
      have hgen : ∀ s : Finset (Fin r),
          (M.updateCol (Fin.last r) (∑ j ∈ s, (-h j) • (fun i => M i j.castSucc))).det = 0 := by
        intro s
        induction s using Finset.induction_on with
        | empty =>
          simp only [Finset.sum_empty]
          exact Matrix.det_eq_zero_of_column_eq_zero (Fin.last r) (fun i => by simp)
        | insert a s ha ih =>
          rw [Finset.sum_insert ha, Matrix.det_updateCol_add, Matrix.det_updateCol_smul, ih, add_zero]
          have hdup : (M.updateCol (Fin.last r) (fun i => M i a.castSucc)).det = 0 :=
            Matrix.det_zero_of_column_eq (i := Fin.last r) (j := a.castSucc)
              (Fin.castSucc_ne_last a).symm (fun i => by simp [Fin.castSucc_ne_last a])
          rw [hdup, mul_zero]
      exact hgen Finset.univ
    rw [hsum_zero, add_zero]
  have hv_zero : ∀ i : Fin r, v i.castSucc = 0 := fun i => by
    dsimp only [v]; exact sub_eq_zero.mpr (hrel i).symm
  have hN_det_expand : N.det = v (Fin.last r) * W₀ := by
    rw [Matrix.det_succ_column N (Fin.last r)]
    rw [Finset.sum_eq_single (Fin.last r)]
    · have hsign : (-1 : Polynomial K) ^ ((Fin.last r : ℕ) + (Fin.last r : ℕ)) = 1 := by
        rw [← two_mul, pow_mul]; norm_num
      have hsub : (N.submatrix (Fin.last r).succAbove (Fin.last r).succAbove) =
          Matrix.of (fun i j : Fin r => M i.castSucc j.castSucc) := by
        ext i j
        simp only [Matrix.submatrix_apply, Fin.succAbove_last, Matrix.of_apply, N,
          Matrix.updateCol_apply, Fin.castSucc_ne_last, ↓reduceIte]
      rw [hsign, one_mul, hsub, hW₀_eq]
      simp [N]
    · intro i _ hi
      obtain ⟨i', rfl⟩ := Fin.exists_castSucc_eq.mpr hi
      have hNi : N i'.castSucc (Fin.last r) = 0 := by simp [N, hv_zero i']
      rw [hNi, mul_zero, zero_mul]
    · intro hmem; exact absurd (Finset.mem_univ _) hmem
  have hprod0 : v (Fin.last r) * W₀ = 0 := by
    rw [← hN_det_expand, hN_det, hdet, mul_zero]
  have hvlast : v (Fin.last r) = 0 := (mul_eq_zero.mp hprod0).resolve_right hW₀_ne
  dsimp only [v] at hvlast
  exact (sub_eq_zero.mp hvlast).symm

/-- **Theorem 15.1 (100% Unconditional — Pure Algebraic Wronskian Nonvanishing Criterion)**:
Over **ANY** field `K` of characteristic `0`, for every `r : ℕ` and `g : Fin r → K[X]`,
`wronskian g ≠ 0 ↔ LinearIndependent K g`! -/
theorem wronskian_ne_zero_iff_linearIndependent {r : ℕ} (g : Fin r → Polynomial K) :
    wronskian g ≠ 0 ↔ LinearIndependent K g := by
  constructor
  · intro hW
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hmul : (wronskianMatrix g).mulVec (fun j => C (c j)) = 0 := by
      funext i
      simp only [Matrix.mulVec, dotProduct, wronskianMatrix, Matrix.of_apply, Pi.zero_apply]
      have h0 := congrArg (Polynomial.derivative^[i.val]) hc
      rw [iterDeriv_sum Finset.univ (fun j : Fin r => c j • g j) i.val] at h0
      have hzero : (Polynomial.derivative^[i.val]) (0 : Polynomial K) = 0 := by
        induction i.val with
        | zero => rfl
        | succ k ih => rw [Function.iterate_succ_apply', ih, Polynomial.derivative_zero]
      rw [hzero] at h0
      rw [← h0]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Polynomial.smul_eq_C_mul, iterDeriv_C_mul, mul_comm]
    have hWc : ∀ j : Fin r, wronskian g * C (c j) = 0 := by
      intro j
      have hadj := congrArg (fun u => ((wronskianMatrix g).adjugate.mulVec u) j) hmul
      rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec,
        Matrix.mulVec_zero] at hadj
      simpa [wronskian] using hadj
    intro j
    have hCj : C (c j) = 0 := (mul_eq_zero.mp (hWc j)).resolve_left hW
    exact Polynomial.C_eq_zero.mp hCj
  · intro hli hW0
    induction r with
    | zero =>
      have : wronskian g = 1 := by simp [wronskian, wronskianMatrix]
      exact one_ne_zero (this.symm.trans hW0)
    | succ r ih =>
      by_cases hr0 : r = 0
      · subst hr0
        have hW1 : wronskian g = g 0 := by
          simp [wronskian, wronskianMatrix]
        rw [hW1] at hW0
        exact hli.ne_zero 0 hW0
      let g' : Fin r → Polynomial K := g ∘ Fin.castSucc
      have hli' : LinearIndependent K g' := hli.comp Fin.castSucc (Fin.castSucc_injective r)
      have hW₀_ne : wronskian g' ≠ 0 := fun h0 => ih g' hli' h0
      set W₀ := wronskian g'
      set M : Matrix (Fin r) (Fin r) (Polynomial K) := wronskianMatrix g'
      let rhs : Fin r → Polynomial K := fun i => (Polynomial.derivative^[i.val]) (g (Fin.last r))
      let h : Fin r → Polynomial K := M.adjugate.mulVec rhs
      have hrel : ∀ i : Fin r, ∑ j : Fin r, h j * (Polynomial.derivative^[i.val]) (g' j) =
          W₀ * (Polynomial.derivative^[i.val]) (g (Fin.last r)) := by
        intro i
        have h1 : (M.mulVec h) i = (W₀ • rhs) i := by
          dsimp only [h]
          rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
          rfl
        simpa [Matrix.mulVec, dotProduct, M, wronskianMatrix, rhs, mul_comm] using h1
      have hrel_last : ∑ j : Fin r, h j * (Polynomial.derivative^[r]) (g' j) =
          W₀ * (Polynomial.derivative^[r]) (g (Fin.last r)) := by
        have hsub : (Matrix.of fun i j : Fin r =>
            wronskianMatrix g i.castSucc j.castSucc) = M := by
          ext i j; simp [wronskianMatrix, M, g']
        have hlast := wronskian_last_row_eq_of_det_zero (wronskianMatrix g) hW0 h W₀
          (by rw [hsub]; rfl) hW₀_ne (fun i => by simpa [wronskianMatrix, g'] using hrel i)
        simpa [wronskianMatrix, g'] using hlast
      have hrel_all : ∀ k : ℕ, k ≤ r →
          ∑ j : Fin r, h j * (Polynomial.derivative^[k]) (g' j) =
            W₀ * (Polynomial.derivative^[k]) (g (Fin.last r)) := by
        intro k hk
        by_cases hlt : k < r
        · exact hrel ⟨k, hlt⟩
        · have heq : k = r := by omega
          subst heq; exact hrel_last
      have hdiff_rel : ∀ i : Fin r,
          ∑ j : Fin r, (W₀ * (h j).derivative - W₀.derivative * h j) *
            (Polynomial.derivative^[i.val]) (g' j) = 0 := by
        intro i
        have hi_eq := hrel_all i.val (Nat.le_of_lt i.isLt)
        have hi1_eq := hrel_all (i.val + 1) i.isLt
        have hd := congrArg Polynomial.derivative hi_eq
        rw [map_sum, Polynomial.derivative_mul] at hd
        have hd_lhs : ∑ j : Fin r, (h j * (Polynomial.derivative^[i.val]) (g' j)).derivative =
            (∑ j : Fin r, (h j).derivative * (Polynomial.derivative^[i.val]) (g' j)) +
            (∑ j : Fin r, h j * (Polynomial.derivative^[i.val + 1]) (g' j)) := by
          rw [← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Polynomial.derivative_mul, Function.iterate_succ_apply']
        have hd_rhs_step : ((Polynomial.derivative^[i.val]) (g (Fin.last r))).derivative =
            (Polynomial.derivative^[i.val + 1]) (g (Fin.last r)) :=
          (Function.iterate_succ_apply' Polynomial.derivative i.val _).symm
        rw [hd_lhs, hd_rhs_step, hi1_eq] at hd
        have hhd : ∑ j : Fin r, (h j).derivative * (Polynomial.derivative^[i.val]) (g' j) =
            W₀.derivative * (Polynomial.derivative^[i.val]) (g (Fin.last r)) := by
          linear_combination hd
        calc
          ∑ j : Fin r, (W₀ * (h j).derivative - W₀.derivative * h j) *
              (Polynomial.derivative^[i.val]) (g' j)
              = W₀ * (∑ j : Fin r, (h j).derivative * (Polynomial.derivative^[i.val]) (g' j)) -
                W₀.derivative * (∑ j : Fin r, h j * (Polynomial.derivative^[i.val]) (g' j)) := by
                  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
                  refine Finset.sum_congr rfl fun j _ => by ring
          _ = W₀ * (W₀.derivative * (Polynomial.derivative^[i.val]) (g (Fin.last r))) -
                W₀.derivative * (W₀ * (Polynomial.derivative^[i.val]) (g (Fin.last r))) := by
                  rw [hhd, hi_eq]
          _ = 0 := by ring
      have hvec0 : M.mulVec (fun j => W₀ * (h j).derivative - W₀.derivative * h j) = 0 := by
        funext i
        simpa [Matrix.mulVec, dotProduct, M, wronskianMatrix, mul_comm] using hdiff_rel i
      have hratio : ∀ j : Fin r, W₀ * (h j).derivative = W₀.derivative * h j := by
        intro j
        have hadj := congrArg (fun u => (M.adjugate.mulVec u) j) hvec0
        rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec,
          Matrix.mulVec_zero] at hadj
        have hmul0 : W₀ * (W₀ * (h j).derivative - W₀.derivative * h j) = 0 := by
          simpa [W₀, wronskian, M] using hadj
        exact sub_eq_zero.mp ((mul_eq_zero.mp hmul0).resolve_left hW₀_ne)
      have hex_c : ∀ j : Fin r, ∃ c : K, h j = C c * W₀ :=
        fun j => exists_C_mul_of_deriv_ratio_eq hW₀_ne (hratio j)
      choose c hc using hex_c
      have h0 := hrel_all 0 (Nat.zero_le r)
      simp only [Function.iterate_zero, id_eq] at h0
      have hlin_mul : W₀ * (∑ j : Fin r, C (c j) * g' j - g (Fin.last r)) = 0 := by
        have hsum_eq : ∑ j : Fin r, h j * g' j = W₀ * ∑ j : Fin r, C (c j) * g' j := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => by rw [hc j]; ring
        rw [hsum_eq] at h0
        linear_combination h0
      have hlin : ∑ j : Fin r, C (c j) * g' j - g (Fin.last r) = 0 :=
        (mul_eq_zero.mp hlin_mul).resolve_left hW₀_ne
      let d : Fin (r + 1) → K := Fin.snoc c (-1)
      have hd_sum : ∑ i : Fin (r + 1), d i • g i = 0 := by
        rw [Fin.sum_univ_castSucc]
        simp only [d, Fin.snoc_castSucc, Fin.snoc_last, neg_smul, one_smul, Polynomial.smul_eq_C_mul]
        simpa [g', sub_eq_add_neg] using hlin
      have hd_zero := (Fintype.linearIndependent_iff.mp hli) d hd_sum (Fin.last r)
      simp only [d, Fin.snoc_last, neg_eq_zero, one_ne_zero] at hd_zero

/-! ### Iterated Derivative GCD & `m`-Truncated Counting Function `truncRadDeg` -/

omit [CharZero K] in
lemma iterDerivGcd_dvd_iterDeriv (m : ℕ) (f : Polynomial K) :
    ∀ i ≤ m, iterDerivGcd m f ∣ (Polynomial.derivative^[i]) f := by
  induction m with
  | zero =>
    intro i hi
    have h0 : i = 0 := by omega
    subst h0; exact dvd_refl f
  | succ m ih =>
    intro i hi
    rcases Nat.eq_or_lt_of_le hi with rfl | hlt
    · exact EuclideanDomain.gcd_dvd_right _ _
    · exact dvd_trans (EuclideanDomain.gcd_dvd_left _ _) (ih i (Nat.lt_succ_iff.mp hlt))

omit [CharZero K] in
lemma iterDerivGcd_dvd_self (m : ℕ) (f : Polynomial K) : iterDerivGcd m f ∣ f :=
  iterDerivGcd_dvd_iterDeriv m f 0 (Nat.zero_le m)

omit [CharZero K] in
lemma dvd_iterDerivGcd_iff (m : ℕ) (f d : Polynomial K) :
    d ∣ iterDerivGcd m f ↔ ∀ i ≤ m, d ∣ (Polynomial.derivative^[i]) f := by
  constructor
  · intro hd i hi
    exact dvd_trans hd (iterDerivGcd_dvd_iterDeriv m f i hi)
  · intro hall
    induction m with
    | zero => exact hall 0 le_rfl
    | succ m ih =>
      exact EuclideanDomain.dvd_gcd (ih (fun i hi => hall i (Nat.le_succ_of_le hi))) (hall (m + 1) le_rfl)

omit [CharZero K] in
lemma iterDerivGcd_ne_zero {f : Polynomial K} (hf : f ≠ 0) (m : ℕ) :
    iterDerivGcd m f ≠ 0 := by
  intro h0
  have hdvd := iterDerivGcd_dvd_self m f
  rw [h0, zero_dvd_iff] at hdvd
  exact hf hdvd

omit [CharZero K] in
lemma iterDerivGcd_natDegree_le {f : Polynomial K} (hf : f ≠ 0) (m : ℕ) :
    (iterDerivGcd m f).natDegree ≤ f.natDegree :=
  Polynomial.natDegree_le_of_dvd (iterDerivGcd_dvd_self m f) hf

omit [DecidableEq K] [CharZero K] in
private lemma pow_sub_one_dvd_deriv {p g : Polynomial K} {a : ℕ} (h : p ^ a ∣ g) :
    p ^ (a - 1) ∣ g.derivative := by
  cases a with
  | zero => simp
  | succ a =>
    rcases h with ⟨w, hw⟩
    refine ⟨((a + 1 : ℕ) : Polynomial K) * p.derivative * w + p * w.derivative, ?_⟩
    rw [hw, Polynomial.derivative_mul, Polynomial.derivative_pow]
    simp only [Nat.add_sub_cancel, Polynomial.C_eq_natCast]
    ring

omit [DecidableEq K] [CharZero K] in
private lemma pow_sub_dvd_iterDeriv {p g : Polynomial K} {e : ℕ} (h : p ^ e ∣ g) (i : ℕ) :
    p ^ (e - i) ∣ (Polynomial.derivative^[i]) g := by
  induction i with
  | zero => simpa using h
  | succ i ih =>
    rw [Function.iterate_succ_apply', Nat.sub_succ]
    exact pow_sub_one_dvd_deriv ih

omit [CharZero K] in
/-- Pure Euclidean-domain divisibility criterion in `K[X]`: if every irreducible power `p ^ e`
dividing `A` also divides `B ≠ 0`, then `A ∣ B`. -/
private lemma poly_dvd_of_irred_pow_dvd {A B : Polynomial K} (hB : B ≠ 0)
    (h : ∀ p : Polynomial K, Irreducible p → ∀ e : ℕ, p ^ e ∣ A → p ^ e ∣ B) :
    A ∣ B := by
  classical
  by_cases hA0 : A = 0
  · exfalso
    have hX : Irreducible (X : Polynomial K) := Polynomial.irreducible_X
    have hdvd : (X : Polynomial K) ^ (B.natDegree + 1) ∣ B :=
      h X hX (B.natDegree + 1) (by rw [hA0]; exact dvd_zero _)
    have hle := Polynomial.natDegree_le_of_dvd hdvd hB
    rw [Polynomial.natDegree_X_pow] at hle
    omega
  have hstrong : ∀ d : ℕ, ∀ A B : Polynomial K, A.natDegree = d → A ≠ 0 → B ≠ 0 →
      (∀ p : Polynomial K, Irreducible p → ∀ e : ℕ, p ^ e ∣ A → p ^ e ∣ B) → A ∣ B := by
    intro d
    induction d using Nat.strong_induction_on with
    | h d ih =>
      intro A B hAd hA hB hall
      by_cases hu : IsUnit A
      · exact hu.dvd
      · obtain ⟨p, hp_irr, hp_dvd⟩ := WfDvdMonoid.exists_irreducible_factor hu hA
        have hp_deg : 1 ≤ p.natDegree := by
          by_contra hlt
          have h0 : p.natDegree = 0 := by omega
          apply hp_irr.not_isUnit
          rw [Polynomial.eq_C_of_natDegree_eq_zero h0]
          exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr (fun hc => hp_irr.ne_zero (by
            rw [Polynomial.eq_C_of_natDegree_eq_zero h0, hc, map_zero])))
        have hex_max : ∃ e : ℕ, 1 ≤ e ∧ p ^ e ∣ A ∧ ¬ p ^ (e + 1) ∣ A := by
          have hbdd : ∀ k : ℕ, p ^ k ∣ A → k ≤ A.natDegree := by
            intro k hk
            have hle := Polynomial.natDegree_le_of_dvd hk hA
            rw [Polynomial.natDegree_pow] at hle
            have : k * 1 ≤ k * p.natDegree := Nat.mul_le_mul_left k hp_deg
            omega
          let S : Finset ℕ := (Finset.Icc 1 A.natDegree).filter (fun k => p ^ k ∣ A)
          have hS_ne : S.Nonempty := by
            refine ⟨1, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_rfl, hbdd 1 (by simpa using hp_dvd)⟩,
              by simpa using hp_dvd⟩⟩
          have hmax_mem := Finset.mem_filter.mp (Finset.max'_mem S hS_ne)
          refine ⟨S.max' hS_ne, (Finset.mem_Icc.mp hmax_mem.1).1, hmax_mem.2, ?_⟩
          intro hsucc
          have hle_deg := hbdd (S.max' hS_ne + 1) hsucc
          have h1 : 1 ≤ S.max' hS_ne + 1 := by omega
          have hmem : S.max' hS_ne + 1 ∈ S :=
            Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨h1, hle_deg⟩, hsucc⟩
          have hle_max := Finset.le_max' S _ hmem
          omega
        obtain ⟨e, he1, hpe_A, hpe1_A⟩ := hex_max
        have hpe_B : p ^ e ∣ B := hall p hp_irr e hpe_A
        rcases hpe_A with ⟨A₁, hA₁⟩
        rcases hpe_B with ⟨B₁, hB₁⟩
        have hA₁_ne : A₁ ≠ 0 := fun h0 => hA (by rw [hA₁, h0, mul_zero])
        have hB₁_ne : B₁ ≠ 0 := fun h0 => hB (by rw [hB₁, h0, mul_zero])
        have hp_not_A₁ : ¬ p ∣ A₁ := by
          intro hq
          rcases hq with ⟨w, hw⟩
          exact hpe1_A ⟨w, by rw [hA₁, hw, pow_succ]; ring⟩
        have hA₁_deg : A₁.natDegree < d := by
          have hdeg := Polynomial.natDegree_mul (pow_ne_zero e hp_irr.ne_zero) hA₁_ne
          rw [← hA₁, Polynomial.natDegree_pow] at hdeg
          have hpos : 1 ≤ e * p.natDegree := Nat.mul_pos (by omega) (by omega)
          omega
        have hA₁_dvd_B₁ : A₁ ∣ B₁ := by
          apply ih A₁.natDegree hA₁_deg A₁ B₁ rfl hA₁_ne hB₁_ne
          intro q hq_irr k hqk_A₁
          by_cases hk0 : k = 0
          · subst hk0; simp
          by_cases hqp : Associated q p
          · exfalso
            have hq_A₁ : q ∣ A₁ := dvd_trans (dvd_pow_self q hk0) hqk_A₁
            exact hp_not_A₁ (dvd_trans hqp.symm.dvd hq_A₁)
          · have hqk_A : q ^ k ∣ A := dvd_trans hqk_A₁ ⟨p ^ e, by rw [hA₁]; ring⟩
            have hqk_B : q ^ k ∣ B := hall q hq_irr k hqk_A
            rw [hB₁] at hqk_B
            have hcop_qp : IsCoprime q p := by
              have hnot : ¬ q ∣ p := by
                intro hq_p
                rcases hq_p with ⟨u, hu⟩
                have hu_unit : IsUnit u := (hp_irr.isUnit_or_isUnit hu).resolve_left hq_irr.not_isUnit
                exact hqp ⟨hu_unit.unit, hu.symm⟩
              exact hq_irr.coprime_iff_not_dvd.mpr hnot
            exact (hcop_qp.pow_left.pow_right).dvd_of_dvd_mul_left hqk_B
        rcases hA₁_dvd_B₁ with ⟨w, hw⟩
        exact ⟨w, by rw [hB₁, hA₁, hw]; ring⟩
  exact hstrong A.natDegree A B rfl hA0 hB h

/-- **Theorem 15.2 (100% Unconditional — Exact Algebraic Properties of `truncRadDeg`)**:
For every nonzero `f ∈ K[X]` (`CharZero K`) and every `m, n : ℕ`:
1. `truncRadDeg 1 f = polyRadDeg f` (exact coincidence at truncation level `1`);
2. `truncRadDeg m f ≤ f.natDegree`;
3. `truncRadDeg m f ≤ m * polyRadDeg f` (via `f ∣ (radPoly f)^m * iterDerivGcd m f`);
4. `truncRadDeg m (f ^ n) ≤ min n m * f.natDegree`. -/
theorem truncRadDeg_properties {f : Polynomial K} (hf : f ≠ 0) (m n : ℕ) :
    truncRadDeg 1 f = polyRadDeg f ∧
    truncRadDeg m f ≤ f.natDegree ∧
    truncRadDeg m f ≤ m * polyRadDeg f ∧
    truncRadDeg m (f ^ n) ≤ min n m * f.natDegree := by
  refine ⟨rfl, Nat.sub_le _ _, ?_, ?_⟩
  · -- Part 3: `f ∣ (radPoly f)^m * iterDerivGcd m f`
    have hrad_ne : Path10.radPoly f ≠ 0 := Path10.radPoly_ne_zero hf
    have hG_ne : iterDerivGcd m f ≠ 0 := iterDerivGcd_ne_zero hf m
    have hdvd : f ∣ Path10.radPoly f ^ m * iterDerivGcd m f := by
      apply poly_dvd_of_irred_pow_dvd (mul_ne_zero (pow_ne_zero m hrad_ne) hG_ne)
      intro p hp_irr e hpe_f
      by_cases he0 : e = 0
      · subst he0; simp
      have hp_f : p ∣ f := dvd_trans (dvd_pow_self p he0) hpe_f
      have hp_rad : p ∣ Path10.radPoly f :=
        (Path10.irreducible_dvd_radPoly_iff hf hp_irr).1.mpr hp_f
      have hpm_rad : p ^ m ∣ Path10.radPoly f ^ m := pow_dvd_pow_of_dvd hp_rad m
      by_cases hem : e ≤ m
      · exact dvd_trans (pow_dvd_pow p hem) (dvd_mul_of_dvd_left hpm_rad _)
      · have hpe_G : p ^ (e - m) ∣ iterDerivGcd m f := by
          rw [dvd_iterDerivGcd_iff]
          intro i hi
          exact dvd_trans (pow_dvd_pow p (by omega : e - m ≤ e - i)) (pow_sub_dvd_iterDeriv hpe_f i)
        have he_split : e = m + (e - m) := by omega
        rw [he_split, pow_add]
        exact mul_dvd_mul hpm_rad hpe_G
    have hle := Polynomial.natDegree_le_of_dvd hdvd (mul_ne_zero (pow_ne_zero m hrad_ne) hG_ne)
    rw [Polynomial.natDegree_mul (pow_ne_zero m hrad_ne) hG_ne, Polynomial.natDegree_pow] at hle
    have hrad_deg : (Path10.radPoly f).natDegree = polyRadDeg f := by
      have hmul := Path10.radPoly_mul_gcd' hf
      have hdeg := Polynomial.natDegree_mul hrad_ne (Path10.gcd_deriv_ne_zero hf)
      rw [hmul] at hdeg
      unfold polyRadDeg; omega
    rw [hrad_deg] at hle
    unfold truncRadDeg; omega
  · -- Part 4: `f ^ (n - m) ∣ iterDerivGcd m (f ^ n)`
    have hfn_ne : f ^ n ≠ 0 := pow_ne_zero n hf
    have hG_ne : iterDerivGcd m (f ^ n) ≠ 0 := iterDerivGcd_ne_zero hfn_ne m
    have hdvd : f ^ (n - m) ∣ iterDerivGcd m (f ^ n) := by
      rw [dvd_iterDerivGcd_iff]
      intro i hi
      exact dvd_trans (pow_dvd_pow f (by omega : n - m ≤ n - i))
        (pow_sub_dvd_iterDeriv (dvd_refl (f ^ n)) i)
    have hle := Polynomial.natDegree_le_of_dvd hdvd hG_ne
    rw [Polynomial.natDegree_pow] at hle
    unfold truncRadDeg
    rw [Polynomial.natDegree_pow]
    have hmin : n - (n - m) = min n m := by omega
    calc
      n * f.natDegree - (iterDerivGcd m (f ^ n)).natDegree
          ≤ n * f.natDegree - (n - m) * f.natDegree := Nat.sub_le_sub_left hle _
      _ = (n - (n - m)) * f.natDegree := (Nat.sub_mul n (n - m) f.natDegree).symm
      _ = min n m * f.natDegree := by rw [hmin]

/-! ### Wronskian Structural Lemmas for Cartan / Vojta on `ℙ^{r-1}` -/

omit [DecidableEq K] [CharZero K] in
/-- Wronskian transformation law under a constant linear change of variables `M : Matrix (Fin r) (Fin r) K`. -/
private lemma wronskian_linear_transform {r : ℕ} (M : Matrix (Fin r) (Fin r) K)
    (g : Fin r → Polynomial K) :
    wronskian (fun i => ∑ j : Fin r, C (M i j) * g j) = wronskian g * C M.det := by
  have hmat : wronskianMatrix (fun i => ∑ j : Fin r, C (M i j) * g j) =
      wronskianMatrix g * (Polynomial.C.mapMatrix M)ᵀ := by
    apply Matrix.ext
    intro i b
    simp only [wronskianMatrix, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply,
      RingHom.mapMatrix_apply, Matrix.map_apply]
    rw [iterDeriv_sum (Finset.univ : Finset (Fin r)) (fun j : Fin r => C (M b j) * g j) i.val]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [iterDeriv_C_mul, mul_comm]
  unfold wronskian
  rw [hmat, Matrix.det_mul, Matrix.det_transpose, RingHom.map_det]

omit [DecidableEq K] in
/-- Degree upper bound on the Wronskian: if `wronskian h ≠ 0`, then
`(wronskian h).natDegree + r * (r - 1) / 2 ≤ ∑ j : Fin r, (h j).natDegree`. -/
private lemma natDegree_wronskian_le {r : ℕ} (h : Fin r → Polynomial K) :
    (wronskian h).natDegree + r * (r - 1) / 2 ≤ ∑ j : Fin r, (h j).natDegree ∨ wronskian h = 0 := by
  by_cases hW0 : wronskian h = 0
  · exact Or.inr hW0
  left
  have hiter_deg : ∀ (k : ℕ) (f : Polynomial K),
      (Polynomial.derivative^[k]) f ≠ 0 →
        ((Polynomial.derivative^[k]) f).natDegree + k ≤ f.natDegree := by
    intro k
    induction k with
    | zero => intro f _; simp
    | succ k ih =>
      intro f hne
      rw [Function.iterate_succ_apply'] at hne ⊢
      have hk_ne : (Polynomial.derivative^[k]) f ≠ 0 := by
        intro h0; rw [h0, Polynomial.derivative_zero] at hne; exact hne rfl
      have h1 := ih f hk_ne
      have hdeg_pos : ((Polynomial.derivative^[k]) f).natDegree ≠ 0 :=
        fun h0 => hne (deriv_eq_zero_iff_natDegree_eq_zero.mpr h0)
      have hlt := Polynomial.natDegree_derivative_lt hdeg_pos
      omega
  have hsum_fin : ∑ i : Fin r, i.val = r * (r - 1) / 2 := by
    rw [Fin.sum_univ_eq_sum_range (fun n => n) r, Finset.sum_range_id]
  have hdet_eq : wronskian h = ∑ σ : Equiv.Perm (Fin r),
      (Equiv.Perm.sign σ) • ∏ i : Fin r, (Polynomial.derivative^[(σ i).val]) (h i) := by
    unfold wronskian wronskianMatrix
    rw [Matrix.det_apply]
    refine Finset.sum_congr rfl fun σ _ => ?_
    simp [Matrix.of_apply]
  have hterm : ∀ σ : Equiv.Perm (Fin r),
      ((Equiv.Perm.sign σ) • ∏ i : Fin r, (Polynomial.derivative^[(σ i).val]) (h i)).natDegree ≤
        ∑ j : Fin r, (h j).natDegree - r * (r - 1) / 2 := by
    intro σ
    set P := ∏ i : Fin r, (Polynomial.derivative^[(σ i).val]) (h i)
    have hsmul_le : ((Equiv.Perm.sign σ) • P).natDegree ≤ P.natDegree := by
      rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h1 | h1
      · rw [h1]; simp
      · rw [h1]; simp
    refine le_trans hsmul_le ?_
    by_cases hP0 : P = 0
    · rw [hP0, Polynomial.natDegree_zero]; exact Nat.zero_le _
    · have hfac_ne : ∀ i : Fin r, (Polynomial.derivative^[(σ i).val]) (h i) ≠ 0 := fun i h0 =>
        hP0 (Finset.prod_eq_zero (Finset.mem_univ i) h0)
      rw [Polynomial.natDegree_prod _ _ (fun i _ => hfac_ne i)]
      have hsum_le :
          (∑ i : Fin r, ((Polynomial.derivative^[(σ i).val]) (h i)).natDegree) +
            ∑ i : Fin r, (σ i).val ≤ ∑ i : Fin r, (h i).natDegree := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_le_sum fun i _ => hiter_deg (σ i).val (h i) (hfac_ne i)
      have hperm : ∑ i : Fin r, (σ i).val = ∑ j : Fin r, j.val :=
        Equiv.sum_comp σ (fun j : Fin r => j.val)
      rw [hperm, hsum_fin] at hsum_le
      omega
  have hdeg_le : (wronskian h).natDegree ≤ ∑ j : Fin r, (h j).natDegree - r * (r - 1) / 2 := by
    rw [hdet_eq]
    exact Polynomial.natDegree_sum_le_of_forall_le _ _ (fun σ _ => hterm σ)
  have hex_nz : ∃ σ : Equiv.Perm (Fin r),
      ∏ i : Fin r, (Polynomial.derivative^[(σ i).val]) (h i) ≠ 0 := by
    by_contra hall0
    push Not at hall0
    apply hW0
    rw [hdet_eq]
    exact Finset.sum_eq_zero fun σ _ => by rw [hall0 σ, smul_zero]
  obtain ⟨σ₀, hσ₀⟩ := hex_nz
  have hfac_ne₀ : ∀ i : Fin r, (Polynomial.derivative^[(σ₀ i).val]) (h i) ≠ 0 := fun i h0 =>
    hσ₀ (Finset.prod_eq_zero (Finset.mem_univ i) h0)
  have hsum_ge : r * (r - 1) / 2 ≤ ∑ j : Fin r, (h j).natDegree := by
    have h1 : ∑ i : Fin r, (σ₀ i).val ≤ ∑ i : Fin r, (h i).natDegree :=
      Finset.sum_le_sum fun i _ => by
        have := hiter_deg (σ₀ i).val (h i) (hfac_ne₀ i); omega
    rw [Equiv.sum_comp σ₀ (fun j : Fin r => j.val), hsum_fin] at h1
    exact h1
  omega

omit [CharZero K] in
/-- Column-factoring divisibility of the Wronskian:
`∏ j : Fin r, iterDerivGcd (r - 1) (h j) ∣ wronskian h`. -/
private lemma prod_iterDerivGcd_dvd_wronskian {r : ℕ} (h : Fin r → Polynomial K) :
    ∏ j : Fin r, iterDerivGcd (r - 1) (h j) ∣ wronskian h := by
  have hdvd : ∀ i j : Fin r,
      ∃ q : Polynomial K, (Polynomial.derivative^[i.val]) (h j) = q * iterDerivGcd (r - 1) (h j) := by
    intro i j
    rcases iterDerivGcd_dvd_iterDeriv (r - 1) (h j) i.val (Nat.le_pred_of_lt i.isLt) with ⟨q, hq⟩
    exact ⟨q, by rw [hq, mul_comm]⟩
  choose B hB using hdvd
  let BM : Matrix (Fin r) (Fin r) (Polynomial K) := Matrix.of B
  have hmat : wronskianMatrix h = BM * Matrix.diagonal (fun j => iterDerivGcd (r - 1) (h j)) := by
    ext i j
    simp only [wronskianMatrix, Matrix.of_apply, Matrix.mul_diagonal, BM, hB i j]
  refine ⟨BM.det, ?_⟩
  unfold wronskian
  rw [hmat, Matrix.det_mul, Matrix.det_diagonal, mul_comm]

/-- **Theorem 15.3 (100% Unconditional Function-Field ATG — Cartan's Truncated Second Main Theorem
/ Vojta's Conjecture for Hyperplanes in General Position on `ℙ^{r-1}`)**:
Over **ANY** field `K` of characteristic `0`, for EVERY `r ≥ 2`, EVERY `q > r` hyperplanes
`H : Fin q → Fin r → K` in **general position** (every injective `σ : Fin r → Fin q` has nonzero
`r × r` determinant `(Matrix.of fun i j => H (σ i) j).det ≠ 0`), and EVERY `K`-linearly independent
tuple `g : Fin r → K[X]` with no common irreducible divisor (`∀ p, Irreducible p → ∃ j, ¬ p ∣ g j`):
$$(q - r) \cdot \max_{j} \deg(g_j) + \frac{r(r - 1)}{2} \;\le\; \sum_{k : \operatorname{Fin} q} \operatorname{truncRadDeg}(r - 1,\, L_k)$$
where `L k = ∑ j, C (H k j) * g j`. -/
theorem cartan_vojta_hyperplanes_Pn {r q : ℕ} (hr : 2 ≤ r) (hq : r < q)
    (H : Fin q → Fin r → K)
    (hGP : ∀ σ : Fin r → Fin q, Function.Injective σ →
      (Matrix.of (fun i j : Fin r => H (σ i) j)).det ≠ 0)
    (g : Fin r → Polynomial K) (hli : LinearIndependent K g)
    (hcop : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin r, ¬ p ∣ g j) :
    let L : Fin q → Polynomial K := fun k => ∑ j : Fin r, C (H k j) * g j
    (q - r) * (Finset.univ.sup fun j : Fin r => (g j).natDegree) + r * (r - 1) / 2 ≤
      ∑ k : Fin q, truncRadDeg (r - 1) (L k) := by
  classical
  intro L
  set W := wronskian g
  have hW_ne : W ≠ 0 := (wronskian_ne_zero_iff_linearIndependent g).mpr hli
  set G : Fin q → Polynomial K := fun k => iterDerivGcd (r - 1) (L k)
  have hL_ne : ∀ k : Fin q, L k ≠ 0 := by
    intro k h0
    have hfin_ext : ∃ I : Finset (Fin q), {k} ⊆ I ∧ I.card = r :=
      Finset.exists_superset_card_eq (s := ({k} : Finset (Fin q))) (n := r)
        (by simp; omega) (by simp; omega)
    obtain ⟨I, hkI, hIcard⟩ := hfin_ext
    let eI : Fin r ≃ I := (finCongr hIcard.symm).trans I.equivFin.symm
    let σ : Fin r → Fin q := fun i => (eI i).val
    have hσ_inj : Function.Injective σ := fun a b h => eI.injective (Subtype.ext h)
    have hdet_ne : (Matrix.of fun i j => H (σ i) j).det ≠ 0 := hGP σ hσ_inj
    have hk_in : ∃ i₀ : Fin r, σ i₀ = k := by
      refine ⟨eI.symm ⟨k, hkI (Finset.mem_singleton_self k)⟩, ?_⟩
      simp [σ]
    obtain ⟨i₀, hi₀⟩ := hk_in
    have hrow_zero : ∀ j : Fin r, H k j = 0 := by
      have hlin : ∑ j : Fin r, H k j • g j = 0 := by
        simpa [L, Polynomial.smul_eq_C_mul] using h0
      exact (Fintype.linearIndependent_iff.mp hli) (fun j => H k j) hlin
    exact hdet_ne (Matrix.det_eq_zero_of_row_eq_zero i₀ fun j => by
      simp [hi₀, hrow_zero j])
  have hG_ne : ∀ k : Fin q, G k ≠ 0 := fun k => iterDerivGcd_ne_zero (hL_ne k) (r - 1)
  have hcramer : ∀ (σ : Fin r → Fin q), Function.Injective σ →
      let M : Matrix (Fin r) (Fin r) K := Matrix.of fun i j => H (σ i) j
      ∀ j : Fin r, C M.det * g j = ∑ i : Fin r, C (M.adjugate j i) * L (σ i) := by
    intro σ _ M j
    have hsum : ∑ i : Fin r, C (M.adjugate j i) * L (σ i) =
        ∑ l : Fin r, C ((M.adjugate * M) j l) * g l := by
      simp only [L, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [Matrix.mul_apply, map_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => ?_
      dsimp only [M, Matrix.of_apply]
      rw [map_mul]; ring
    rw [hsum, Matrix.adjugate_mul]
    rw [Finset.sum_eq_single j]
    · simp
    · intro l _ hlj
      simp [hlj.symm]
    · intro hmem; exact absurd (Finset.mem_univ j) hmem
  -- STEP 1: Finite places — `∏ k : Fin q, G k ∣ W`!
  have hprodG_dvd_W : ∏ k : Fin q, G k ∣ W := by
    apply poly_dvd_of_irred_pow_dvd hW_ne
    intro p hp_irr e hpe_prod
    let Sp : Finset (Fin q) := Finset.univ.filter (fun k : Fin q => p ∣ G k)
    have hSp_lt : Sp.card < r := by
      by_contra hge
      push Not at hge
      obtain ⟨J, hJsub, hJcard⟩ := Finset.exists_subset_card_eq hge
      let eJ : Fin r ≃ J := (finCongr hJcard.symm).trans J.equivFin.symm
      let σ : Fin r → Fin q := fun i => (eJ i).val
      have hσ_inj : Function.Injective σ := fun a b h => eJ.injective (Subtype.ext h)
      let M : Matrix (Fin r) (Fin r) K := Matrix.of fun i j => H (σ i) j
      have hdet_ne : M.det ≠ 0 := hGP σ hσ_inj
      obtain ⟨j₀, hj₀⟩ := hcop p hp_irr
      apply hj₀
      have hC_dvd : p ∣ C M.det * g j₀ := by
        rw [hcramer σ hσ_inj j₀]
        refine Finset.dvd_sum fun i _ => ?_
        have hi_mem : σ i ∈ Sp := hJsub (eJ i).property
        have hp_G : p ∣ G (σ i) := (Finset.mem_filter.mp hi_mem).2
        exact dvd_mul_of_dvd_right (dvd_trans hp_G (iterDerivGcd_dvd_self (r - 1) (L (σ i)))) _
      have hC_unit : IsUnit (C M.det) := Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hdet_ne)
      rcases hC_unit.exists_left_inv with ⟨u, hu⟩
      have : g j₀ = u * (C M.det * g j₀) := by rw [← mul_assoc, hu, one_mul]
      rw [this]
      exact dvd_mul_of_dvd_right hC_dvd u
    obtain ⟨I, hSpI, hIcard⟩ := Finset.exists_superset_card_eq (s := Sp) (n := r)
      (Nat.le_of_lt hSp_lt) (by simp; omega)
    let eI : Fin r ≃ I := (finCongr hIcard.symm).trans I.equivFin.symm
    let σ : Fin r → Fin q := fun i => (eI i).val
    have hσ_inj : Function.Injective σ := fun a b h => eI.injective (Subtype.ext h)
    have hsplit : ∏ k : Fin q, G k = (∏ k ∈ I, G k) * (∏ k ∈ Iᶜ, G k) :=
      (Finset.prod_mul_prod_compl I G).symm
    have hcop_compl : IsCoprime p (∏ k ∈ Iᶜ, G k) := by
      refine IsCoprime.prod_right fun k hk => ?_
      have hk_not_I : k ∉ I := Finset.mem_compl.mp hk
      have hk_not_Sp : k ∉ Sp := fun h => hk_not_I (hSpI h)
      have hp_not_G : ¬ p ∣ G k := fun hd => hk_not_Sp (Finset.mem_filter.mpr ⟨Finset.mem_univ k, hd⟩)
      exact hp_irr.coprime_iff_not_dvd.mpr hp_not_G
    rw [hsplit] at hpe_prod
    have hpe_I : p ^ e ∣ ∏ k ∈ I, G k := (hcop_compl.pow_left).dvd_of_dvd_mul_right hpe_prod
    have hprodI_eq : ∏ k ∈ I, G k = ∏ i : Fin r, G (σ i) := by
      rw [← Finset.prod_coe_sort I G]
      symm
      exact Fintype.prod_equiv eI _ _ (fun _ => rfl)
    rw [hprodI_eq] at hpe_I
    have hG_dvd_WL : ∏ i : Fin r, G (σ i) ∣ wronskian (L ∘ σ) :=
      prod_iterDerivGcd_dvd_wronskian (L ∘ σ)
    have hWL_eq : wronskian (L ∘ σ) = W * C (Matrix.of fun i j => H (σ i) j).det :=
      wronskian_linear_transform (Matrix.of fun i j => H (σ i) j) g
    have hdet_ne : (Matrix.of fun i j => H (σ i) j).det ≠ 0 := hGP σ hσ_inj
    have hpe_WC : p ^ e ∣ W * C (Matrix.of fun i j => H (σ i) j).det :=
      dvd_trans hpe_I (hWL_eq ▸ hG_dvd_WL)
    have hC_unit : IsUnit (C (Matrix.of fun i j => H (σ i) j).det) :=
      Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hdet_ne)
    rcases hC_unit.exists_right_inv with ⟨u, hu⟩
    have : W = (W * C (Matrix.of fun i j => H (σ i) j).det) * u := by rw [mul_assoc, hu, mul_one]
    rw [this]
    exact dvd_mul_of_dvd_left hpe_WC u
  have hsumG_le_W : ∑ k : Fin q, (G k).natDegree ≤ W.natDegree := by
    have hle := Polynomial.natDegree_le_of_dvd hprodG_dvd_W hW_ne
    rwa [Polynomial.natDegree_prod _ _ (fun k _ => hG_ne k)] at hle
  -- STEP 2: Infinite place — at most `r - 1` of `L k` can have `deg (L k) < H_max`!
  set H_max := Finset.univ.sup (fun j : Fin r => (g j).natDegree)
  have hL_deg_le : ∀ k : Fin q, (L k).natDegree ≤ H_max := by
    intro k
    refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun j _ => ?_
    exact le_trans (Polynomial.natDegree_C_mul_le _ _)
      (Finset.le_sup (f := fun j : Fin r => (g j).natDegree) (Finset.mem_univ j))
  let Sinf : Finset (Fin q) := Finset.univ.filter (fun k => (L k).natDegree < H_max)
  have hSinf_lt : Sinf.card < r := by
    by_contra hge
    push Not at hge
    have hH_pos : 0 < H_max := by
      have hne : Sinf.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨k₀, hk₀⟩ := hne
      have hlt := (Finset.mem_filter.mp hk₀).2
      omega
    obtain ⟨J, hJsub, hJcard⟩ := Finset.exists_subset_card_eq hge
    let eJ : Fin r ≃ J := (finCongr hJcard.symm).trans J.equivFin.symm
    let σ : Fin r → Fin q := fun i => (eJ i).val
    have hσ_inj : Function.Injective σ := fun a b h => eJ.injective (Subtype.ext h)
    let M : Matrix (Fin r) (Fin r) K := Matrix.of fun i j => H (σ i) j
    have hdet_ne : M.det ≠ 0 := hGP σ hσ_inj
    have hall_lt : ∀ j : Fin r, (g j).natDegree < H_max := by
      intro j
      have heq := hcramer σ hσ_inj j
      have hdeg_lhs : (C M.det * g j).natDegree = (g j).natDegree :=
        Polynomial.natDegree_C_mul hdet_ne
      rw [← hdeg_lhs, heq]
      have hle_sum : (∑ i : Fin r, C (M.adjugate j i) * L (σ i)).natDegree ≤ H_max - 1 := by
        refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun i _ => ?_
        have hi_lt : (L (σ i)).natDegree < H_max := (Finset.mem_filter.mp (hJsub (eJ i).property)).2
        exact le_trans (Polynomial.natDegree_C_mul_le _ _) (by omega)
      dsimp only [M] at hle_sum
      omega
    have hsup_lt : H_max ≤ H_max - 1 :=
      Finset.sup_le fun j _ => Nat.le_sub_one_of_lt (hall_lt j)
    omega
  obtain ⟨Iinf, hSinfI, hIinf_card⟩ := Finset.exists_superset_card_eq (s := Sinf) (n := r)
    (Nat.le_of_lt hSinf_lt) (by simp; omega)
  let eInf : Fin r ≃ Iinf := (finCongr hIinf_card.symm).trans Iinf.equivFin.symm
  let σInf : Fin r → Fin q := fun i => (eInf i).val
  have hσInf_inj : Function.Injective σInf := fun a b h => eInf.injective (Subtype.ext h)
  have hdetInf_ne : (Matrix.of fun i j => H (σInf i) j).det ≠ 0 := hGP σInf hσInf_inj
  have hWInf_eq : wronskian (L ∘ σInf) = W * C (Matrix.of fun i j => H (σInf i) j).det :=
    wronskian_linear_transform (Matrix.of fun i j => H (σInf i) j) g
  have hWInf_ne : wronskian (L ∘ σInf) ≠ 0 := by
    rw [hWInf_eq]; exact mul_ne_zero hW_ne (Polynomial.C_ne_zero.mpr hdetInf_ne)
  have hWInf_deg : (wronskian (L ∘ σInf)).natDegree = W.natDegree := by
    rw [hWInf_eq, mul_comm, Polynomial.natDegree_C_mul hdetInf_ne]
  have hW_ub : W.natDegree + r * (r - 1) / 2 ≤ ∑ k ∈ Iinf, (L k).natDegree := by
    have h1 := (natDegree_wronskian_le (L ∘ σInf)).resolve_right hWInf_ne
    rw [hWInf_deg] at h1
    have hsum_eq : ∑ i : Fin r, (L (σInf i)).natDegree = ∑ k ∈ Iinf, (L k).natDegree := by
      rw [← Finset.sum_coe_sort Iinf (fun k => (L k).natDegree)]
      exact Fintype.sum_equiv eInf _ _ (fun _ => rfl)
    dsimp only [Function.comp_apply] at h1
    rwa [hsum_eq] at h1
  have hcompl_sum : ∑ k ∈ Iinfᶜ, (L k).natDegree = (q - r) * H_max := by
    have hcard : Iinfᶜ.card = q - r := by
      rw [Finset.card_compl, Fintype.card_fin, hIinf_card]
    calc
      ∑ k ∈ Iinfᶜ, (L k).natDegree = ∑ _k ∈ Iinfᶜ, H_max := by
        refine Finset.sum_congr rfl fun k hk => ?_
        have hk_not_S : k ∉ Sinf := fun h => (Finset.mem_compl.mp hk) (hSinfI h)
        have hnot_lt : ¬ (L k).natDegree < H_max :=
          fun hlt => hk_not_S (Finset.mem_filter.mpr ⟨Finset.mem_univ k, hlt⟩)
        have hle := hL_deg_le k
        omega
      _ = Iinfᶜ.card * H_max := by simp
      _ = (q - r) * H_max := by rw [hcard]
  have hsumL_split : ∑ k : Fin q, (L k).natDegree =
      (∑ k ∈ Iinf, (L k).natDegree) + (q - r) * H_max := by
    rw [← hcompl_sum, Finset.sum_add_sum_compl]
  have hsum_trunc :
      (∑ k : Fin q, truncRadDeg (r - 1) (L k)) + ∑ k : Fin q, (G k).natDegree =
        ∑ k : Fin q, (L k).natDegree := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    unfold truncRadDeg
    exact Nat.sub_add_cancel (iterDerivGcd_natDegree_le (hL_ne k) (r - 1))
  omega

/-- **Theorem 15.4 (100% Unconditional — Brownawell–Masser Truncated `(r + 1)`-Term Polynomial
*abc* Theorem on `ℙ^{r-1}`)**:
For EVERY `r ≥ 2` and `f : Fin (r + 1) → K[X]` summing to `0` (`∑ j, f j = 0`), with
`f ∘ Fin.castSucc` `K`-linearly independent and no common irreducible factor across all `f j`:
$$\max_{j} \deg(f_j) + \frac{r(r - 1)}{2} \;\le\; \sum_{j : \operatorname{Fin}(r + 1)} \operatorname{truncRadDeg}(r - 1,\, f_j) \;\le\; (r - 1) \sum_{j : \operatorname{Fin}(r + 1)} \operatorname{polyRadDeg}(f_j).$$ -/
theorem brownawell_masser_truncated_abc {r : ℕ} (hr : 2 ≤ r)
    (f : Fin (r + 1) → Polynomial K)
    (hsum : ∑ j : Fin (r + 1), f j = 0)
    (hli : LinearIndependent K (f ∘ Fin.castSucc))
    (hcop : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin (r + 1), ¬ p ∣ f j) :
    (Finset.univ.sup fun j : Fin (r + 1) => (f j).natDegree) + r * (r - 1) / 2 ≤
        ∑ j : Fin (r + 1), truncRadDeg (r - 1) (f j) ∧
      ∑ j : Fin (r + 1), truncRadDeg (r - 1) (f j) ≤
        (r - 1) * ∑ j : Fin (r + 1), polyRadDeg (f j) := by
  let g : Fin r → Polynomial K := f ∘ Fin.castSucc
  let H : Fin (r + 1) → Fin r → K := fun k j =>
    if hk : k.val < r then (if ⟨k.val, hk⟩ = j then (1 : K) else 0) else -1
  have hL_eq : ∀ k : Fin (r + 1), (∑ j : Fin r, C (H k j) * g j) = f k := by
    intro k
    by_cases hk : k.val < r
    · have hk_eq : k = (⟨k.val, hk⟩ : Fin r).castSucc := Fin.ext rfl
      rw [Finset.sum_eq_single (⟨k.val, hk⟩ : Fin r)]
      · simp [H, hk, g, ← hk_eq]
      · intro j _ hj
        simp [H, hk, hj.symm]
      · intro hmem; exact absurd (Finset.mem_univ _) hmem
    · have hk_last : k = Fin.last r := Fin.ext (by have := k.isLt; simp only [Fin.val_last]; omega)
      have hsum_cast : ∑ j : Fin r, g j + f (Fin.last r) = 0 := by
        simpa [g, Fin.sum_univ_castSucc] using hsum
      rw [hk_last]
      calc
        ∑ j : Fin r, C (H (Fin.last r) j) * g j
            = -(∑ j : Fin r, g j) := by
              rw [← Finset.sum_neg_distrib]
              refine Finset.sum_congr rfl fun j _ => by simp [H]
        _ = f (Fin.last r) := by linear_combination -hsum_cast
  have hGP : ∀ σ : Fin r → Fin (r + 1), Function.Injective σ →
      (Matrix.of fun i j : Fin r => H (σ i) j).det ≠ 0 := by
    intro σ hσ_inj hdet0
    obtain ⟨v, hv_ne, hv_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet0
    have hv_zero_of_hit : ∀ i : Fin r, (h : (σ i).val < r) → v ⟨(σ i).val, h⟩ = 0 := by
      intro i hi
      have hrow := congrFun hv_ker i
      simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.zero_apply] at hrow
      rw [Finset.sum_eq_single (⟨(σ i).val, hi⟩ : Fin r)] at hrow
      · simpa [H, hi] using hrow
      · intro j _ hj; simp [H, hi, hj.symm]
      · intro hmem; exact absurd (Finset.mem_univ _) hmem
    by_cases hlast : ∃ i₀ : Fin r, σ i₀ = Fin.last r
    · obtain ⟨i₀, hi₀⟩ := hlast
      let hit : Finset (Fin r) := Finset.univ.filter (fun j : Fin r => ∃ i : Fin r, σ i = j.castSucc)
      have hhit_card : hit.card = r - 1 := by
        let s : Finset (Fin r) := Finset.univ.erase i₀
        have hs_card : s.card = r - 1 := by simp [s]
        have hbij : hit = s.image (fun i =>
            if hi : (σ i).val < r then ⟨(σ i).val, hi⟩ else ⟨0, by omega⟩) := by
          ext j
          simp only [hit, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image, s,
            Finset.mem_erase, and_true]
          constructor
          · rintro ⟨i, hi⟩
            refine ⟨i, fun heq => ?_, ?_⟩
            · rw [heq, hi₀] at hi
              exact (Fin.castSucc_ne_last j) hi.symm
            · simp [hi]
          · rintro ⟨i, hne, hj⟩
            have hlt : (σ i).val < r := by
              have hne_last : σ i ≠ Fin.last r := fun h => hne (hσ_inj (h.trans hi₀.symm))
              have := (σ i).isLt
              have : (σ i).val ≠ r := fun hv => hne_last (Fin.ext hv)
              omega
            simp only [hlt, ↓reduceDIte] at hj
            exact ⟨i, Fin.ext (by rw [← hj]; rfl)⟩
        rw [hbij, Finset.card_image_of_injOn, hs_card]
        intro a ha b hb hab
        have ha' : (σ a).val < r := by
          have hne : σ a ≠ Fin.last r := fun h => (Finset.mem_erase.mp ha).1 (hσ_inj (h.trans hi₀.symm))
          have := (σ a).isLt
          have : (σ a).val ≠ r := fun hv => hne (Fin.ext hv)
          omega
        have hb' : (σ b).val < r := by
          have hne : σ b ≠ Fin.last r := fun h => (Finset.mem_erase.mp hb).1 (hσ_inj (h.trans hi₀.symm))
          have := (σ b).isLt
          have : (σ b).val ≠ r := fun hv => hne (Fin.ext hv)
          omega
        simp only [ha', hb', ↓reduceDIte, Fin.mk.injEq] at hab
        exact hσ_inj (Fin.ext hab)
      have hcompl_card : hitᶜ.card = 1 := by
        rw [Finset.card_compl, Fintype.card_fin, hhit_card]; omega
      obtain ⟨jstar, hjstar⟩ := Finset.card_eq_one.mp hcompl_card
      have hv_hit : ∀ j : Fin r, j ≠ jstar → v j = 0 := by
        intro j hne
        have hj_hit : j ∈ hit := by
          by_contra hnot
          have hj_c : j ∈ hitᶜ := Finset.mem_compl.mpr hnot
          rw [hjstar, Finset.mem_singleton] at hj_c
          exact hne hj_c
        obtain ⟨i, hi⟩ := (Finset.mem_filter.mp hj_hit).2
        have hlt : (σ i).val < r := by rw [hi]; exact j.isLt
        have h1 := hv_zero_of_hit i hlt
        have heq_idx : (⟨(σ i).val, hlt⟩ : Fin r) = j := Fin.ext (by simp [hi])
        rwa [heq_idx] at h1
      have hrow0 := congrFun hv_ker i₀
      simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, Pi.zero_apply, hi₀] at hrow0
      rw [Finset.sum_eq_single jstar] at hrow0
      · have hvstar : v jstar = 0 := by simpa [H] using hrow0
        exact hv_ne (funext fun j => if h : j = jstar then h ▸ hvstar else hv_hit j h)
      · intro j _ hne; rw [hv_hit j hne, mul_zero]
      · intro hmem; exact absurd (Finset.mem_univ _) hmem
    · push Not at hlast
      have hlt_all : ∀ i : Fin r, (σ i).val < r := fun i => by
        have hne : σ i ≠ Fin.last r := hlast i
        have := (σ i).isLt
        have : (σ i).val ≠ r := fun hv => hne (Fin.ext hv)
        omega
      let τ : Fin r → Fin r := fun i => ⟨(σ i).val, hlt_all i⟩
      have hτ_inj : Function.Injective τ := fun a b h =>
        hσ_inj (Fin.ext (by simpa [τ] using congrArg Fin.val h))
      have hτ_surj : Function.Surjective τ := Finite.injective_iff_surjective.mp hτ_inj
      exact hv_ne (funext fun j => by
        obtain ⟨i, hi⟩ := hτ_surj j
        rw [← hi]
        exact hv_zero_of_hit i (hlt_all i))
  have hcop_g : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin r, ¬ p ∣ g j := by
    intro p hp_irr
    by_contra hall
    push Not at hall
    obtain ⟨k₀, hk₀⟩ := hcop p hp_irr
    apply hk₀
    rw [← hL_eq k₀]
    exact Finset.dvd_sum fun j _ => dvd_mul_of_dvd_right (hall j) _
  have hcartan := cartan_vojta_hyperplanes_Pn hr (Nat.lt_succ_self r) H hGP g hli hcop_g
  dsimp only at hcartan
  rw [show r.succ - r = 1 by omega, one_mul] at hcartan
  simp only [hL_eq] at hcartan
  have hsup_eq : (Finset.univ.sup fun j : Fin (r + 1) => (f j).natDegree) =
      (Finset.univ.sup fun j : Fin r => (g j).natDegree) := by
    apply le_antisymm
    · refine Finset.sup_le fun k _ => ?_
      rw [← hL_eq k]
      refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun j _ => ?_
      exact le_trans (Polynomial.natDegree_C_mul_le _ _)
        (Finset.le_sup (f := fun j : Fin r => (g j).natDegree) (Finset.mem_univ j))
    · refine Finset.sup_le fun j _ => ?_
      exact Finset.le_sup (f := fun k : Fin (r + 1) => (f k).natDegree) (Finset.mem_univ j.castSucc)
  have hf_ne : ∀ k : Fin (r + 1), f k ≠ 0 := by
    intro k h0
    by_cases hk : k.val < r
    · have hk_eq : k = (⟨k.val, hk⟩ : Fin r).castSucc := Fin.ext rfl
      exact hli.ne_zero ⟨k.val, hk⟩ (by simpa [g, ← hk_eq] using h0)
    · have hk_last : k = Fin.last r := Fin.ext (by have := k.isLt; simp only [Fin.val_last]; omega)
      rw [Fin.sum_univ_castSucc, ← hk_last, h0, add_zero] at hsum
      have := (Fintype.linearIndependent_iff.mp hli) (fun _ => (1 : K))
        (by simpa [g] using hsum) ⟨0, by omega⟩
      exact one_ne_zero this
  rw [hsup_eq]
  refine ⟨hcartan, ?_⟩
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun k _ => (truncRadDeg_properties (hf_ne k) (r - 1) 1).2.2.1

/-- **Theorem 15.5 (100% Unconditional — Higher-Dimensional `(r + 1)`-Term Polynomial
Fermat–Catalan / Fermat–Waring Theorem on `ℙ^{r-1}`)**:
Over **ANY** field `K` of characteristic `0`, for EVERY `r ≥ 2`, exponents `m : Fin (r + 1) → ℕ`
with `∀ j, 1 ≤ m j` and `∑ j, ((r - 1 : ℕ) : ℝ) / (m j : ℝ) ≤ 1` (for instance, equal exponent
`m ≥ r² - 1`: `r = 2 ⇒ m ≥ 3` Polynomial FLT; `r = 3 ⇒ m ≥ 8` four-term Fermat!), there are
**ZERO** tuples `g : Fin (r + 1) → K[X]` satisfying `∑ j, (g j) ^ (m j) = 0`,
`LinearIndependent K (fun j : Fin r => (g j.castSucc) ^ (m j.castSucc))`, and no common
irreducible divisor across all `g j`! -/
theorem polynomial_fermat_waring_Pn {r : ℕ} (hr : 2 ≤ r)
    (m : Fin (r + 1) → ℕ) (hm : ∀ j, 1 ≤ m j)
    (hexp : ∑ j : Fin (r + 1), ((r - 1 : ℕ) : ℝ) / (m j : ℝ) ≤ 1)
    (g : Fin (r + 1) → Polynomial K)
    (hsum : ∑ j : Fin (r + 1), (g j) ^ (m j) = 0)
    (hli : LinearIndependent K (fun j : Fin r => (g j.castSucc) ^ (m j.castSucc)))
    (hcop : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin (r + 1), ¬ p ∣ g j) : False := by
  let f : Fin (r + 1) → Polynomial K := fun j => (g j) ^ (m j)
  have hcop_f : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin (r + 1), ¬ p ∣ f j := by
    intro p hp_irr
    obtain ⟨j, hj⟩ := hcop p hp_irr
    exact ⟨j, fun hd => hj (hp_irr.prime.dvd_of_dvd_pow hd)⟩
  have hbm := (brownawell_masser_truncated_abc hr f hsum hli hcop_f).1
  set D : ℕ := Finset.univ.sup fun j : Fin (r + 1) => (f j).natDegree
  have hg_ne : ∀ j : Fin (r + 1), g j ≠ 0 := by
    intro j h0
    have hmj_ne : m j ≠ 0 := by have := hm j; omega
    have hf0 : f j = 0 := by simp [f, h0, zero_pow hmj_ne]
    by_cases hj : j.val < r
    · have hj_eq : j = (⟨j.val, hj⟩ : Fin r).castSucc := Fin.ext rfl
      exact hli.ne_zero ⟨j.val, hj⟩ (by simpa [f, ← hj_eq] using hf0)
    · have hj_last : j = Fin.last r := Fin.ext (by have := j.isLt; simp only [Fin.val_last]; omega)
      have hsum' : ∑ i : Fin r, f i.castSucc + f j = 0 := by
        rw [hj_last]; simpa [f] using (Fin.sum_univ_castSucc f ▸ hsum)
      rw [hf0, add_zero] at hsum'
      have := (Fintype.linearIndependent_iff.mp hli) (fun _ => (1 : K))
        (by simpa [f] using hsum') ⟨0, by omega⟩
      exact one_ne_zero this
  have hstep : ∀ j : Fin (r + 1),
      (truncRadDeg (r - 1) (f j) : ℝ) ≤ (((r - 1 : ℕ) : ℝ) / (m j : ℝ)) * (D : ℝ) := by
    intro j
    have htr : truncRadDeg (r - 1) (f j) ≤ (r - 1) * (g j).natDegree := by
      have h1 := (truncRadDeg_properties (hg_ne j) (r - 1) (m j)).2.2.2
      exact le_trans h1 (Nat.mul_le_mul_right _ (min_le_right _ _))
    have hdeg_le : m j * (g j).natDegree ≤ D := by
      have hle : (f j).natDegree ≤ D :=
        Finset.le_sup (f := fun j : Fin (r + 1) => (f j).natDegree) (Finset.mem_univ j)
      simpa [f, Polynomial.natDegree_pow] using hle
    have hmj_pos : (0 : ℝ) < (m j : ℝ) := Nat.cast_pos.mpr (hm j)
    rw [div_mul_eq_mul_div, le_div_iff₀ hmj_pos]
    have htr_R : (truncRadDeg (r - 1) (f j) : ℝ) ≤ ((r - 1 : ℕ) : ℝ) * ((g j).natDegree : ℝ) := by
      exact_mod_cast htr
    have hdeg_R : (m j : ℝ) * ((g j).natDegree : ℝ) ≤ (D : ℝ) := by
      exact_mod_cast hdeg_le
    nlinarith
  have hsum_R : (∑ j : Fin (r + 1), (truncRadDeg (r - 1) (f j) : ℝ)) ≤ (D : ℝ) := by
    calc
      ∑ j : Fin (r + 1), (truncRadDeg (r - 1) (f j) : ℝ)
          ≤ ∑ j : Fin (r + 1), (((r - 1 : ℕ) : ℝ) / (m j : ℝ)) * (D : ℝ) :=
            Finset.sum_le_sum fun j _ => hstep j
      _ = (∑ j : Fin (r + 1), ((r - 1 : ℕ) : ℝ) / (m j : ℝ)) * (D : ℝ) :=
            (Finset.sum_mul _ _ _).symm
      _ ≤ 1 * (D : ℝ) := mul_le_mul_of_nonneg_right hexp (Nat.cast_nonneg D)
      _ = (D : ℝ) := one_mul _
  have hbm_R : (D : ℝ) + ((r * (r - 1) / 2 : ℕ) : ℝ) ≤
      ∑ j : Fin (r + 1), (truncRadDeg (r - 1) (f j) : ℝ) := by
    exact_mod_cast hbm
  have hr_pos : 1 ≤ r * (r - 1) / 2 := by
    have : 2 ≤ r * (r - 1) := by
      rcases r with _ | _ | r'
      · omega
      · omega
      · simp only [Nat.add_sub_cancel]; nlinarith
    omega
  have hr_pos_R : (1 : ℝ) ≤ ((r * (r - 1) / 2 : ℕ) : ℝ) := by exact_mod_cast hr_pos
  linarith

/-- **Theorem 15.6 (100% Unconditional — Effective `(r + 1)`-Term Polynomial `S`-Unit Theorem
on `ℙ^{r-1}`)**:
For EVERY `r ≥ 2`, `f : Fin (r + 1) → K[X]` summing to `0` (`f ∘ Fin.castSucc` `K`-linearly
independent, no common irreducible factor), and nonzero `S ∈ K[X]` divisible by every irreducible
factor of every `f j`:
1. `max_j deg(f_j) + r(r - 1)/2 ≤ r(r - 1) · polyRadDeg S ≤ r(r - 1) · deg S` (in general);
2. If the `f j` are pairwise coprime, the sharper bound
   `max_j deg(f_j) + r(r - 1)/2 ≤ (r - 1) · polyRadDeg S ≤ (r - 1) · deg S` holds! -/
theorem polynomial_higher_sUnit_effective_bound {r : ℕ} (hr : 2 ≤ r)
    (f : Fin (r + 1) → Polynomial K) (S : Polynomial K) (hS : S ≠ 0)
    (hsum : ∑ j : Fin (r + 1), f j = 0)
    (hli : LinearIndependent K (f ∘ Fin.castSucc))
    (hcop : ∀ p : Polynomial K, Irreducible p → ∃ j : Fin (r + 1), ¬ p ∣ f j)
    (hsupp : ∀ j : Fin (r + 1), ∀ p : Polynomial K, Irreducible p → p ∣ f j → p ∣ S) :
    (Finset.univ.sup fun j : Fin (r + 1) => (f j).natDegree) + r * (r - 1) / 2 ≤
        r * (r - 1) * polyRadDeg S ∧
      ((∀ i j : Fin (r + 1), i ≠ j → IsCoprime (f i) (f j)) →
        (Finset.univ.sup fun j : Fin (r + 1) => (f j).natDegree) + r * (r - 1) / 2 ≤
          (r - 1) * polyRadDeg S) := by
  have hbm := brownawell_masser_truncated_abc hr f hsum hli hcop
  have hf_ne : ∀ j : Fin (r + 1), f j ≠ 0 := by
    intro j h0
    by_cases hj : j.val < r
    · have hj_eq : j = (⟨j.val, hj⟩ : Fin r).castSucc := Fin.ext rfl
      exact hli.ne_zero ⟨j.val, hj⟩ (by simpa [← hj_eq] using h0)
    · have hj_last : j = Fin.last r := Fin.ext (by have := j.isLt; simp only [Fin.val_last]; omega)
      rw [Fin.sum_univ_castSucc, ← hj_last, h0, add_zero] at hsum
      exact one_ne_zero ((Fintype.linearIndependent_iff.mp hli) (fun _ => (1 : K))
        (by simpa using hsum) ⟨0, by omega⟩)
  -- `∏ j, radPoly (f j) ∣ radPoly S ^ r` because at every irreducible `p`, at most `r` of `f j` are divisible by `p`!
  have hrad_deg_eq : ∀ g : Polynomial K, g ≠ 0 → (Path10.radPoly g).natDegree = polyRadDeg g := by
    intro g hg
    have hmul := Path10.radPoly_mul_gcd' hg
    have hdeg := Polynomial.natDegree_mul (Path10.radPoly_ne_zero hg) (Path10.gcd_deriv_ne_zero hg)
    rw [hmul] at hdeg
    unfold polyRadDeg; omega
  have hprod_dvd : ∏ j : Fin (r + 1), Path10.radPoly (f j) ∣ Path10.radPoly S ^ r := by
    apply poly_dvd_of_irred_pow_dvd (pow_ne_zero r (Path10.radPoly_ne_zero hS))
    intro p hp_irr e hpe
    by_cases he0 : e = 0
    · subst he0; simp
    -- Since each `radPoly (f j)` is squarefree, `p^2` never divides any factor, and by `hcop`
    -- at least one factor is not divisible by `p`, so `e ≤ r` AND `p ∣ radPoly S`!
    obtain ⟨j₀, hj₀⟩ := hcop p hp_irr
    have hnot_j₀ : ¬ p ∣ Path10.radPoly (f j₀) := fun hd =>
      hj₀ ((Path10.irreducible_dvd_radPoly_iff (hf_ne j₀) hp_irr).1.mp hd)
    -- Every `j` with `p ∣ radPoly (f j)` satisfies `p ∣ S`, hence `p ∣ radPoly S`, and `¬ p^2 ∣ radPoly (f j)`
    have hp_radS : p ∣ Path10.radPoly S := by
      have hp_prod : p ∣ ∏ j : Fin (r + 1), Path10.radPoly (f j) :=
        dvd_trans (dvd_pow_self p he0) hpe
      obtain ⟨j₁, _, hj₁⟩ := hp_irr.prime.exists_mem_finset_dvd hp_prod
      have hp_fj1 : p ∣ f j₁ := (Path10.irreducible_dvd_radPoly_iff (hf_ne j₁) hp_irr).1.mp hj₁
      exact (Path10.irreducible_dvd_radPoly_iff hS hp_irr).1.mpr (hsupp j₁ p hp_irr hp_fj1)
    -- Bound `e ≤ r`: split off `j₀`, and for every `j ≠ j₀` write `radPoly (f j) = p * u` or coprime
    have he_le : e ≤ r := by
      -- For every `j ≠ j₀`, either `p ∣ radPoly (f j)` (multiplicity 1) or `IsCoprime p (radPoly (f j))`
      have hfactor : ∀ s : Finset (Fin (r + 1)), j₀ ∉ s →
          ∀ k : ℕ, p ^ k ∣ ∏ j ∈ s, Path10.radPoly (f j) → k ≤ s.card := by
        intro s
        induction s using Finset.induction_on with
        | empty =>
          intro _ k hk
          simp only [Finset.prod_empty] at hk
          by_contra hk0
          exact hp_irr.not_isUnit (isUnit_of_dvd_one (dvd_trans (dvd_pow_self p (by omega)) hk))
        | insert a s ha ih =>
          intro hj₀_not k hk
          rw [Finset.prod_insert ha] at hk
          have hj₀_s : j₀ ∉ s := fun h => hj₀_not (Finset.mem_insert_of_mem h)
          by_cases hpa : p ∣ Path10.radPoly (f a)
          · rcases hpa with ⟨u, hu⟩
            have hp_not_u : ¬ p ∣ u := fun hpu => by
              have hsq : p * p ∣ Path10.radPoly (f a) := by
                rcases hpu with ⟨v, hv⟩; exact ⟨v, by rw [hu, hv]; ring⟩
              exact hp_irr.not_isUnit (Path10.squarefree_radPoly (hf_ne a) p hsq)
            cases k with
            | zero => exact Nat.zero_le _
            | succ k' =>
              rw [hu, pow_succ', mul_assoc] at hk
              have hk' : p ^ k' ∣ u * ∏ j ∈ s, Path10.radPoly (f j) :=
                (mul_dvd_mul_iff_left hp_irr.ne_zero).mp hk
              have hk'_s : p ^ k' ∣ ∏ j ∈ s, Path10.radPoly (f j) :=
                ((hp_irr.coprime_iff_not_dvd.mpr hp_not_u).pow_left).dvd_of_dvd_mul_left hk'
              have := ih hj₀_s k' hk'_s
              rw [Finset.card_insert_of_notMem ha]; omega
          · have hk_s : p ^ k ∣ ∏ j ∈ s, Path10.radPoly (f j) :=
              ((hp_irr.coprime_iff_not_dvd.mpr hpa).pow_left).dvd_of_dvd_mul_left hk
            have := ih hj₀_s k hk_s
            rw [Finset.card_insert_of_notMem ha]; omega
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j₀)] at hpe
      have hpe_erase : p ^ e ∣ ∏ j ∈ Finset.univ.erase j₀, Path10.radPoly (f j) :=
        ((hp_irr.coprime_iff_not_dvd.mpr hnot_j₀).pow_left).dvd_of_dvd_mul_left hpe
      have hle := hfactor (Finset.univ.erase j₀) (Finset.notMem_erase j₀ _) e hpe_erase
      simpa using hle
    exact dvd_trans (pow_dvd_pow p he_le) (pow_dvd_pow_of_dvd hp_radS r)
  have hsum_rad_le : ∑ j : Fin (r + 1), polyRadDeg (f j) ≤ r * polyRadDeg S := by
    have hle := Polynomial.natDegree_le_of_dvd hprod_dvd (pow_ne_zero r (Path10.radPoly_ne_zero hS))
    rw [Polynomial.natDegree_prod _ _ (fun j _ => Path10.radPoly_ne_zero (hf_ne j)),
      Polynomial.natDegree_pow, hrad_deg_eq S hS] at hle
    have heq : ∑ j : Fin (r + 1), (Path10.radPoly (f j)).natDegree =
        ∑ j : Fin (r + 1), polyRadDeg (f j) :=
      Finset.sum_congr rfl fun j _ => hrad_deg_eq (f j) (hf_ne j)
    omega
  constructor
  · have h1 := le_trans hbm.1 hbm.2
    have h2 : (r - 1) * ∑ j : Fin (r + 1), polyRadDeg (f j) ≤ r * (r - 1) * polyRadDeg S := by
      have := Nat.mul_le_mul_left (r - 1) hsum_rad_le
      calc
        (r - 1) * ∑ j : Fin (r + 1), polyRadDeg (f j) ≤ (r - 1) * (r * polyRadDeg S) := this
        _ = r * (r - 1) * polyRadDeg S := by ring
    exact le_trans h1 h2
  · intro hpair
    -- Pairwise coprime: `∏ j, radPoly (f j) ∣ radPoly S`!
    have hprod_dvd1 : ∏ j : Fin (r + 1), Path10.radPoly (f j) ∣ Path10.radPoly S := by
      apply poly_dvd_of_irred_pow_dvd (Path10.radPoly_ne_zero hS)
      intro p hp_irr e hpe
      by_cases he0 : e = 0
      · subst he0; simp
      have hp_prod : p ∣ ∏ j : Fin (r + 1), Path10.radPoly (f j) :=
        dvd_trans (dvd_pow_self p he0) hpe
      obtain ⟨j₁, _, hj₁⟩ := hp_irr.prime.exists_mem_finset_dvd hp_prod
      have hp_fj1 : p ∣ f j₁ := (Path10.irreducible_dvd_radPoly_iff (hf_ne j₁) hp_irr).1.mp hj₁
      have hp_radS : p ∣ Path10.radPoly S :=
        (Path10.irreducible_dvd_radPoly_iff hS hp_irr).1.mpr (hsupp j₁ p hp_irr hp_fj1)
      -- Since pairwise coprime, `p` divides NO OTHER `f j` (`j ≠ j₁`)!
      have hcop_other : IsCoprime p (∏ j ∈ Finset.univ.erase j₁, Path10.radPoly (f j)) := by
        refine IsCoprime.prod_right fun j hj => ?_
        have hne : j₁ ≠ j := (Finset.mem_erase.mp hj).1.symm
        apply hp_irr.coprime_iff_not_dvd.mpr
        intro hp_radj
        have hp_fj : p ∣ f j := (Path10.irreducible_dvd_radPoly_iff (hf_ne j) hp_irr).1.mp hp_radj
        exact hp_irr.not_isUnit ((hpair j₁ j hne).isUnit_of_dvd' hp_fj1 hp_fj)
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j₁)] at hpe
      have hpe_j1 : p ^ e ∣ Path10.radPoly (f j₁) :=
        (hcop_other.pow_left).dvd_of_dvd_mul_right hpe
      have he_le1 : e ≤ 1 := by
        by_contra hgt
        have hsq : p * p ∣ Path10.radPoly (f j₁) := by
          have : p ^ 2 ∣ p ^ e := pow_dvd_pow p (by omega)
          simpa [sq] using dvd_trans this hpe_j1
        exact hp_irr.not_isUnit (Path10.squarefree_radPoly (hf_ne j₁) p hsq)
      have he1 : e = 1 := by omega
      subst he1; simpa using hp_radS
    have hsum_rad_le1 : ∑ j : Fin (r + 1), polyRadDeg (f j) ≤ polyRadDeg S := by
      have hle := Polynomial.natDegree_le_of_dvd hprod_dvd1 (Path10.radPoly_ne_zero hS)
      rw [Polynomial.natDegree_prod _ _ (fun j _ => Path10.radPoly_ne_zero (hf_ne j)),
        hrad_deg_eq S hS] at hle
      have heq : ∑ j : Fin (r + 1), (Path10.radPoly (f j)).natDegree =
          ∑ j : Fin (r + 1), polyRadDeg (f j) :=
        Finset.sum_congr rfl fun j _ => hrad_deg_eq (f j) (hf_ne j)
      omega
    exact le_trans (le_trans hbm.1 hbm.2) (Nat.mul_le_mul_left (r - 1) hsum_rad_le1)

end PillarI_CartanVojtaPn

/-! ============================================================================
    PILLAR II: 100%-UNCONDITIONAL CORE ATG THEORY — GENERAL `N`-SITE CONVEX
    POLYGON CAUCHY–CROFTON PERIMETER & KRONECKER TENSOR-POWER ADELIC AMPLIFICATION
    ============================================================================ -/

section PillarII_CoreATGTensorGeometry

/-- Next cyclic vertex index `(i + 1) mod N` in `Fin N`. -/
def cyclicNext {N : ℕ} (hN : 0 < N) (i : Fin N) : Fin N :=
  ⟨(i.val + 1) % N, Nat.mod_lt _ hN⟩

/-- 2D signed cross product `u₁ v₂ - u₂ v₁`. -/
def cross2D (u v : ℝ × ℝ) : ℝ := u.1 * v.2 - u.2 * v.1

/-- Cyclic convex-order predicate for an `N`-gon `P : Fin N → ℝ × ℝ`: every strictly increasing
quadruple `i < j < k < ℓ` has intersecting diagonals `P i P k` and `P j P ℓ`. -/
def IsConvexCyclicPolygon {N : ℕ} (P : Fin N → ℝ × ℝ) : Prop :=
  ∀ i j k l : Fin N, i < j → j < k → k < l →
    ∃ t s : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ 0 ≤ s ∧ s ≤ 1 ∧
      t • P i + (1 - t) • P k = s • P j + (1 - s) • P l

/-- Pointwise cyclic unimodal perimeter identity: if `a : Fin N → ℝ` satisfies the diagonal-interval
overlap condition on every strictly increasing quadruple, then
`∑ i : Fin N, |a (cyclicNext i) - a i| = 2 * (max a - min a)`. -/
private lemma cyclic_abs_diff_sum_eq_two_mul_span {N : ℕ} (hN : 3 ≤ N)
    (a : Fin N → ℝ)
    (hover : ∀ i j k l : Fin N, i < j → j < k → k < l →
      min (a i) (a k) ≤ max (a j) (a l) ∧ min (a j) (a l) ≤ max (a i) (a k)) :
    let hne : (Finset.univ : Finset (Fin N)).Nonempty := ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
    (∑ i : Fin N, |a (cyclicNext (by omega) i) - a i|) =
      2 * (Finset.univ.sup' hne a - Finset.univ.inf' hne a) := by
  intro hne
  have hN0 : 0 < N := by omega
  have hshift_over : ∀ (shift : ℕ),
      let b : Fin N → ℝ := fun i => a ⟨(i.val + shift) % N, Nat.mod_lt _ hN0⟩
      ∀ i j k l : Fin N, i < j → j < k → k < l →
        min (b i) (b k) ≤ max (b j) (b l) ∧ min (b j) (b l) ≤ max (b i) (b k) := by
    intro shift b i j k l hij hjk hkl
    let p : Fin 4 → Fin N := ![⟨(i.val + shift) % N, Nat.mod_lt _ hN0⟩,
      ⟨(j.val + shift) % N, Nat.mod_lt _ hN0⟩,
      ⟨(k.val + shift) % N, Nat.mod_lt _ hN0⟩,
      ⟨(l.val + shift) % N, Nat.mod_lt _ hN0⟩]
    set s := shift % N with hs_def
    have hs : s < N := Nat.mod_lt shift hN0
    have hmod : ∀ x : Fin N, (x.val + shift) % N = (x.val + s) % N := fun x => by
      rw [Nat.add_mod x.val shift, ← hs_def, Nat.add_mod x.val s, Nat.mod_eq_of_lt hs]
    have hval : ∀ x : Fin N, (x.val + s) % N = if x.val + s < N then x.val + s else x.val + s - N := by
      intro x
      split_ifs with hlt
      · exact Nat.mod_eq_of_lt hlt
      · have hlt2 : x.val + s - N < N := by have := x.isLt; omega
        rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt hlt2]
    have hp0 : (p 0).val = (i.val + s) % N := hmod i
    have hp1 : (p 1).val = (j.val + s) % N := hmod j
    have hp2 : (p 2).val = (k.val + s) % N := hmod k
    have hp3 : (p 3).val = (l.val + s) % N := hmod l
    have hbi : b i = a (p 0) := rfl
    have hbj : b j = a (p 1) := rfl
    have hbk : b k = a (p 2) := rfl
    have hbl : b l = a (p 3) := rfl
    rw [hbi, hbj, hbk, hbl]
    by_cases h3 : l.val + s < N
    · have hlt01 : p 0 < p 1 := by
        change (p 0).val < (p 1).val; rw [hp0, hp1, hval, hval]; split_ifs <;> omega
      have hlt12 : p 1 < p 2 := by
        change (p 1).val < (p 2).val; rw [hp1, hp2, hval, hval]; split_ifs <;> omega
      have hlt23 : p 2 < p 3 := by
        change (p 2).val < (p 3).val; rw [hp2, hp3, hval, hval]; split_ifs <;> omega
      exact hover (p 0) (p 1) (p 2) (p 3) hlt01 hlt12 hlt23
    · by_cases h2 : k.val + s < N
      · have hlt30 : p 3 < p 0 := by
          change (p 3).val < (p 0).val; rw [hp3, hp0, hval, hval]; split_ifs <;> omega
        have hlt01 : p 0 < p 1 := by
          change (p 0).val < (p 1).val; rw [hp0, hp1, hval, hval]; split_ifs <;> omega
        have hlt12 : p 1 < p 2 := by
          change (p 1).val < (p 2).val; rw [hp1, hp2, hval, hval]; split_ifs <;> omega
        have h := hover (p 3) (p 0) (p 1) (p 2) hlt30 hlt01 hlt12
        exact ⟨by simpa [min_comm, max_comm] using h.2, by simpa [min_comm, max_comm] using h.1⟩
      · by_cases h1 : j.val + s < N
        · have hlt23 : p 2 < p 3 := by
            change (p 2).val < (p 3).val; rw [hp2, hp3, hval, hval]; split_ifs; omega
          have hlt30 : p 3 < p 0 := by
            change (p 3).val < (p 0).val; rw [hp3, hp0, hval, hval]; split_ifs <;> omega
          have hlt01 : p 0 < p 1 := by
            change (p 0).val < (p 1).val; rw [hp0, hp1, hval, hval]; split_ifs <;> omega
          have h := hover (p 2) (p 3) (p 0) (p 1) hlt23 hlt30 hlt01
          exact ⟨by simpa [min_comm, max_comm] using h.1, by simpa [min_comm, max_comm] using h.2⟩
        · by_cases h0 : i.val + s < N
          · have hlt12 : p 1 < p 2 := by
              change (p 1).val < (p 2).val; rw [hp1, hp2, hval, hval]; split_ifs; omega
            have hlt23 : p 2 < p 3 := by
              change (p 2).val < (p 3).val; rw [hp2, hp3, hval, hval]; split_ifs; omega
            have hlt30 : p 3 < p 0 := by
              change (p 3).val < (p 0).val; rw [hp3, hp0, hval, hval]; split_ifs; omega
            have h := hover (p 1) (p 2) (p 3) (p 0) hlt12 hlt23 hlt30
            exact ⟨by simpa [min_comm, max_comm] using h.2, by simpa [min_comm, max_comm] using h.1⟩
          · have hlt01 : p 0 < p 1 := by
              change (p 0).val < (p 1).val; rw [hp0, hp1, hval, hval]; split_ifs; omega
            have hlt12 : p 1 < p 2 := by
              change (p 1).val < (p 2).val; rw [hp1, hp2, hval, hval]; split_ifs; omega
            have hlt23 : p 2 < p 3 := by
              change (p 2).val < (p 3).val; rw [hp2, hp3, hval, hval]; split_ifs; omega
            exact hover (p 0) (p 1) (p 2) (p 3) hlt01 hlt12 hlt23
  obtain ⟨imin, _, himin⟩ := Finset.exists_mem_eq_inf' hne a
  let eShift : Fin N ≃ Fin N :=
    { toFun := fun i => ⟨(i.val + imin.val) % N, Nat.mod_lt _ hN0⟩
      invFun := fun j => ⟨(j.val + (N - imin.val)) % N, Nat.mod_lt _ hN0⟩
      left_inv := fun i => Fin.ext (by
        dsimp only
        have hi := i.isLt; have hm := imin.isLt
        rw [Nat.add_mod ((i.val + imin.val) % N), Nat.mod_mod, ← Nat.add_mod]
        have : i.val + imin.val + (N - imin.val) = i.val + N := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt hi])
      right_inv := fun j => Fin.ext (by
        dsimp only
        have hj := j.isLt; have hm := imin.isLt
        rw [Nat.add_mod ((j.val + (N - imin.val)) % N), Nat.mod_mod, ← Nat.add_mod]
        have : j.val + (N - imin.val) + imin.val = j.val + N := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt hj]) }
  let b : Fin N → ℝ := fun i => a (eShift i)
  have hb_over := hshift_over imin.val
  have hsum_eq : (∑ i : Fin N, |a (cyclicNext hN0 i) - a i|) =
      ∑ i : Fin N, |b (cyclicNext hN0 i) - b i| := by
    symm
    refine Fintype.sum_equiv eShift _ _ fun i => ?_
    have hnext : eShift (cyclicNext hN0 i) = cyclicNext hN0 (eShift i) := by
      apply Fin.ext
      change ((i.val + 1) % N + imin.val) % N = ((i.val + imin.val) % N + 1) % N
      rw [Nat.add_mod ((i.val + 1) % N), Nat.mod_mod, ← Nat.add_mod,
        Nat.add_mod ((i.val + imin.val) % N), Nat.mod_mod, ← Nat.add_mod]
      congr 1; omega
    dsimp only [b]; rw [hnext]
  have hsup_eq : Finset.univ.sup' hne a = Finset.univ.sup' hne b := by
    apply le_antisymm
    · refine Finset.sup'_le _ _ fun i _ => ?_
      have h1 := Finset.le_sup' b (Finset.mem_univ (eShift.symm i))
      dsimp only [b] at h1
      rwa [eShift.apply_symm_apply] at h1
    · refine Finset.sup'_le _ _ fun i _ => Finset.le_sup' a (Finset.mem_univ (eShift i))
  have hinf_eq : Finset.univ.inf' hne a = Finset.univ.inf' hne b := by
    apply le_antisymm
    · refine Finset.le_inf' _ _ fun i _ => Finset.inf'_le a (Finset.mem_univ (eShift i))
    · refine Finset.le_inf' _ _ fun i _ => ?_
      have h1 := Finset.inf'_le b (Finset.mem_univ (eShift.symm i))
      dsimp only [b] at h1
      rwa [eShift.apply_symm_apply] at h1
  rw [hsum_eq, hsup_eq, hinf_eq]
  have hb0_min : ∀ i : Fin N, b ⟨0, hN0⟩ ≤ b i := by
    intro i
    have h0 : eShift ⟨0, hN0⟩ = imin := Fin.ext (by simp [eShift, Nat.mod_eq_of_lt imin.isLt])
    dsimp only [b]; rw [h0, ← himin]
    exact Finset.inf'_le a (Finset.mem_univ (eShift i))
  obtain ⟨m, _, hm_eq⟩ := Finset.exists_mem_eq_sup' hne b
  have hm_max : ∀ i : Fin N, b i ≤ b m := fun i => hm_eq ▸ Finset.le_sup' b (Finset.mem_univ i)
  have hinf_b : Finset.univ.inf' hne b = b ⟨0, hN0⟩ :=
    le_antisymm (Finset.inf'_le b (Finset.mem_univ _)) (Finset.le_inf' _ _ fun i _ => hb0_min i)
  rw [hm_eq, hinf_b]
  have hinc : ∀ i j : Fin N, i < j → j ≤ m → b i ≤ b j := by
    intro i j hij hjm
    by_cases hi0 : i = ⟨0, hN0⟩
    · rw [hi0]; exact hb0_min j
    by_cases hjeqm : j = m
    · rw [hjeqm]; exact hm_max i
    have h0i : (⟨0, hN0⟩ : Fin N) < i := by
      change (0 : ℕ) < i.val
      exact Nat.pos_of_ne_zero fun h => hi0 (Fin.ext h)
    have hjm' : j < m := lt_of_le_of_ne hjm hjeqm
    have hov : min (b i) (b m) ≤ max (b ⟨0, hN0⟩) (b j) := (hb_over ⟨0, hN0⟩ i j m h0i hij hjm').2
    have hmin_im : min (b i) (b m) = b i := min_eq_left (hm_max i)
    have hmax_0j : max (b ⟨0, hN0⟩) (b j) = b j := max_eq_right (hb0_min j)
    linarith
  have hdec : ∀ i j : Fin N, m ≤ i → i < j → b j ≤ b i := by
    intro i j hmi hij
    by_cases hm0 : m = ⟨0, hN0⟩
    · have h1 := hb0_min i; have h2 := hm_max i; have h3 := hb0_min j; have h4 := hm_max j
      rw [hm0] at h2 h4; linarith
    by_cases him : i = m
    · rw [him]; exact hm_max j
    have h0m : (⟨0, hN0⟩ : Fin N) < m := by
      change (0 : ℕ) < m.val
      exact Nat.pos_of_ne_zero fun h => hm0 (Fin.ext h)
    have hmi' : m < i := lt_of_le_of_ne hmi (Ne.symm him)
    have hov : min (b m) (b j) ≤ max (b ⟨0, hN0⟩) (b i) := (hb_over ⟨0, hN0⟩ m i j h0m hmi' hij).2
    have hmin_mj : min (b m) (b j) = b j := min_eq_right (hm_max j)
    have hmax_0i : max (b ⟨0, hN0⟩) (b i) = b i := max_eq_right (hb0_min i)
    linarith
  have hsum_split :
      (∑ i : Fin N, |b (cyclicNext hN0 i) - b i|) =
        (∑ i ∈ Finset.univ.filter (fun i : Fin N => i.val < m.val),
          (b (cyclicNext hN0 i) - b i)) +
        (∑ i ∈ Finset.univ.filter (fun i : Fin N => ¬ i.val < m.val),
          (b i - b (cyclicNext hN0 i))) := by
    rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun i : Fin N => i.val < m.val)]
    congr 1
    · refine Finset.sum_congr rfl fun i hi => ?_
      have him : i.val < m.val := (Finset.mem_filter.mp hi).2
      have hlt1 : i.val + 1 < N := by have := m.isLt; omega
      have hnext_val : (cyclicNext hN0 i).val = i.val + 1 := Nat.mod_eq_of_lt hlt1
      have hle : b i ≤ b (cyclicNext hN0 i) :=
        hinc i (cyclicNext hN0 i) (by change i.val < _; omega) (by change _ ≤ m.val; omega)
      exact abs_of_nonneg (sub_nonneg.mpr hle)
    · refine Finset.sum_congr rfl fun i hi => ?_
      have hmi : m.val ≤ i.val := Nat.le_of_not_lt (Finset.mem_filter.mp hi).2
      have hle : b (cyclicNext hN0 i) ≤ b i := by
        by_cases hlast : i.val + 1 = N
        · have hnext0 : cyclicNext hN0 i = ⟨0, hN0⟩ := Fin.ext (by
            change (i.val + 1) % N = 0; rw [hlast, Nat.mod_self])
          rw [hnext0]; exact hb0_min i
        · have hlt1 : i.val + 1 < N := by have := i.isLt; omega
          have hnext_val : (cyclicNext hN0 i).val = i.val + 1 := Nat.mod_eq_of_lt hlt1
          exact hdec i (cyclicNext hN0 i) (by change m.val ≤ i.val; exact hmi)
            (by change i.val < _; omega)
      rw [abs_of_nonpos (sub_nonpos.mpr hle), neg_sub]
  let c : ℕ → ℝ := fun k => b ⟨k % N, Nat.mod_lt _ hN0⟩
  have hsum1 : (∑ i ∈ Finset.univ.filter (fun i : Fin N => i.val < m.val),
      (b (cyclicNext hN0 i) - b i)) = b m - b ⟨0, hN0⟩ := by
    have h1 : (∑ i ∈ Finset.univ.filter (fun i : Fin N => i.val < m.val),
        (b (cyclicNext hN0 i) - b i)) = ∑ k ∈ Finset.range m.val, (c (k + 1) - c k) := by
      refine Finset.sum_bij (fun i _ => i.val) ?_ ?_ ?_ ?_
      · intro i hi; exact Finset.mem_range.mpr (Finset.mem_filter.mp hi).2
      · intro i₁ _ i₂ _ h; exact Fin.ext h
      · intro k hk
        have hkN : k < N := lt_trans (Finset.mem_range.mp hk) m.isLt
        exact ⟨⟨k, hkN⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, Finset.mem_range.mp hk⟩, rfl⟩
      · intro i _
        have hiN : i.val < N := i.isLt
        simp only [c, cyclicNext, Nat.mod_eq_of_lt hiN]
    rw [h1, Finset.sum_range_sub c m.val]
    simp [c, Nat.mod_eq_of_lt m.isLt]
  have hsum2 : (∑ i ∈ Finset.univ.filter (fun i : Fin N => ¬ i.val < m.val),
      (b i - b (cyclicNext hN0 i))) = b m - b ⟨0, hN0⟩ := by
    have h2 : (∑ i ∈ Finset.univ.filter (fun i : Fin N => ¬ i.val < m.val),
        (b i - b (cyclicNext hN0 i))) =
        ∑ k ∈ Finset.range (N - m.val), (c (m.val + k) - c (m.val + (k + 1))) := by
      refine Finset.sum_bij (fun i _ => i.val - m.val) ?_ ?_ ?_ ?_
      · intro i hi
        have hmi : m.val ≤ i.val := Nat.le_of_not_lt (Finset.mem_filter.mp hi).2
        have := i.isLt; exact Finset.mem_range.mpr (by omega)
      · intro i₁ hi₁ i₂ hi₂ h
        have h1 : m.val ≤ i₁.val := Nat.le_of_not_lt (Finset.mem_filter.mp hi₁).2
        have h2 : m.val ≤ i₂.val := Nat.le_of_not_lt (Finset.mem_filter.mp hi₂).2
        exact Fin.ext (by omega)
      · intro k hk
        have hk' := Finset.mem_range.mp hk
        have hmN : m.val + k < N := by omega
        refine ⟨⟨m.val + k, hmN⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, by dsimp only; omega⟩,
          by dsimp only; omega⟩
      · intro i hi
        have hmi : m.val ≤ i.val := Nat.le_of_not_lt (Finset.mem_filter.mp hi).2
        have hadd : m.val + (i.val - m.val) = i.val := by omega
        have hadd1 : m.val + (i.val - m.val + 1) = i.val + 1 := by omega
        simp only [c, cyclicNext, hadd, hadd1, Nat.mod_eq_of_lt i.isLt]
    rw [h2, Finset.sum_range_sub' (fun k => c (m.val + k)) (N - m.val)]
    have hNm : m.val + (N - m.val) = N := by have := m.isLt; omega
    simp [c, hNm, Nat.mod_eq_of_lt m.isLt]
  rw [hsum_split, hsum1, hsum2]; ring

/-- **Theorem 15.7 (100% Unconditional Core ATG — General `N`-Site Convex Polygon Cauchy–Crofton
Perimeter Theorem)**:
For **EVERY** `N ≥ 3` and **EVERY** `N`-gon `P : Fin N → ℝ × ℝ` in convex cyclic order
(`IsConvexCyclicPolygon P`), the ATG planar mean-width equals **EXACTLY** half the cyclic perimeter:
$$W(\{P_0, \dots, P_{N-1}\}) \;=\; \frac{1}{2} \sum_{i : \operatorname{Fin} N} \|P_{(i+1)\bmod N} - P_i\|_2.$$ -/
theorem meanWidth_convex_polygon_eq_half_perimeter {N : ℕ} (hN : 3 ≤ N)
    (P : Fin N → ℝ × ℝ) (hconv : IsConvexCyclicPolygon P) :
    let S : Finset (ℝ × ℝ) := Finset.univ.image P
    let hS : S.Nonempty := ⟨P ⟨0, by omega⟩, Finset.mem_image_of_mem P (Finset.mem_univ _)⟩
    meanWidth S hS =
      (1 / 2 : ℝ) * ∑ i : Fin N, ptNorm (P (cyclicNext (by omega) i) - P i) := by
  intro S hS_ne
  have hN0 : 0 < N := by omega
  have hne : (Finset.univ : Finset (Fin N)).Nonempty := ⟨⟨0, hN0⟩, Finset.mem_univ _⟩
  have hdir : ∀ θ : ℝ, dirWidth S hS_ne θ =
      (1 / 2 : ℝ) * ∑ i : Fin N, |dotDir (P (cyclicNext hN0 i) - P i) θ| := by
    intro θ
    let a : Fin N → ℝ := fun i => dotDir (P i) θ
    have hover : ∀ i j k l : Fin N, i < j → j < k → k < l →
        min (a i) (a k) ≤ max (a j) (a l) ∧ min (a j) (a l) ≤ max (a i) (a k) := by
      intro i j k l hij hjk hkl
      obtain ⟨t, s, ht0, ht1, hs0, hs1, hdiag⟩ := hconv i j k l hij hjk hkl
      have hproj : t * a i + (1 - t) * a k = s * a j + (1 - s) * a l := by
        have h := congrArg (fun v => dotDir v θ) hdiag
        simpa only [dotDir_add, dotDir_smul, a] using h
      have h1 : min (a i) (a k) ≤ t * a i + (1 - t) * a k := by
        nlinarith [min_le_left (a i) (a k), min_le_right (a i) (a k)]
      have h2 : t * a i + (1 - t) * a k ≤ max (a i) (a k) := by
        nlinarith [le_max_left (a i) (a k), le_max_right (a i) (a k)]
      have h3 : min (a j) (a l) ≤ s * a j + (1 - s) * a l := by
        nlinarith [min_le_left (a j) (a l), min_le_right (a j) (a l)]
      have h4 : s * a j + (1 - s) * a l ≤ max (a j) (a l) := by
        nlinarith [le_max_left (a j) (a l), le_max_right (a j) (a l)]
      exact ⟨by linarith, by linarith⟩
    have hcyc := cyclic_abs_diff_sum_eq_two_mul_span hN a hover
    have hsup : supportFn S hS_ne θ = Finset.univ.sup' hne a := by
      unfold supportFn
      exact Finset.sup'_image hS_ne (f := P) (g := fun v => dotDir v θ)
    have hsup_pi : supportFn S hS_ne (θ + Real.pi) = -(Finset.univ.inf' hne a) := by
      unfold supportFn
      rw [Finset.sup'_image hS_ne (f := P) (g := fun v => dotDir v (θ + Real.pi))]
      apply le_antisymm
      · refine Finset.sup'_le _ _ fun i _ => ?_
        dsimp only [Function.comp_apply]
        rw [dotDir_add_pi]
        exact neg_le_neg (Finset.inf'_le a (Finset.mem_univ i))
      · rw [neg_le]
        refine Finset.le_inf' _ _ fun i _ => ?_
        rw [neg_le]
        have h1 := Finset.le_sup' ((fun v => dotDir v (θ + Real.pi)) ∘ P) (Finset.mem_univ i)
        dsimp only [Function.comp_apply] at h1
        rwa [dotDir_add_pi] at h1
    unfold dirWidth
    rw [hsup, hsup_pi]
    have hsub : ∀ i : Fin N, |dotDir (P (cyclicNext hN0 i) - P i) θ| =
        |a (cyclicNext hN0 i) - a i| := fun i => by rw [dotDir_sub]
    simp_rw [hsub]
    linarith
  unfold meanWidth
  simp_rw [hdir]
  rw [intervalIntegral.integral_const_mul,
    intervalIntegral.integral_finsetSum (fun i _ =>
      (continuous_dotDir (P (cyclicNext hN0 i) - P i)).abs.intervalIntegrable 0 (2 * Real.pi))]
  simp_rw [integral_abs_dotDir_eq_four_mul_ptNorm, ← Finset.mul_sum]
  ring

/-- Regular `N`-gon vertices of radius `r` centered at the origin. -/
noncomputable def regularPolygon (N : ℕ) (r : ℝ) (k : Fin N) : ℝ × ℝ :=
  (r * Real.cos (2 * Real.pi * (k.val : ℝ) / (N : ℝ)),
   r * Real.sin (2 * Real.pi * (k.val : ℝ) / (N : ℝ)))

/-- Positive signed triangle area for 3 strictly increasing angles on a circle. -/
private lemma circle_triangle_cross_pos {r θ₁ θ₂ θ₃ : ℝ} (hr : 0 < r)
    (h12 : θ₁ < θ₂) (h23 : θ₂ < θ₃) (h13 : θ₃ - θ₁ < 2 * Real.pi) :
    0 < cross2D ((r * Real.cos θ₂, r * Real.sin θ₂) - (r * Real.cos θ₁, r * Real.sin θ₁))
      ((r * Real.cos θ₃, r * Real.sin θ₃) - (r * Real.cos θ₁, r * Real.sin θ₁)) := by
  set α := (θ₂ - θ₁) / 2
  set β := (θ₃ - θ₂) / 2
  have hα0 : 0 < α := by dsimp [α]; linarith
  have hβ0 : 0 < β := by dsimp [β]; linarith
  have hαβ_lt : α + β < Real.pi := by dsimp [α, β]; linarith
  have hα_lt : α < Real.pi := by linarith
  have hβ_lt : β < Real.pi := by linarith
  have hsin_α : 0 < Real.sin α := Real.sin_pos_of_pos_of_lt_pi hα0 hα_lt
  have hsin_β : 0 < Real.sin β := Real.sin_pos_of_pos_of_lt_pi hβ0 hβ_lt
  have hsin_αβ : 0 < Real.sin (α + β) := Real.sin_pos_of_pos_of_lt_pi (by linarith) hαβ_lt
  have hcross_eq :
      cross2D ((r * Real.cos θ₂, r * Real.sin θ₂) - (r * Real.cos θ₁, r * Real.sin θ₁))
        ((r * Real.cos θ₃, r * Real.sin θ₃) - (r * Real.cos θ₁, r * Real.sin θ₁)) =
      4 * r ^ 2 * Real.sin α * Real.sin β * Real.sin (α + β) := by
    have hsin_id : Real.sin (θ₂ - θ₁) + Real.sin (θ₃ - θ₂) - Real.sin (θ₃ - θ₁) =
        4 * Real.sin α * Real.sin β * Real.sin (α + β) := by
      have h1 : θ₂ - θ₁ = 2 * α := by dsimp [α]; ring
      have h2 : θ₃ - θ₂ = 2 * β := by dsimp [β]; ring
      have h3 : θ₃ - θ₁ = 2 * (α + β) := by dsimp [α, β]; ring
      rw [h1, h2, h3, Real.sin_two_mul, Real.sin_two_mul, Real.sin_two_mul,
        Real.sin_add, Real.cos_add]
      have hca := Real.sin_sq_add_cos_sq α
      have hcb := Real.sin_sq_add_cos_sq β
      linear_combination
        -2 * Real.sin α * Real.cos α * hcb - 2 * Real.sin β * Real.cos β * hca
    have htrig :
        cross2D ((r * Real.cos θ₂, r * Real.sin θ₂) - (r * Real.cos θ₁, r * Real.sin θ₁))
          ((r * Real.cos θ₃, r * Real.sin θ₃) - (r * Real.cos θ₁, r * Real.sin θ₁)) =
        r ^ 2 * (Real.sin (θ₂ - θ₁) + Real.sin (θ₃ - θ₂) - Real.sin (θ₃ - θ₁)) := by
      simp only [cross2D, Prod.fst_sub, Prod.snd_sub, Real.sin_sub]
      ring
    rw [htrig, hsin_id]; ring
  rw [hcross_eq]
  positivity

/-- **Theorem 15.8 (100% Unconditional Core ATG — Exact Regular `N`-Gon Mean-Width & Sharpness
of `π / 2`)**:
For **EVERY** `N ≥ 3` and **EVERY** radius `r > 0`:
1. The regular `N`-gon `regularPolygon N r` satisfies `IsConvexCyclicPolygon`;
2. Its ATG planar mean-width equals **EXACTLY** `N · r · sin(π / N)`.
(For even `N = 2m`, the diameter is `2r`, so `W / diam = m · sin(π / (2m)) → π / 2`, proving the
constant `π / 2` in `Path10.meanWidth_le_pi_div_two_mul_diam` is asymptotically sharp!) -/
theorem meanWidth_regular_polygon_exact {N : ℕ} (hN : 3 ≤ N) {r : ℝ} (hr : 0 < r) :
    let S : Finset (ℝ × ℝ) := Finset.univ.image (regularPolygon N r)
    let hS : S.Nonempty := ⟨regularPolygon N r ⟨0, by omega⟩,
      Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩
    IsConvexCyclicPolygon (regularPolygon N r) ∧
      meanWidth S hS = (N : ℝ) * r * Real.sin (Real.pi / (N : ℝ)) := by
  intro S hS
  have hN0 : 0 < N := by omega
  have hNR : (0 : ℝ) < (N : ℝ) := Nat.cast_pos.mpr hN0
  have hconv : IsConvexCyclicPolygon (regularPolygon N r) := by
    intro i j k l hij hjk hkl
    set Pi := regularPolygon N r i
    set Pj := regularPolygon N r j
    set Pk := regularPolygon N r k
    set Pl := regularPolygon N r l
    set A₁ := cross2D (Pj - Pi) (Pl - Pi)
    set A₂ := cross2D (Pk - Pj) (Pl - Pj)
    set B₁ := cross2D (Pj - Pi) (Pk - Pi)
    set B₂ := cross2D (Pk - Pi) (Pl - Pi)
    have hang : ∀ a b : Fin N, a < b →
        2 * Real.pi * (a.val : ℝ) / (N : ℝ) < 2 * Real.pi * (b.val : ℝ) / (N : ℝ) := by
      intro a b hab
      have hcast : (a.val : ℝ) < (b.val : ℝ) := Nat.cast_lt.mpr hab
      exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hcast (by positivity)) hNR
    have hspan : ∀ a b : Fin N, a < b →
        2 * Real.pi * (b.val : ℝ) / (N : ℝ) - 2 * Real.pi * (a.val : ℝ) / (N : ℝ) <
          2 * Real.pi := by
      intro a b _
      have hbN : (b.val : ℝ) < (N : ℝ) := Nat.cast_lt.mpr b.isLt
      have ha0 : (0 : ℝ) ≤ (a.val : ℝ) := Nat.cast_nonneg _
      have h1 : 2 * Real.pi * (b.val : ℝ) / (N : ℝ) < 2 * Real.pi := by
        rw [div_lt_iff₀ hNR]; nlinarith [Real.pi_pos]
      have h2 : 0 ≤ 2 * Real.pi * (a.val : ℝ) / (N : ℝ) := by positivity
      linarith
    have hA1 : 0 < A₁ := circle_triangle_cross_pos hr (hang i j hij) (hang j l (lt_trans hjk hkl))
      (hspan i l (lt_trans (lt_trans hij hjk) hkl))
    have hA2 : 0 < A₂ := circle_triangle_cross_pos hr (hang j k hjk) (hang k l hkl)
      (hspan j l (lt_trans hjk hkl))
    have hB1 : 0 < B₁ := circle_triangle_cross_pos hr (hang i j hij) (hang j k hjk)
      (hspan i k (lt_trans hij hjk))
    have hB2 : 0 < B₂ := circle_triangle_cross_pos hr (hang i k (lt_trans hij hjk)) (hang k l hkl)
      (hspan i l (lt_trans (lt_trans hij hjk) hkl))
    have hD_eq : A₁ + A₂ = B₁ + B₂ := by
      dsimp only [A₁, A₂, B₁, B₂, cross2D, Prod.fst_sub, Prod.snd_sub]; ring
    have hD_pos : 0 < A₁ + A₂ := by linarith
    refine ⟨A₂ / (A₁ + A₂), B₂ / (B₁ + B₂), by positivity,
      (div_le_one hD_pos).mpr (by linarith), by positivity,
      (div_le_one (by linarith)).mpr (by linarith), ?_⟩
    rw [← hD_eq]
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      field_simp [hD_pos.ne']
      dsimp only [A₁, A₂, B₁, B₂, cross2D, Prod.fst_sub, Prod.snd_sub]; ring
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      field_simp [hD_pos.ne']
      dsimp only [A₁, A₂, B₁, B₂, cross2D, Prod.fst_sub, Prod.snd_sub]; ring
  refine ⟨hconv, ?_⟩
  rw [meanWidth_convex_polygon_eq_half_perimeter hN (regularPolygon N r) hconv]
  have hside : ∀ i : Fin N,
      ptNorm (regularPolygon N r (cyclicNext hN0 i) - regularPolygon N r i) =
        2 * r * Real.sin (Real.pi / (N : ℝ)) := by
    intro i
    set θ := 2 * Real.pi * (i.val : ℝ) / (N : ℝ)
    set δ := Real.pi / (N : ℝ)
    have hδ_pos : 0 < δ := div_pos Real.pi_pos hNR
    have hδ_lt : δ < Real.pi := by
      dsimp [δ]; rw [div_lt_iff₀ hNR]
      have h3 : (3 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
      nlinarith [Real.pi_pos]
    have hsin_pos : 0 < Real.sin δ := Real.sin_pos_of_pos_of_lt_pi hδ_pos hδ_lt
    have hcos_next : Real.cos (2 * Real.pi * ((cyclicNext hN0 i).val : ℝ) / (N : ℝ)) =
        Real.cos (θ + 2 * δ) := by
      by_cases hlast : i.val + 1 = N
      · have hnext0 : (cyclicNext hN0 i).val = 0 := by
          change (i.val + 1) % N = 0; rw [hlast, Nat.mod_self]
        have hang_eq : θ + 2 * δ = 2 * Real.pi := by
          have hi_cast : (i.val : ℝ) + 1 = (N : ℝ) := by exact_mod_cast hlast
          dsimp [θ, δ]; field_simp [hNR.ne']; nlinarith
        rw [hnext0, hang_eq]; simp
      · have hnext : (cyclicNext hN0 i).val = i.val + 1 :=
          Nat.mod_eq_of_lt (by have := i.isLt; omega)
        rw [hnext, Nat.cast_add, Nat.cast_one]
        congr 1; dsimp [θ, δ]; field_simp [hNR.ne']
    have hsin_next : Real.sin (2 * Real.pi * ((cyclicNext hN0 i).val : ℝ) / (N : ℝ)) =
        Real.sin (θ + 2 * δ) := by
      by_cases hlast : i.val + 1 = N
      · have hnext0 : (cyclicNext hN0 i).val = 0 := by
          change (i.val + 1) % N = 0; rw [hlast, Nat.mod_self]
        have hang_eq : θ + 2 * δ = 2 * Real.pi := by
          have hi_cast : (i.val : ℝ) + 1 = (N : ℝ) := by exact_mod_cast hlast
          dsimp [θ, δ]; field_simp [hNR.ne']; nlinarith
        rw [hnext0, hang_eq]; simp
      · have hnext : (cyclicNext hN0 i).val = i.val + 1 :=
          Nat.mod_eq_of_lt (by have := i.isLt; omega)
        rw [hnext, Nat.cast_add, Nat.cast_one]
        congr 1; dsimp [θ, δ]; field_simp [hNR.ne']
    have hsq :
        (r * Real.cos (θ + 2 * δ) - r * Real.cos θ) ^ 2 +
          (r * Real.sin (θ + 2 * δ) - r * Real.sin θ) ^ 2 =
        (2 * r * Real.sin δ) ^ 2 := by
      have hcos2 : Real.cos (2 * δ) = 1 - 2 * (Real.sin δ) ^ 2 := by
        rw [Real.cos_two_mul]; nlinarith [Real.sin_sq_add_cos_sq δ]
      rw [Real.cos_add, Real.sin_add]
      linear_combination
        r ^ 2 * (Real.cos (2 * δ) ^ 2 + Real.sin (2 * δ) ^ 2 - 2 * Real.cos (2 * δ) + 1) *
          Real.sin_sq_add_cos_sq θ +
        r ^ 2 * Real.sin_sq_add_cos_sq (2 * δ) -
        2 * r ^ 2 * hcos2
    dsimp only [ptNorm, regularPolygon, Prod.fst_sub, Prod.snd_sub]
    rw [hcos_next, hsin_next, hsq, Real.sqrt_sq (by positivity)]
  simp_rw [hside, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  ring

/-! ### Core ATG Kronecker Tensor Calculus & Matrix Adelic Amplification -/

/-- Kronecker product of two Smith-factor vectors `d₁ : Fin q₁ → ℕ` and `d₂ : Fin q₂ → ℕ`,
indexed on `Fin (q₁ * q₂)` via `finProdFinEquiv.symm`. -/
def kroneckerVec {q₁ q₂ : ℕ} (d₁ : Fin q₁ → ℕ) (d₂ : Fin q₂ → ℕ) : Fin (q₁ * q₂) → ℕ :=
  fun k => d₁ (finProdFinEquiv.symm k).1 * d₂ (finProdFinEquiv.symm k).2

/-- Direct sum (concatenation) of two Smith-factor vectors `d₁ : Fin q₁ → ℕ` and `d₂ : Fin q₂ → ℕ`. -/
def directSumVec {q₁ q₂ : ℕ} (d₁ : Fin q₁ → ℕ) (d₂ : Fin q₂ → ℕ) : Fin (q₁ + q₂) → ℕ :=
  Fin.append d₁ d₂

/-- Normalized `λ`-truncated valuation average `L̄_trunc(v; λ) := (1/q) ∑_j min(v_j, λ)` (for `v : Fin q → ℝ`). -/
noncomputable def normalizedTruncLoss {q : ℕ} (v : Fin q → ℝ) (lam : ℝ) : ℝ :=
  (∑ j : Fin q, min (v j) lam) / (q : ℝ)

/-- Kronecker matrix product re-indexed onto `Fin (q₁ * q₂)`. -/
def kroneckerFin {q₁ q₂ : ℕ} (A : Matrix (Fin q₁) (Fin q₁) ℝ) (B : Matrix (Fin q₂) (Fin q₂) ℝ) :
    Matrix (Fin (q₁ * q₂)) (Fin (q₁ * q₂)) ℝ :=
  Matrix.of fun i j =>
    A (finProdFinEquiv.symm i).1 (finProdFinEquiv.symm j).1 *
      B (finProdFinEquiv.symm i).2 (finProdFinEquiv.symm j).2

/-- **Theorem 15.9 (100% Unconditional Core ATG — Exact Kronecker Additivity & Direct-Sum
Convex Subadditivity of `matrixLocalLoss` + Truncation-Envelope Tensor Calculus)**:
1. **Exact Kronecker Additivity of OpenAI's `matrixLocalLoss`:**
   `matrixLocalLoss (kroneckerVec d₁ d₂) p λ = matrixLocalLoss d₁ p λ + matrixLocalLoss d₂ p λ`;
2. **Weighted Direct-Sum Convex Subadditivity:**
   `matrixLocalLoss (directSumVec d₁ d₂) p λ ≤ (q₁/(q₁+q₂)) · L(d₁) + (q₂/(q₁+q₂)) · L(d₂)`;
3. **Truncation-Envelope Kronecker Tensor Calculus:** for `v₁ : Fin q₁ → ℝ`, `v₂ : Fin q₂ → ℝ`
   with `v₁, v₂ ≥ 0`, setting `(v₁ ⊗ v₂)_k := v₁(i) + v₂(j)`:
   - Same-scale subadditivity: `L̄_trunc(v₁ ⊗ v₂; λ) ≤ L̄_trunc(v₁; λ) + L̄_trunc(v₂; λ)` (`λ ≥ 0`);
   - **Scale-split superadditivity (ATG Tensorization Lower Bound):**
     `L̄_trunc(v₁; λ₁) + L̄_trunc(v₂; λ₂) ≤ L̄_trunc(v₁ ⊗ v₂; λ₁ + λ₂)` for ALL `λ₁, λ₂ ≥ 0`;
   - Fenchel–Legendre dual upper bound: `∀ t ∈ [0, 1], L̄_trunc(v₁; λ) ≤ t λ + (1 - t) (∑ v₁ / q₁)`. -/
theorem atg_local_loss_direct_sum_and_kronecker {q₁ q₂ : ℕ} (hq₁ : 1 ≤ q₁) (hq₂ : 1 ≤ q₂)
    (d₁ : Fin q₁ → ℕ) (d₂ : Fin q₂ → ℕ)
    (hd₁ : ∀ i, 0 < d₁ i) (hd₂ : ∀ j, 0 < d₂ j)
    {p : ℕ} (hp : p.Prime) (lam : ℝ)
    (v₁ : Fin q₁ → ℝ) (v₂ : Fin q₂ → ℝ) (hv₁ : ∀ i, 0 ≤ v₁ i) (hv₂ : ∀ j, 0 ≤ v₂ j) :
    matrixLocalLoss (kroneckerVec d₁ d₂) p lam =
        matrixLocalLoss d₁ p lam + matrixLocalLoss d₂ p lam ∧
      matrixLocalLoss (directSumVec d₁ d₂) p lam ≤
        ((q₁ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)) * matrixLocalLoss d₁ p lam +
        ((q₂ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)) * matrixLocalLoss d₂ p lam ∧
      (∀ lam₁ lam₂ : ℝ, 0 ≤ lam₁ → 0 ≤ lam₂ →
        let vKron : Fin (q₁ * q₂) → ℝ :=
          fun k => v₁ (finProdFinEquiv.symm k).1 + v₂ (finProdFinEquiv.symm k).2
        normalizedTruncLoss vKron lam₁ ≤
          normalizedTruncLoss v₁ lam₁ + normalizedTruncLoss v₂ lam₁ ∧
        normalizedTruncLoss v₁ lam₁ + normalizedTruncLoss v₂ lam₂ ≤
          normalizedTruncLoss vKron (lam₁ + lam₂)) ∧
      (∀ t : ℝ, 0 ≤ t → t ≤ 1 →
        normalizedTruncLoss v₁ lam ≤ t * lam + (1 - t) * ((∑ i : Fin q₁, v₁ i) / (q₁ : ℝ))) := by
  have hq1_pos : (0 : ℝ) < (q₁ : ℝ) := Nat.cast_pos.mpr (by omega)
  have hq2_pos : (0 : ℝ) < (q₂ : ℝ) := Nat.cast_pos.mpr (by omega)
  have hq12_pos : (0 : ℝ) < ((q₁ + q₂ : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega)
  have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
  set S₁ : ℝ := ∑ i : Fin q₁, (p : ℝ) ^ (-(lam * ((d₁ i).factorization p : ℝ)))
  set S₂ : ℝ := ∑ j : Fin q₂, (p : ℝ) ^ (-(lam * ((d₂ j).factorization p : ℝ)))
  have hS1_pos : 0 < S₁ := Finset.sum_pos (fun i _ => Real.rpow_pos_of_pos hp_pos _)
    ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
  have hS2_pos : 0 < S₂ := Finset.sum_pos (fun j _ => Real.rpow_pos_of_pos hp_pos _)
    ⟨⟨0, by omega⟩, Finset.mem_univ _⟩
  have hkron_sum : (∑ k : Fin (q₁ * q₂),
      (p : ℝ) ^ (-(lam * ((kroneckerVec d₁ d₂ k).factorization p : ℝ)))) = S₁ * S₂ := by
    dsimp only [kroneckerVec]
    rw [Fintype.sum_equiv finProdFinEquiv.symm _
      (fun ab : Fin q₁ × Fin q₂ =>
        (p : ℝ) ^ (-(lam * (((d₁ ab.1 * d₂ ab.2).factorization p : ℕ) : ℝ)))) (fun _ => rfl)]
    rw [Fintype.sum_prod_type]
    have hfac : ∀ (i : Fin q₁) (j : Fin q₂),
        (p : ℝ) ^ (-(lam * (((d₁ i * d₂ j).factorization p : ℕ) : ℝ))) =
          (p : ℝ) ^ (-(lam * ((d₁ i).factorization p : ℝ))) *
          (p : ℝ) ^ (-(lam * ((d₂ j).factorization p : ℝ))) := by
      intro i j
      rw [Nat.factorization_mul (hd₁ i).ne' (hd₂ j).ne', Finsupp.add_apply, Nat.cast_add,
        ← Real.rpow_add hp_pos]
      congr 1; ring
    simp_rw [hfac, ← Finset.mul_sum, ← Finset.sum_mul]
    rfl
  have hpart1 : matrixLocalLoss (kroneckerVec d₁ d₂) p lam =
      matrixLocalLoss d₁ p lam + matrixLocalLoss d₂ p lam := by
    unfold matrixLocalLoss
    rw [hkron_sum, Nat.cast_mul, show ((q₁ : ℝ) * (q₂ : ℝ)) / (S₁ * S₂) =
        ((q₁ : ℝ) / S₁) * ((q₂ : ℝ) / S₂) by ring]
    exact Real.log_mul (div_pos hq1_pos hS1_pos).ne' (div_pos hq2_pos hS2_pos).ne'
  have hpart2 : matrixLocalLoss (directSumVec d₁ d₂) p lam ≤
      ((q₁ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)) * matrixLocalLoss d₁ p lam +
      ((q₂ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)) * matrixLocalLoss d₂ p lam := by
    have hds_sum : (∑ k : Fin (q₁ + q₂),
        (p : ℝ) ^ (-(lam * ((directSumVec d₁ d₂ k).factorization p : ℝ)))) = S₁ + S₂ := by
      unfold directSumVec
      rw [Fin.sum_univ_add]
      congr 1
      · refine Finset.sum_congr rfl fun i _ => by simp [Fin.append_left]
      · refine Finset.sum_congr rfl fun j _ => by simp [Fin.append_right]
    set w₁ : ℝ := (q₁ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)
    set w₂ : ℝ := (q₂ : ℝ) / ((q₁ + q₂ : ℕ) : ℝ)
    have hw_sum : w₁ + w₂ = 1 := by
      dsimp only [w₁, w₂]; push_cast; field_simp [hq12_pos.ne']
    have hgm := Real.geom_mean_le_arith_mean2_weighted (by positivity : 0 ≤ w₁)
      (by positivity : 0 ≤ w₂) (div_pos hS1_pos hq1_pos).le (div_pos hS2_pos hq2_pos).le hw_sum
    have hrhs_eq : w₁ * (S₁ / (q₁ : ℝ)) + w₂ * (S₂ / (q₂ : ℝ)) =
        (S₁ + S₂) / ((q₁ + q₂ : ℕ) : ℝ) := by
      dsimp only [w₁, w₂]; field_simp [hq1_pos.ne', hq2_pos.ne', hq12_pos.ne']
    rw [hrhs_eq] at hgm
    have hlog := Real.log_le_log
      (mul_pos (Real.rpow_pos_of_pos (div_pos hS1_pos hq1_pos) _)
        (Real.rpow_pos_of_pos (div_pos hS2_pos hq2_pos) _)) hgm
    rw [Real.log_mul (Real.rpow_pos_of_pos (div_pos hS1_pos hq1_pos) _).ne'
        (Real.rpow_pos_of_pos (div_pos hS2_pos hq2_pos) _).ne',
      Real.log_rpow (div_pos hS1_pos hq1_pos), Real.log_rpow (div_pos hS2_pos hq2_pos),
      Real.log_div hS1_pos.ne' hq1_pos.ne', Real.log_div hS2_pos.ne' hq2_pos.ne',
      Real.log_div (add_pos hS1_pos hS2_pos).ne' hq12_pos.ne'] at hlog
    unfold matrixLocalLoss
    rw [hds_sum, Real.log_div hq12_pos.ne' (add_pos hS1_pos hS2_pos).ne',
      Real.log_div hq1_pos.ne' hS1_pos.ne', Real.log_div hq2_pos.ne' hS2_pos.ne']
    linarith
  have hpart3 : ∀ lam₁ lam₂ : ℝ, 0 ≤ lam₁ → 0 ≤ lam₂ →
      let vKron : Fin (q₁ * q₂) → ℝ :=
        fun k => v₁ (finProdFinEquiv.symm k).1 + v₂ (finProdFinEquiv.symm k).2
      normalizedTruncLoss vKron lam₁ ≤
        normalizedTruncLoss v₁ lam₁ + normalizedTruncLoss v₂ lam₁ ∧
      normalizedTruncLoss v₁ lam₁ + normalizedTruncLoss v₂ lam₂ ≤
        normalizedTruncLoss vKron (lam₁ + lam₂) := by
    intro lam₁ lam₂ hlam₁ hlam₂ vKron
    have hprod_sum : ∀ (f : Fin q₁ → Fin q₂ → ℝ),
        (∑ k : Fin (q₁ * q₂), f (finProdFinEquiv.symm k).1 (finProdFinEquiv.symm k).2) =
          ∑ i : Fin q₁, ∑ j : Fin q₂, f i j := by
      intro f
      rw [Fintype.sum_equiv finProdFinEquiv.symm _ (fun ab : Fin q₁ × Fin q₂ => f ab.1 ab.2)
        (fun _ => rfl), Fintype.sum_prod_type]
    have havg_add : ∀ (g₁ : Fin q₁ → ℝ) (g₂ : Fin q₂ → ℝ),
        (∑ i : Fin q₁, ∑ j : Fin q₂, (g₁ i + g₂ j)) / ((q₁ * q₂ : ℕ) : ℝ) =
          (∑ i : Fin q₁, g₁ i) / (q₁ : ℝ) + (∑ j : Fin q₂, g₂ j) / (q₂ : ℝ) := by
      intro g₁ g₂
      have h1 : (∑ i : Fin q₁, ∑ j : Fin q₂, (g₁ i + g₂ j)) =
          (q₂ : ℝ) * (∑ i : Fin q₁, g₁ i) + (q₁ : ℝ) * (∑ j : Fin q₂, g₂ j) := by
        have hin : ∀ i : Fin q₁, (∑ j : Fin q₂, (g₁ i + g₂ j)) =
            (q₂ : ℝ) * g₁ i + ∑ j : Fin q₂, g₂ j := fun i => by
          rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul]
        simp_rw [hin]
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, nsmul_eq_mul]
      rw [h1, Nat.cast_mul]
      field_simp [hq1_pos.ne', hq2_pos.ne']
    constructor
    · unfold normalizedTruncLoss
      rw [hprod_sum (fun i j => min (v₁ i + v₂ j) lam₁)]
      rw [← havg_add (fun i => min (v₁ i) lam₁) (fun j => min (v₂ j) lam₁)]
      apply div_le_div_of_nonneg_right _ (by positivity)
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      have h1 := hv₁ i; have h2 := hv₂ j
      rcases le_total (v₁ i) lam₁ with ha | ha <;> rcases le_total (v₂ j) lam₁ with hb | hb
      · rw [min_eq_left ha, min_eq_left hb]; exact min_le_left _ _
      · rw [min_eq_left ha, min_eq_right hb]; linarith [min_le_right (v₁ i + v₂ j) lam₁]
      · rw [min_eq_right ha, min_eq_left hb]; linarith [min_le_right (v₁ i + v₂ j) lam₁]
      · rw [min_eq_right ha, min_eq_right hb]; linarith [min_le_right (v₁ i + v₂ j) lam₁]
    · unfold normalizedTruncLoss
      rw [hprod_sum (fun i j => min (v₁ i + v₂ j) (lam₁ + lam₂))]
      rw [← havg_add (fun i => min (v₁ i) lam₁) (fun j => min (v₂ j) lam₂)]
      apply div_le_div_of_nonneg_right _ (by positivity)
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      exact le_min (add_le_add (min_le_left _ _) (min_le_left _ _))
        (add_le_add (min_le_right _ _) (min_le_right _ _))
  have hpart4 : ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      normalizedTruncLoss v₁ lam ≤ t * lam + (1 - t) * ((∑ i : Fin q₁, v₁ i) / (q₁ : ℝ)) := by
    intro t ht0 ht1
    unfold normalizedTruncLoss
    have hpt : ∑ i : Fin q₁, min (v₁ i) lam ≤
        ∑ i : Fin q₁, (t * lam + (1 - t) * v₁ i) :=
      Finset.sum_le_sum fun i _ => by
        nlinarith [min_le_left (v₁ i) lam, min_le_right (v₁ i) lam]
    have hrhs : (∑ i : Fin q₁, (t * lam + (1 - t) * v₁ i)) / (q₁ : ℝ) =
        t * lam + (1 - t) * ((∑ i : Fin q₁, v₁ i) / (q₁ : ℝ)) := by
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, ← Finset.mul_sum]
      field_simp [hq1_pos.ne']
    rw [← hrhs]
    exact div_le_div_of_nonneg_right hpt hq1_pos.le
  exact ⟨hpart1, hpart2, hpart3, hpart4⟩

/-- **Theorem 15.10 (100% Unconditional Core ATG — Exact Kronecker Matrix Frobenius Norm &
Determinant Identities)**:
For EVERY `q₁, q₂ : ℕ` and real matrices `A ∈ M_{q₁}(ℝ)`, `B ∈ M_{q₂}(ℝ)`:
1. `frobeniusNormSq (kroneckerFin A B) = frobeniusNormSq A * frobeniusNormSq B`;
2. `frobeniusNorm (kroneckerFin A B) = frobeniusNorm A * frobeniusNorm B`;
3. `(kroneckerFin A B).det = A.det ^ q₂ * B.det ^ q₁`. -/
theorem atg_kronecker_frobenius_and_det_exact {q₁ q₂ : ℕ}
    (A : Matrix (Fin q₁) (Fin q₁) ℝ) (B : Matrix (Fin q₂) (Fin q₂) ℝ) :
    frobeniusNormSq (kroneckerFin A B) = frobeniusNormSq A * frobeniusNormSq B ∧
      frobeniusNorm (kroneckerFin A B) = frobeniusNorm A * frobeniusNorm B ∧
      (kroneckerFin A B).det = A.det ^ q₂ * B.det ^ q₁ := by
  have hsq : frobeniusNormSq (kroneckerFin A B) = frobeniusNormSq A * frobeniusNormSq B := by
    unfold frobeniusNormSq kroneckerFin
    have hreidx :
        (∑ i : Fin (q₁ * q₂), ∑ j : Fin (q₁ * q₂),
          (A (finProdFinEquiv.symm i).1 (finProdFinEquiv.symm j).1 *
            B (finProdFinEquiv.symm i).2 (finProdFinEquiv.symm j).2) ^ 2) =
        ∑ i : Fin q₁ × Fin q₂, ∑ j : Fin q₁ × Fin q₂, (A i.1 j.1 * B i.2 j.2) ^ 2 := by
      rw [Fintype.sum_equiv finProdFinEquiv.symm _
        (fun i : Fin q₁ × Fin q₂ => ∑ j : Fin (q₁ * q₂),
          (A i.1 (finProdFinEquiv.symm j).1 * B i.2 (finProdFinEquiv.symm j).2) ^ 2)
        (fun _ => rfl)]
      refine Finset.sum_congr rfl fun i _ => ?_
      exact Fintype.sum_equiv finProdFinEquiv.symm _
        (fun j : Fin q₁ × Fin q₂ => (A i.1 j.1 * B i.2 j.2) ^ 2) (fun _ => rfl)
    simp only [Matrix.of_apply]
    rw [hreidx]
    simp only [Fintype.sum_prod_type, mul_pow]
    calc
      (∑ i₁ : Fin q₁, ∑ i₂ : Fin q₂, ∑ j₁ : Fin q₁, ∑ j₂ : Fin q₂,
          (A i₁ j₁) ^ 2 * (B i₂ j₂) ^ 2)
          = ∑ i₁ : Fin q₁, ∑ j₁ : Fin q₁, ∑ i₂ : Fin q₂, ∑ j₂ : Fin q₂,
              (A i₁ j₁) ^ 2 * (B i₂ j₂) ^ 2 :=
            Finset.sum_congr rfl fun i₁ _ => Finset.sum_comm
      _ = (∑ i₁ : Fin q₁, ∑ j₁ : Fin q₁, (A i₁ j₁) ^ 2) *
          (∑ i₂ : Fin q₂, ∑ j₂ : Fin q₂, (B i₂ j₂) ^ 2) := by
            simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
  have hnorm : frobeniusNorm (kroneckerFin A B) = frobeniusNorm A * frobeniusNorm B := by
    unfold frobeniusNorm
    rw [hsq, Real.sqrt_mul (frobeniusNormSq_nonneg A)]
  have hdet : (kroneckerFin A B).det = A.det ^ q₂ * B.det ^ q₁ := by
    have hsub : kroneckerFin A B =
        Matrix.reindex finProdFinEquiv finProdFinEquiv (Matrix.kroneckerMap (· * ·) A B) := by
      ext i j; rfl
    rw [hsub, Matrix.det_reindex_self, Matrix.det_kronecker, Fintype.card_fin, Fintype.card_fin]
  exact ⟨hsq, hnorm, hdet⟩

/-- Iterated `m`-fold Kronecker tensor power of a Smith-factor vector `d : Fin q → ℕ` (`m ≥ 1`). -/
def tensorPowVec {q : ℕ} (d : Fin q → ℕ) : (m : ℕ) → (Fin (q ^ m) → ℕ)
  | 0 => fun _ => 1
  | m + 1 =>
    fun k => kroneckerVec (tensorPowVec d m) d (finCongr (pow_succ q m) k)

/-- Iterated `m`-fold Kronecker tensor power of a real matrix `M ∈ M_q(ℝ)`. -/
def tensorPowMat {q : ℕ} (M : Matrix (Fin q) (Fin q) ℝ) :
    (m : ℕ) → Matrix (Fin (q ^ m)) (Fin (q ^ m)) ℝ
  | 0 => 1
  | m + 1 => (kroneckerFin (tensorPowMat M m) M).submatrix
      (finCongr (pow_succ q m)) (finCongr (pow_succ q m))

/-- **Theorem 15.11 (100% Unconditional Core ATG — Tensor-Power Adelic Amplification Theorem)**:
For EVERY `q ≥ 1`, positive Smith-factor vector `d : Fin q → ℕ`, real matrix `M ∈ M_q(ℝ)` with
`∏_j d_j ≤ |det M|`, finite set `S` of primes, scale `λ > 0`, and EVERY tensor power `m ≥ 1`:
1. `matrixLocalLoss (tensorPowVec d m) p λ = m · matrixLocalLoss d p λ` for every prime `p`;
2. `frobeniusNorm (tensorPowMat M m) = (frobeniusNorm M) ^ m` and
   `|(tensorPowMat M m).det| = |M.det| ^ (m * q ^ (m - 1))`;
3. `∏_k tensorPowVec d m k ≤ |(tensorPowMat M m).det|`, yielding the exact tensor-amplified
   simultaneous adelic comparison:
   `m · ∑_{p ∈ S} matrixLocalLoss d p λ = ∑_{p ∈ S} matrixLocalLoss (tensorPowVec d m) p λ ≤ m · λ · log ‖M‖_F`. -/
theorem atg_tensor_power_adelic_amplification {q : ℕ} (hq : 1 ≤ q)
    (d : Fin q → ℕ) (hd : ∀ j, 0 < d j)
    (M : Matrix (Fin q) (Fin q) ℝ)
    (hminor : ((∏ j : Fin q, d j : ℕ) : ℝ) ≤ |M.det|)
    (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) {lam : ℝ} (hlam : 0 < lam)
    {m : ℕ} (hm : 1 ≤ m) :
    (∀ p, p.Prime →
      matrixLocalLoss (tensorPowVec d m) p lam = (m : ℝ) * matrixLocalLoss d p lam) ∧
    frobeniusNorm (tensorPowMat M m) = (frobeniusNorm M) ^ m ∧
    |(tensorPowMat M m).det| = |M.det| ^ (m * q ^ (m - 1)) ∧
    ((∏ k : Fin (q ^ m), tensorPowVec d m k : ℕ) : ℝ) ≤ |(tensorPowMat M m).det| ∧
    (m : ℝ) * (∑ p ∈ S, matrixLocalLoss d p lam) ≤ (m : ℝ) * (lam * Real.log (frobeniusNorm M)) := by
  have hpos : ∀ n k, 0 < tensorPowVec d n k := by
    intro n
    induction n with
    | zero => intro _; simp [tensorPowVec]
    | succ n ih =>
      intro k
      dsimp only [tensorPowVec, kroneckerVec]
      exact Nat.mul_pos (ih _) (hd _)
  have hloss_congr : ∀ {a b : ℕ} (heq : a = b) (v : Fin b → ℕ) (p : ℕ),
      matrixLocalLoss (fun k : Fin a => v (finCongr heq k)) p lam =
        matrixLocalLoss v p lam := by
    intro a b heq v p; subst heq; rfl
  have hloss_pow : ∀ n p, p.Prime →
      matrixLocalLoss (tensorPowVec d n) p lam = (n : ℝ) * matrixLocalLoss d p lam := by
    intro n p hp
    induction n with
    | zero =>
      unfold matrixLocalLoss tensorPowVec
      simp only [Nat.factorization_one, Finsupp.coe_zero, Pi.zero_apply, Nat.cast_zero, mul_zero,
        neg_zero, Real.rpow_zero, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
        nsmul_eq_mul, mul_one, pow_zero, Nat.cast_one, div_one, Real.log_one, zero_mul]
    | succ n ih =>
      have hqn : 1 ≤ q ^ n := Nat.one_le_pow n q (by omega)
      change matrixLocalLoss (fun k => kroneckerVec (tensorPowVec d n) d
        (finCongr (pow_succ q n) k)) p lam = _
      rw [hloss_congr (pow_succ q n) (kroneckerVec (tensorPowVec d n) d) p]
      have hadd := (atg_local_loss_direct_sum_and_kronecker hqn hq (tensorPowVec d n) d
        (hpos n) hd hp lam (fun _ => 0) (fun _ => 0) (fun _ => le_rfl) (fun _ => le_rfl)).1
      rw [hadd, ih, Nat.cast_succ]; ring
  have hfrob_congr : ∀ {a b : ℕ} (heq : a = b) (A : Matrix (Fin b) (Fin b) ℝ),
      frobeniusNorm (A.submatrix (finCongr heq) (finCongr heq)) = frobeniusNorm A := by
    intro a b heq A; subst heq; rfl
  have hdet_congr : ∀ {a b : ℕ} (heq : a = b) (A : Matrix (Fin b) (Fin b) ℝ),
      (A.submatrix (finCongr heq) (finCongr heq)).det = A.det := by
    intro a b heq A; subst heq; rfl
  have hfrob_pow : ∀ n, frobeniusNorm (tensorPowMat M n) = (frobeniusNorm M) ^ n := by
    intro n
    induction n with
    | zero =>
      have h1_sub : tensorPowMat M 0 =
          (1 : Matrix (Fin 1) (Fin 1) ℝ).submatrix (finCongr (pow_zero q)) (finCongr (pow_zero q)) := by
        ext i j
        simp only [tensorPowMat, Matrix.submatrix_apply, Matrix.one_apply,
          EmbeddingLike.apply_eq_iff_eq]
      rw [h1_sub, hfrob_congr (pow_zero q) (1 : Matrix (Fin 1) (Fin 1) ℝ)]
      unfold frobeniusNorm frobeniusNormSq
      simp
    | succ n ih =>
      dsimp only [tensorPowMat]
      rw [hfrob_congr (pow_succ q n), (atg_kronecker_frobenius_and_det_exact _ _).2.1, ih,
        pow_succ]
  have hdet_pow : ∀ n, 1 ≤ n →
      |(tensorPowMat M n).det| = |M.det| ^ (n * q ^ (n - 1)) := by
    intro n hn
    induction n with
    | zero => omega
    | succ n ih =>
      dsimp only [tensorPowMat]
      rw [hdet_congr (pow_succ q n), (atg_kronecker_frobenius_and_det_exact _ _).2.2,
        abs_mul, abs_pow, abs_pow]
      cases n with
      | zero =>
        change |(1 : Matrix (Fin (q ^ 0)) (Fin (q ^ 0)) ℝ).det| ^ q * |M.det| ^ (q ^ 0) =
          |M.det| ^ (1 * q ^ 0)
        rw [Matrix.det_one]
        simp
      | succ n' =>
        rw [ih (by omega), ← pow_mul, ← pow_add]
        congr 1
        simp only [Nat.add_sub_cancel]
        rw [pow_succ]; ring
  have hprod_pow : ∀ n, 1 ≤ n →
      ∏ k : Fin (q ^ n), tensorPowVec d n k = (∏ j : Fin q, d j) ^ (n * q ^ (n - 1)) := by
    intro n hn
    induction n with
    | zero => omega
    | succ n ih =>
      have hre : (∏ k : Fin (q ^ (n + 1)), tensorPowVec d (n + 1) k) =
          ∏ k : Fin (q ^ n * q), kroneckerVec (tensorPowVec d n) d k :=
        Fintype.prod_equiv (finCongr (pow_succ q n)) _ _ (fun _ => rfl)
      rw [hre]
      have hkron_prod :
          (∏ k : Fin (q ^ n * q), kroneckerVec (tensorPowVec d n) d k) =
            (∏ i : Fin (q ^ n), tensorPowVec d n i) ^ q * (∏ j : Fin q, d j) ^ (q ^ n) := by
        dsimp only [kroneckerVec]
        rw [Fintype.prod_equiv finProdFinEquiv.symm _
          (fun ab : Fin (q ^ n) × Fin q => tensorPowVec d n ab.1 * d ab.2) (fun _ => rfl),
          Fintype.prod_prod_type]
        simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
          Finset.prod_pow]
      rw [hkron_prod]
      cases n with
      | zero =>
        simp [tensorPowVec]
      | succ n' =>
        rw [ih (by omega), ← pow_mul, ← pow_add]
        congr 1
        simp only [Nat.add_sub_cancel]
        rw [pow_succ]; ring
  have hminor_pow : ((∏ k : Fin (q ^ m), tensorPowVec d m k : ℕ) : ℝ) ≤
      |(tensorPowMat M m).det| := by
    rw [hprod_pow m hm, hdet_pow m hm, Nat.cast_pow]
    exact pow_le_pow_left₀ (by positivity) hminor _
  have hcomp_pow := atg_matrix_adelic_comparison_frobenius (Nat.one_le_pow m q (by omega))
    (tensorPowVec d m) (hpos m) (tensorPowMat M m) hminor_pow S hS hlam
  have hlhs_eq : ∑ p ∈ S, matrixLocalLoss (tensorPowVec d m) p lam =
      (m : ℝ) * ∑ p ∈ S, matrixLocalLoss d p lam := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun p hp => hloss_pow m p (hS p hp)
  have hrhs_eq : lam * Real.log (frobeniusNorm (tensorPowMat M m)) =
      (m : ℝ) * (lam * Real.log (frobeniusNorm M)) := by
    rw [hfrob_pow m, Real.log_pow]; ring
  rw [hlhs_eq, hrhs_eq] at hcomp_pow
  exact ⟨hloss_pow m, hfrob_pow m, hdet_pow m hm, hminor_pow, hcomp_pow⟩

end PillarII_CoreATGTensorGeometry

/-! ============================================================================
    PILLAR III: 100%-UNCONDITIONAL SHARP NAIR–HANSON LCM SANDWICH &
    UNIVERSAL ERDŐS #677 FACTOR-3 EXCLUSION (`m + 1 < 3 (n + k)`)
    ============================================================================ -/

section PillarIII_NairHansonErdos677

/-- Exact rational finite-difference identity underlying Nair's (1982) proof of
`2^k ≤ lcm(1, …, k)`:
`∑_{j=0}^n (-1)^j * C(n, j) / (m + j + 1) = m! * n! / (m + n + 1)!`. -/
private lemma nair_finite_diff_identity :
    ∀ (n m : ℕ),
      (∑ j ∈ Finset.range (n + 1),
        ((-1 : ℚ) ^ j * (Nat.choose n j : ℚ)) / ((m + j + 1 : ℕ) : ℚ)) =
      ((m.factorial * n.factorial : ℕ) : ℚ) / (((m + n + 1).factorial : ℕ) : ℚ) := by
  intro n
  induction n with
  | zero =>
    intro m
    simp only [Nat.zero_add, Finset.sum_range_one, pow_zero, Nat.choose_self, Nat.cast_one,
      mul_one, add_zero, Nat.factorial_zero, Nat.factorial_succ, Nat.cast_mul]
    have hm : ((m.factorial : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero m)
    have hm1 : (((m + 1 : ℕ) : ℚ)) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    field_simp [hm, hm1]
  | succ n ih =>
    intro m
    -- Split `j = 0`, `1 ≤ j ≤ n`, and `j = n + 1`, using Pascal's rule `C(n+1, j+1) = C(n, j) + C(n, j+1)`
    have hsplit :
        (∑ j ∈ Finset.range (n + 2),
          ((-1 : ℚ) ^ j * (Nat.choose (n + 1) j : ℚ)) / ((m + j + 1 : ℕ) : ℚ)) =
        (∑ j ∈ Finset.range (n + 1),
          ((-1 : ℚ) ^ j * (Nat.choose n j : ℚ)) / ((m + j + 1 : ℕ) : ℚ)) -
        (∑ j ∈ Finset.range (n + 1),
          ((-1 : ℚ) ^ j * (Nat.choose n j : ℚ)) / (((m + 1) + j + 1 : ℕ) : ℚ)) := by
      rw [Finset.sum_range_succ' _ (n + 1)]
      simp only [pow_zero, Nat.choose_zero_right, Nat.cast_one, mul_one, add_zero]
      -- Expand the `j + 1` sum using Pascal's identity
      have hpascal : ∀ j ∈ Finset.range (n + 1),
          ((-1 : ℚ) ^ (j + 1) * (Nat.choose (n + 1) (j + 1) : ℚ)) / ((m + (j + 1) + 1 : ℕ) : ℚ) =
          ((-1 : ℚ) ^ (j + 1) * (Nat.choose n (j + 1) : ℚ)) / ((m + (j + 1) + 1 : ℕ) : ℚ) -
          ((-1 : ℚ) ^ j * (Nat.choose n j : ℚ)) / (((m + 1) + j + 1 : ℕ) : ℚ) := by
        intro j _
        rw [Nat.choose_succ_succ, Nat.cast_add, pow_succ]
        have hidx : m + (j + 1) + 1 = (m + 1) + j + 1 := by omega
        rw [hidx]; ring
      rw [Finset.sum_congr rfl hpascal, Finset.sum_sub_distrib]
      -- Combine the `j = 0` term with the `Nat.choose n (j + 1)` sum (noting `Nat.choose n (n + 1) = 0`)
      have hfirst :
          (∑ j ∈ Finset.range (n + 1),
            ((-1 : ℚ) ^ (j + 1) * (Nat.choose n (j + 1) : ℚ)) / ((m + (j + 1) + 1 : ℕ) : ℚ)) +
          1 / ((m + 1 : ℕ) : ℚ) =
          ∑ j ∈ Finset.range (n + 1),
            ((-1 : ℚ) ^ j * (Nat.choose n j : ℚ)) / ((m + j + 1 : ℕ) : ℚ) := by
        rw [Finset.sum_range_succ (fun j =>
            ((-1 : ℚ) ^ (j + 1) * (Nat.choose n (j + 1) : ℚ)) / ((m + (j + 1) + 1 : ℕ) : ℚ)) n,
          Nat.choose_eq_zero_of_lt (Nat.lt_succ_self n), Nat.cast_zero, mul_zero, zero_div, add_zero]
        rw [Finset.sum_range_succ' _ n]
        simp only [pow_zero, Nat.choose_zero_right, Nat.cast_one, mul_one, add_zero]
      linarith
    rw [hsplit, ih m, ih (m + 1)]
    have hidx : m + 1 + n + 1 = m + (n + 1) + 1 := by omega
    rw [hidx]
    have hfac_mn : (m + (n + 1) + 1).factorial = (m + n + 2) * (m + n + 1).factorial := by
      rw [show m + (n + 1) + 1 = (m + n + 1) + 1 by omega, Nat.factorial_succ]
    have hfac_m1 : (m + 1).factorial = (m + 1) * m.factorial := Nat.factorial_succ m
    have hfac_n1 : (n + 1).factorial = (n + 1) * n.factorial := Nat.factorial_succ n
    rw [hfac_mn, hfac_m1, hfac_n1]
    push_cast
    have h1 : ((m + n + 1).factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have h2 : ((m + n + 2 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    field_simp [h1, h2]
    ring

/-- Exact Nair divisibility: for all `m, n : ℕ`,
`(m + n + 1) * Nat.choose (m + n) m ∣ blockLcm 0 (m + n + 1)`. -/
private lemma nair_choose_mul_dvd_blockLcm_zero (m n : ℕ) :
    (m + n + 1) * Nat.choose (m + n) m ∣ blockLcm 0 (m + n + 1) := by
  set L := blockLcm 0 (m + n + 1)
  have hdiv_all : ∀ j ∈ Finset.range (n + 1), m + j + 1 ∣ L := by
    intro j hj
    have hj' := Finset.mem_range.mp hj
    exact Finset.dvd_lcm (f := id) (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)
  -- Clear denominators in `nair_finite_diff_identity` by multiplying by `L`
  let S : ℤ := ∑ j ∈ Finset.range (n + 1),
    (-1 : ℤ) ^ j * (Nat.choose n j : ℤ) * ((L / (m + j + 1) : ℕ) : ℤ)
  have hSQ : (S : ℚ) = (L : ℚ) *
      (((m.factorial * n.factorial : ℕ) : ℚ) / (((m + n + 1).factorial : ℕ) : ℚ)) := by
    rw [← nair_finite_diff_identity n m, Finset.mul_sum]
    dsimp only [S]
    rw [Int.cast_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    simp only [Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_natCast]
    have hdvd := hdiv_all j hj
    have hmul : (m + j + 1) * (L / (m + j + 1)) = L := Nat.mul_div_cancel' hdvd
    have hmulQ : ((m + j + 1 : ℕ) : ℚ) * ((L / (m + j + 1) : ℕ) : ℚ) = (L : ℚ) := by
      exact_mod_cast hmul
    have hne : ((m + j + 1 : ℕ) : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    rw [← hmulQ]
    field_simp [hne]
  -- Note `(m + n + 1)! / (m! * n!) = (m + n + 1) * Nat.choose (m + n) m`
  have hchoose_fac : (m + n + 1) * Nat.choose (m + n) m * (m.factorial * n.factorial) =
      (m + n + 1).factorial := by
    have h1 := Nat.choose_mul_factorial_mul_factorial (Nat.le_add_right m n)
    rw [Nat.add_sub_cancel_left] at h1
    calc
      (m + n + 1) * Nat.choose (m + n) m * (m.factorial * n.factorial)
          = (m + n + 1) * (Nat.choose (m + n) m * m.factorial * n.factorial) := by ring
      _ = (m + n + 1) * (m + n).factorial := by rw [h1]
      _ = (m + n + 1).factorial := (Nat.factorial_succ (m + n)).symm
  have hQeq : (S : ℚ) * (((m + n + 1) * Nat.choose (m + n) m : ℕ) : ℚ) = (L : ℚ) := by
    rw [hSQ]
    have hfac_ne : (((m + n + 1).factorial : ℕ) : ℚ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
    have hchQ : (((m + n + 1) * Nat.choose (m + n) m : ℕ) : ℚ) *
        ((m.factorial * n.factorial : ℕ) : ℚ) = (((m + n + 1).factorial : ℕ) : ℚ) := by
      exact_mod_cast hchoose_fac
    field_simp [hfac_ne]
    linear_combination (L : ℚ) * hchQ
  have hZeq : S * (((m + n + 1) * Nat.choose (m + n) m : ℕ) : ℤ) = (L : ℤ) := by
    exact_mod_cast hQeq
  have hS_nn : 0 ≤ S := by
    by_contra hlt
    push Not at hlt
    have hpos_c : (0 : ℤ) < (((m + n + 1) * Nat.choose (m + n) m : ℕ) : ℤ) := by
      exact_mod_cast Nat.mul_pos (by omega) (Nat.choose_pos (Nat.le_add_right m n))
    have hL_nn : (0 : ℤ) ≤ (L : ℤ) := Nat.cast_nonneg L
    nlinarith
  refine ⟨S.toNat, ?_⟩
  have hS_eq : (S.toNat : ℤ) = S := Int.toNat_of_nonneg hS_nn
  have hZ : (((m + n + 1) * Nat.choose (m + n) m * S.toNat : ℕ) : ℤ) = (L : ℤ) := by
    push_cast at hZeq ⊢
    rw [hS_eq]
    linarith
  exact_mod_cast hZ.symm

/-- **Theorem 15.12 (100% Unconditional — Nair's Theorem (1982), Pure Algebraic Proof)**:
For **EVERY** `k ≥ 7`, `2 ^ k ≤ blockLcm 0 k` (strictly sharpening `Path12.blockLcm_zero_lower_bound`
by removing the `1 / (2m + 1)` denominator via exact rational finite differences, zero integrals!). -/
theorem blockLcm_zero_ge_two_pow {k : ℕ} (hk : 7 ≤ k) :
    2 ^ k ≤ blockLcm 0 k := by
  have hch_ge : ∀ n : ℕ, 7 ≤ n → 2 ^ n ≤ n * Nat.choose (n - 1) ((n - 1) / 2) := by
    intro n hn
    induction n with
    | zero => omega
    | succ n ih =>
      by_cases hn7 : n + 1 = 7
      · rw [hn7]; decide
      have hn_ge7 : 7 ≤ n := by omega
      have hih := ih hn_ge7
      -- Split on parity of `n`:
      rcases Nat.even_or_odd' n with ⟨r, rfl | rfl⟩
      · -- `n = 2r`, `n + 1 = 2r + 1`
        have hr : 4 ≤ r := by omega
        have h1 : (2 * r - 1) / 2 = r - 1 := by omega
        have h2 : (2 * r + 1 - 1) / 2 = r := by omega
        rw [h1] at hih
        rw [h2, Nat.add_sub_cancel]
        -- `Nat.choose (2r) r = 2 * Nat.choose (2r - 1) (r - 1)` via `r * C(2r, r) = 2r * C(2r - 1, r - 1)`
        have hbin : r * Nat.choose (2 * r) r = 2 * r * Nat.choose (2 * r - 1) (r - 1) := by
          have := Nat.add_one_mul_choose_eq (2 * r - 1) (r - 1)
          have ha : 2 * r - 1 + 1 = 2 * r := by omega
          have hb : r - 1 + 1 = r := by omega
          rw [ha, hb] at this; linarith
        have hbin2 : Nat.choose (2 * r) r = 2 * Nat.choose (2 * r - 1) (r - 1) := by
          have : r * Nat.choose (2 * r) r = r * (2 * Nat.choose (2 * r - 1) (r - 1)) := by linarith
          exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < r) this
        rw [hbin2, pow_succ]
        have : 2 * (2 * r * Nat.choose (2 * r - 1) (r - 1)) ≤
            (2 * r + 1) * (2 * Nat.choose (2 * r - 1) (r - 1)) := by
          calc
            2 * (2 * r * Nat.choose (2 * r - 1) (r - 1))
                = (2 * r) * (2 * Nat.choose (2 * r - 1) (r - 1)) := by ring
            _ ≤ (2 * r + 1) * (2 * Nat.choose (2 * r - 1) (r - 1)) :=
                Nat.mul_le_mul_right _ (by omega)
        omega
      · -- `n = 2r + 1`, `n + 1 = 2r + 2`
        have hr : 3 ≤ r := by omega
        have h1 : (2 * r + 1 - 1) / 2 = r := by omega
        have h2 : (2 * r + 1 + 1 - 1) / 2 = r := by omega
        rw [h1, Nat.add_sub_cancel] at hih
        rw [h2, Nat.add_sub_cancel]
        -- `(r + 1) * C(2r + 1, r) = (2r + 1) * C(2r, r)` (since `C(2r+1, r) = C(2r+1, r+1)`)
        have hsym : Nat.choose (2 * r + 1) r = Nat.choose (2 * r + 1) (r + 1) := by
          rw [← Nat.choose_symm (by omega : r ≤ 2 * r + 1)]
          congr 1; omega
        have hbin : (r + 1) * Nat.choose (2 * r + 1) r = (2 * r + 1) * Nat.choose (2 * r) r := by
          rw [hsym]
          have := Nat.add_one_mul_choose_eq (2 * r) r
          linarith
        have hmul : (2 * r + 2) * Nat.choose (2 * r + 1) r = 2 * ((2 * r + 1) * Nat.choose (2 * r) r) := by
          linarith
        rw [show 2 * r + 1 + 1 = 2 * r + 2 by omega, hmul, pow_succ]
        omega
  set m := (k - 1) / 2
  set n := k - 1 - m
  have hmn : m + n + 1 = k := by omega
  have hmn0 : m + n = k - 1 := by omega
  have hdvd := nair_choose_mul_dvd_blockLcm_zero m n
  rw [hmn, hmn0] at hdvd
  have hpos : 0 < blockLcm 0 k := Nat.pos_of_ne_zero (by
    intro h0
    unfold blockLcm at h0
    rw [Finset.lcm_eq_zero_iff] at h0
    rcases h0 with ⟨x, hx, hx0⟩
    have h1 := (Finset.mem_Icc.mp hx).1
    dsimp only [id_eq] at hx0
    omega)
  exact le_trans (hch_ge k hk) (Nat.le_of_dvd hpos hdvd)

/-! ### Hanson's Theorem (1972): Pure Elementary Multinomial Proof of `blockLcm 0 k < 3 ^ k` -/

/-- Exact 52-step incremental multiple witness covering `[1, 1956]` for `blockLcm 0 n < 3 ^ n`,
split into two 26-step halves at `b = 180` for shallow kernel reduction depth. -/
private def hansonBaseSteps1 : List (ℕ × ℕ × ℕ) := [
  (1, 2, 2), (3, 4, 6), (5, 6, 5), (7, 8, 14), (9, 10, 3),
  (11, 12, 11), (13, 16, 26), (17, 18, 17), (19, 22, 19), (23, 28, 345),
  (29, 30, 29), (31, 36, 62), (37, 42, 1517), (43, 46, 43), (47, 52, 329),
  (53, 60, 3127), (61, 70, 8174), (71, 78, 5183), (79, 88, 19671), (89, 100, 8633),
  (101, 108, 1113121), (109, 120, 12317), (121, 136, 1830070), (137, 150, 2837407),
  (151, 166, 3864241), (167, 180, 67229357)
]

private def hansonBaseSteps2 : List (ℕ × ℕ × ℕ) := [
  (181, 196, 6672203), (197, 222, 8271833),
  (223, 242, 155574017562503), (243, 268, 101792046), (269, 292, 27298766056493),
  (293, 316, 8756100193), (317, 352, 29975752800679), (353, 388, 47844898205448131),
  (389, 430, 4467904766228903), (431, 466, 1589563458401864243329),
  (467, 508, 13425528102933757), (509, 568, 592056573877618202434),
  (569, 618, 5393275510996874413384478429), (619, 676, 99696156416715254844392495),
  (677, 742, 134891517957585028517138097), (743, 822, 64559581647712295714791563201217),
  (823, 910, 4083389041378498962583774302458888282417),
  (911, 1008, 17094090090634477895926046140097153593273),
  (1009, 1096, 4054936729805777443204758877717968250804324046),
  (1097, 1212, 6898677862957343532028244035013237406511309),
  (1213, 1320, 70225520900859282915476232910264462357301578700846677387),
  (1321, 1458, 90564367230968345836209767687404151479659584273628047),
  (1459, 1600, 4679709523927443022596473416686711499382272933399082055936239857),
  (1601, 1752, 1912867531358115555185447657518626935801311257974253597965275985658401),
  (1753, 1930, 15192771051298232739057579092171470090283458818973669646756637554451421),
  (1931, 1956, 14193295224877)
]

private def fastPow (b e : ℕ) : ℕ :=
  (b ^ 200) ^ (e / 200) * b ^ (e % 200)

private lemma fastPow_eq_pow (b e : ℕ) : fastPow b e = b ^ e := by
  unfold fastPow
  rw [← Nat.pow_mul, ← Nat.pow_add, Nat.div_add_mod]

private def checkAllDivRangeAux (U : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, a, len => len == 0 || (len == 1 && U % a == 0)
  | fuel + 1, a, len =>
    if len == 0 then true
    else if len == 1 then U % a == 0
    else
      let mid := len / 2
      checkAllDivRangeAux U fuel a mid &&
      checkAllDivRangeAux U fuel (a + mid) (len - mid)

private lemma checkAllDivRangeAux_sound (U : ℕ) :
    ∀ fuel a len : ℕ, len ≤ 2 ^ fuel →
      checkAllDivRangeAux U fuel a len = true → ∀ j < len, a + j ∣ U := by
  intro fuel
  induction fuel with
  | zero =>
    intro a len hlen hok j hj
    have hlen1 : len = 1 := by simp at hlen; omega
    subst hlen1
    have hj0 : j = 0 := by omega
    subst hj0
    simp only [checkAllDivRangeAux, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq] at hok
    rcases hok with h | ⟨_, h⟩
    · omega
    · simpa using Nat.dvd_of_mod_eq_zero h
  | succ fuel ih =>
    intro a len hlen hok j hj
    unfold checkAllDivRangeAux at hok
    simp only [beq_iff_eq] at hok
    split_ifs at hok with h0 h1
    · omega
    · have hj0 : j = 0 := by omega
      subst hj0
      simp only [beq_iff_eq] at hok
      simpa using Nat.dvd_of_mod_eq_zero hok
    · simp only [Bool.and_eq_true] at hok
      have hpow : 2 ^ (fuel + 1) = 2 * 2 ^ fuel := by rw [pow_succ]; ring
      by_cases hjm : j < len / 2
      · exact ih a (len / 2) (by omega) hok.1 j hjm
      · have h2 := ih (a + len / 2) (len - len / 2) (by omega) hok.2 (j - len / 2) (by omega)
        have heq : a + len / 2 + (j - len / 2) = a + j := by omega
        rwa [heq] at h2

private def hansonCheckState : List (ℕ × ℕ × ℕ) → ℕ → ℕ → Option (ℕ × ℕ)
  | [], prev_b, U => some (prev_b, U)
  | (a, b, step) :: rest, prev_b, U =>
    if (a == prev_b + 1) && (a ≤ b) && (b + 1 - a ≤ 256) && (0 < step) then
      let U' := U * step
      if checkAllDivRangeAux U' 8 a (b + 1 - a) && (U' < fastPow 3 a) then
        hansonCheckState rest b U'
      else none
    else none

private lemma hansonCheckState_sound (steps : List (ℕ × ℕ × ℕ)) (prev_b U end_b end_U : ℕ)
    (hU_pos : 0 < U) (hdiv : ∀ i, 1 ≤ i → i ≤ prev_b → i ∣ U)
    (hok : hansonCheckState steps prev_b U = some (end_b, end_U)) :
    0 < end_U ∧ (∀ i, 1 ≤ i → i ≤ end_b → i ∣ end_U) ∧
      (∀ n, prev_b < n → n ≤ end_b → blockLcm 0 n < 3 ^ n) := by
  induction steps generalizing prev_b U with
  | nil =>
    simp only [hansonCheckState, Option.some.injEq, Prod.mk.injEq] at hok
    rcases hok with ⟨rfl, rfl⟩
    exact ⟨hU_pos, hdiv, fun n hn1 hn2 => by omega⟩
  | cons hd rest ih =>
    rcases hd with ⟨a, b, step⟩
    unfold hansonCheckState at hok
    split_ifs at hok with hcond1
    dsimp only at hok
    split_ifs at hok with hcond2
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hcond1 hcond2
    rcases hcond1 with ⟨⟨⟨ha, hab⟩, hlen_le⟩, hstep_pos⟩
    rcases hcond2 with ⟨hdiv_new, hlt_pow⟩
    rw [fastPow_eq_pow 3 a] at hlt_pow
    set U' := U * step
    have hU'_pos : 0 < U' := Nat.mul_pos hU_pos hstep_pos
    have hdiv' : ∀ i, 1 ≤ i → i ≤ b → i ∣ U' := by
      intro i hi1 hib
      by_cases hip : i ≤ prev_b
      · exact dvd_mul_of_dvd_left (hdiv i hi1 hip) step
      · have hja : i - a < b + 1 - a := by omega
        have hEq : a + (i - a) = i := by omega
        rw [← hEq]
        exact checkAllDivRangeAux_sound U' 8 a (b + 1 - a)
          (by rw [show 2 ^ 8 = 256 by decide]; exact hlen_le)
          hdiv_new (i - a) hja
    have hrest := ih b U' hU'_pos hdiv' hok
    refine ⟨hrest.1, hrest.2.1, fun n hn1 hn2 => ?_⟩
    by_cases hnb : n ≤ b
    · have hbdvd : blockLcm 0 n ∣ U' := by
        unfold blockLcm
        refine Finset.lcm_dvd fun i hi => ?_
        have hi' := Finset.mem_Icc.mp hi
        exact hdiv' i (by omega) (by omega)
      have hle : blockLcm 0 n ≤ U' := Nat.le_of_dvd hU'_pos hbdvd
      have hpow : 3 ^ a ≤ 3 ^ n := Nat.pow_le_pow_right (by omega) (by omega)
      omega
    · exact hrest.2.2 n (by omega) hn2

private lemma hanson_base_le_1956 (n : ℕ) (hn1 : 1 ≤ n) (hn2 : n ≤ 1956) :
    blockLcm 0 n < 3 ^ n := by
  have h1 : hansonCheckState hansonBaseSteps1 0 1 =
      some (180, 1289494614414635084884678239799219980907919666679843581569982055265585117488000) := by
    decide
  have h1_res := hansonCheckState_sound hansonBaseSteps1 0 1 180
    1289494614414635084884678239799219980907919666679843581569982055265585117488000
    one_pos (by omega) h1
  by_cases hn180 : n ≤ 180
  · exact h1_res.2.2 n hn1 hn180
  · have h2_fst : (hansonCheckState hansonBaseSteps2 180
        1289494614414635084884678239799219980907919666679843581569982055265585117488000).map
        Prod.fst = some 1956 := by decide
    rcases h2 : hansonCheckState hansonBaseSteps2 180
        1289494614414635084884678239799219980907919666679843581569982055265585117488000 with
      _ | ⟨end_b, end_U⟩
    · rw [h2] at h2_fst; simp at h2_fst
    · rw [h2] at h2_fst
      have heb : end_b = 1956 := by simpa using h2_fst
      subst heb
      exact (hansonCheckState_sound hansonBaseSteps2 180 _ 1956 end_U
        h1_res.1 h1_res.2.1 h2).2.2 n (by omega) hn2

/-- Exact 5-term Sylvester floor surplus on `[1, 1805]`. -/
private lemma sylvester5_floor_surplus_lt (x : ℕ) (hx1 : 1 ≤ x) (hx2 : x < 1806) :
    x / 2 + x / 3 + x / 7 + x / 43 + x / 1806 + 1 ≤ x := by
  have hfin : ∀ p : Fin 43, ∀ q : Fin 42,
      let v := 42 * p.val + q.val + 1
      v < 1806 → v / 2 + v / 3 + v / 7 + v / 43 + v / 1806 + 1 ≤ v := by decide
  have h := hfin ⟨(x - 1) / 42, by omega⟩ ⟨(x - 1) % 42, by omega⟩
  have hEq : 42 * ((x - 1) / 42) + (x - 1) % 42 + 1 = x := by omega
  dsimp only at h
  rw [hEq] at h
  exact h hx2

private lemma sylvester5_floor_le (x : ℕ) :
    x / 2 + x / 3 + x / 7 + x / 43 + x / 1806 ≤ x := by omega

/-- Nested 4-step binary binomial bound for the 5-term multinomial coefficient at
`(903 + 602 + 258 + 42 + 1)^n = 1806^n`. -/
private lemma multinomial5_bound {a' b c d e n : ℕ} (hsum : a' + b + c + d + e = n) :
    Nat.choose n a' * Nat.choose (b + c + d + e) b *
      Nat.choose (c + d + e) c * Nat.choose (d + e) d ≤
      2 ^ a' * 3 ^ b * 7 ^ c * 43 ^ d * 1806 ^ e := by
  have hbin : ∀ x y s t : ℕ, t ≤ s → Nat.choose s t * x ^ t * y ^ (s - t) ≤ (x + y) ^ s := by
    intro x y s t hts
    rw [add_pow]
    have hmem : t ∈ Finset.range (s + 1) := Finset.mem_range.mpr (by omega)
    have hle := Finset.single_le_sum (f := fun k => x ^ k * y ^ (s - k) * Nat.choose s k)
      (fun _ _ => Nat.zero_le _) hmem
    linarith
  have h1 := hbin 903 903 n a' (by omega)
  have h2 := hbin 602 301 (b + c + d + e) b (by omega)
  have h3 := hbin 258 43 (c + d + e) c (by omega)
  have h4 := hbin 42 1 (d + e) d (by omega)
  have hs1 : n - a' = b + c + d + e := by omega
  have hs2 : b + c + d + e - b = c + d + e := by omega
  have hs3 : c + d + e - c = d + e := by omega
  have hs4 : d + e - d = e := by omega
  rw [hs1] at h1; rw [hs2] at h2; rw [hs3] at h3; rw [hs4] at h4
  have hprod :
      (Nat.choose n a' * Nat.choose (b + c + d + e) b *
        Nat.choose (c + d + e) c * Nat.choose (d + e) d) *
        (903 ^ a' * 602 ^ b * 258 ^ c * 42 ^ d) *
        (903 ^ (b + c + d + e) * 301 ^ (c + d + e) * 43 ^ (d + e)) ≤
      1806 ^ n * (903 ^ (b + c + d + e) * 301 ^ (c + d + e) * 43 ^ (d + e)) := by
    have h12 := Nat.mul_le_mul h1 h2
    have h34 := Nat.mul_le_mul h3 h4
    have h1234 := Nat.mul_le_mul h12 h34
    have hlhs :
        Nat.choose n a' * 903 ^ a' * 903 ^ (b + c + d + e) *
          (Nat.choose (b + c + d + e) b * 602 ^ b * 301 ^ (c + d + e)) *
          (Nat.choose (c + d + e) c * 258 ^ c * 43 ^ (d + e) *
            (Nat.choose (d + e) d * 42 ^ d * 1 ^ e)) =
        (Nat.choose n a' * Nat.choose (b + c + d + e) b *
          Nat.choose (c + d + e) c * Nat.choose (d + e) d) *
          (903 ^ a' * 602 ^ b * 258 ^ c * 42 ^ d) *
          (903 ^ (b + c + d + e) * 301 ^ (c + d + e) * 43 ^ (d + e)) := by
      rw [one_pow, mul_one]; ring
    have hrhs :
        (903 + 903) ^ n * (602 + 301) ^ (b + c + d + e) *
          ((258 + 43) ^ (c + d + e) * (42 + 1) ^ (d + e)) =
        1806 ^ n * (903 ^ (b + c + d + e) * 301 ^ (c + d + e) * 43 ^ (d + e)) := by
      norm_num; ring
    linarith
  have hcancel1 :
      (Nat.choose n a' * Nat.choose (b + c + d + e) b *
        Nat.choose (c + d + e) c * Nat.choose (d + e) d) *
        (903 ^ a' * 602 ^ b * 258 ^ c * 42 ^ d) ≤ 1806 ^ n :=
    Nat.le_of_mul_le_mul_right hprod (by positivity)
  have h1806 : 1806 ^ n =
      (2 ^ a' * 3 ^ b * 7 ^ c * 43 ^ d * 1806 ^ e) *
        (903 ^ a' * 602 ^ b * 258 ^ c * 42 ^ d) := by
    rw [← hsum]
    simp only [pow_add]
    have h1806_2 : (1806 : ℕ) ^ a' = 2 ^ a' * 903 ^ a' := by
      rw [show (1806 : ℕ) = 2 * 903 by norm_num, mul_pow]
    have h1806_3 : (1806 : ℕ) ^ b = 3 ^ b * 602 ^ b := by
      rw [show (1806 : ℕ) = 3 * 602 by norm_num, mul_pow]
    have h1806_7 : (1806 : ℕ) ^ c = 7 ^ c * 258 ^ c := by
      rw [show (1806 : ℕ) = 7 * 258 by norm_num, mul_pow]
    have h1806_43 : (1806 : ℕ) ^ d = 43 ^ d * 42 ^ d := by
      rw [show (1806 : ℕ) = 43 * 42 by norm_num, mul_pow]
    rw [h1806_2, h1806_3, h1806_7, h1806_43]; ring
  rw [h1806] at hcancel1
  exact Nat.le_of_mul_le_mul_right hcancel1 (by positivity)

private lemma hanson_poly_exp_bound (n : ℕ) (hn : 1957 ≤ n) :
    (n + 8) ^ 4 * 64 ^ n < 65 ^ n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hbase : n + 1 = 1957
    · rw [hbase]
      have hbase_alg : ∀ A B C D E k m r : ℕ, 0 < A → 0 < B → 0 < C →
          A * C ^ k ≤ B * D ^ k →
          E * B ^ m * C ^ r < A ^ m * D ^ r →
          E * C ^ (k * m + r) < D ^ (k * m + r) := by
        intro A B C D E k m r hA hB hC hstep hrem
        have hpow : A ^ m * C ^ (k * m) ≤ B ^ m * D ^ (k * m) := by
          have h := Nat.pow_le_pow_left hstep m
          repeat rw [Nat.mul_pow] at h
          repeat rw [← Nat.pow_mul] at h
          exact h
        have hmul1 : (E * B ^ m * C ^ r) * (A ^ m * C ^ (k * m)) <
            (A ^ m * D ^ r) * (A ^ m * C ^ (k * m)) :=
          Nat.mul_lt_mul_of_pos_right hrem (Nat.mul_pos (Nat.pow_pos hA) (Nat.pow_pos hC))
        have hmul2 : (A ^ m * D ^ r) * (A ^ m * C ^ (k * m)) ≤
            (A ^ m * D ^ r) * (B ^ m * D ^ (k * m)) :=
          Nat.mul_le_mul_left _ hpow
        have hchain : (A ^ m * B ^ m) * (E * C ^ (k * m + r)) <
            (A ^ m * B ^ m) * D ^ (k * m + r) := by
          have hlhs : (A ^ m * B ^ m) * (E * C ^ (k * m + r)) =
              (E * B ^ m * C ^ r) * (A ^ m * C ^ (k * m)) := by
            rw [Nat.pow_add]; ring
          have hrhs : (A ^ m * B ^ m) * D ^ (k * m + r) =
              (A ^ m * D ^ r) * (B ^ m * D ^ (k * m)) := by
            rw [Nat.pow_add]; ring
          rw [hlhs, hrhs]
          exact lt_of_lt_of_le hmul1 hmul2
        exact Nat.lt_of_mul_lt_mul_left hchain
      have h := hbase_alg 2739 1000 64 65 ((1957 + 8) ^ 4) 65 30 7
        (by decide) (by decide) (by decide) (by norm_num) (by norm_num)
      rw [show 65 * 30 + 7 = 1957 by decide] at h
      exact h
    have hn_ge : 1957 ≤ n := by omega
    have hih := ih hn_ge
    have hstep : 64 * (n + 9) ^ 4 < 65 * (n + 8) ^ 4 := by
      set u := n + 8
      have hu : 1965 ≤ u := by dsimp [u]; omega
      have h1 : 64 * (u + 1) ^ 4 + u ^ 4 =
          65 * u ^ 4 + (256 * u ^ 3 + 384 * u ^ 2 + 256 * u + 64) := by ring
      have h2 : 256 * u ^ 3 + 384 * u ^ 2 + 256 * u + 64 < u ^ 4 := by
        have hu2 : 1965 * u ≤ u ^ 2 := by nlinarith
        have hu3 : 1965 * u ^ 2 ≤ u ^ 3 := by nlinarith
        have hu4 : 1965 * u ^ 3 ≤ u ^ 4 := by nlinarith
        nlinarith
      have h3 : n + 9 = u + 1 := rfl
      rw [h3]; omega
    have h1 : (n + 1 + 8) ^ 4 * 64 ^ (n + 1) = (64 * (n + 9) ^ 4) * 64 ^ n := by
      rw [pow_succ 64 n]; ring
    have h2 : (64 * (n + 9) ^ 4) * 64 ^ n < (65 * (n + 8) ^ 4) * 64 ^ n :=
      Nat.mul_lt_mul_of_pos_right hstep (by positivity)
    have h3 : (65 * (n + 8) ^ 4) * 64 ^ n < 65 * 65 ^ n := by
      have := Nat.mul_lt_mul_of_pos_left hih (by omega : 0 < 65)
      linarith
    rw [pow_succ 65 n]
    linarith

private lemma hanson_const_ineq :
    2 ^ 903 * 3 ^ 603 * 7 ^ 258 * 43 ^ 42 * 1806 * 65 ^ 1806 ≤ 3 ^ 1806 * 64 ^ 1806 := by
  have hconst_alg : ∀ (m' u v : ℕ), 0 < u → 0 < v →
      u * (2 ^ 21 * 7 ^ 6 * 43 * 65 ^ 42) ≤ v * (3 ^ 28 * 64 ^ 42) →
      (3 * 1806) * v ^ (m' + 1) ≤ 43 * u ^ (m' + 1) →
      2 ^ (21 * (m' + 1)) * 3 ^ (14 * (m' + 1) + 1) * 7 ^ (6 * (m' + 1)) *
        43 ^ m' * 1806 * 65 ^ (42 * (m' + 1)) ≤
        3 ^ (42 * (m' + 1)) * 64 ^ (42 * (m' + 1)) := by
    intro m' u v hu hv h1 h2
    set m := m' + 1
    have h1_pow : u ^ m * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m * 65 ^ (42 * m)) ≤
        v ^ m * (3 ^ (28 * m) * 64 ^ (42 * m)) := by
      have h := Nat.pow_le_pow_left h1 m
      repeat rw [Nat.mul_pow] at h
      repeat rw [← Nat.pow_mul] at h
      exact h
    have hmul : (43 * u ^ m) * ((3 * 1806) * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m' * 65 ^ (42 * m))) ≤
        (43 * u ^ m) * (3 ^ (28 * m) * 64 ^ (42 * m)) := by
      have hlhs : (43 * u ^ m) * ((3 * 1806) * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m' * 65 ^ (42 * m))) =
          (3 * 1806) * (u ^ m * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m * 65 ^ (42 * m))) := by
        have h43 : 43 ^ m = 43 ^ m' * 43 := Nat.pow_succ 43 m'
        rw [h43]; ring
      rw [hlhs]
      calc
        (3 * 1806) * (u ^ m * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m * 65 ^ (42 * m)))
            ≤ (3 * 1806) * (v ^ m * (3 ^ (28 * m) * 64 ^ (42 * m))) :=
              Nat.mul_le_mul_left _ h1_pow
        _ = ((3 * 1806) * v ^ m) * (3 ^ (28 * m) * 64 ^ (42 * m)) := by ring
        _ ≤ (43 * u ^ m) * (3 ^ (28 * m) * 64 ^ (42 * m)) := Nat.mul_le_mul_right _ h2
    have hcancel : (3 * 1806) * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m' * 65 ^ (42 * m)) ≤
        3 ^ (28 * m) * 64 ^ (42 * m) :=
      Nat.le_of_mul_le_mul_left hmul (Nat.mul_pos (by decide) (Nat.pow_pos hu))
    have hmul3 := Nat.mul_le_mul_left (3 ^ (14 * m)) hcancel
    have hlhs3 : 3 ^ (14 * m) * ((3 * 1806) * (2 ^ (21 * m) * 7 ^ (6 * m) * 43 ^ m' * 65 ^ (42 * m))) =
        2 ^ (21 * m) * 3 ^ (14 * m + 1) * 7 ^ (6 * m) * 43 ^ m' * 1806 * 65 ^ (42 * m) := by
      rw [Nat.pow_succ]; ring
    have hrhs3 : 3 ^ (14 * m) * (3 ^ (28 * m) * 64 ^ (42 * m)) =
        3 ^ (42 * m) * 64 ^ (42 * m) := by
      have hexp : 42 * m = 14 * m + 28 * m := by ring
      rw [hexp, Nat.pow_add]; ring
    rwa [hlhs3, hrhs3] at hmul3
  have h := hconst_alg 42 28 25 (by decide) (by decide) (by norm_num) (by norm_num)
  rw [show 21 * (42 + 1) = 903 by decide, show 14 * (42 + 1) + 1 = 603 by decide,
      show 6 * (42 + 1) = 258 by decide, show 42 * (42 + 1) = 1806 by decide] at h
  exact h

private lemma hanson_blockLcm_pos (k : ℕ) : 0 < blockLcm 0 k :=
  Nat.pos_of_ne_zero fun h0 => by
    unfold blockLcm at h0
    rw [Finset.lcm_eq_zero_iff] at h0
    rcases h0 with ⟨x, hx, hx0⟩
    have h1 := (Finset.mem_Icc.mp hx).1
    dsimp only [id_eq] at hx0
    omega

private lemma hanson_blockLcm_dvd_mul_M5 (n M5 : ℕ) (hM5_pos : 0 < M5)
    (hM5_fac : (n / 2).factorial * (n / 3).factorial * (n / 7).factorial *
      (n / 43).factorial * (n / 1806).factorial * M5 = n.factorial) :
    blockLcm 0 n ∣ blockLcm 0 (n / 1806) * M5 := by
  rw [← Nat.factorization_le_iff_dvd (hanson_blockLcm_pos n).ne'
      (Nat.mul_pos (hanson_blockLcm_pos (n / 1806)) hM5_pos).ne']
  intro p
  by_cases hp : p.Prime
  · have : Fact p.Prime := ⟨hp⟩
    have hL_fac : ∀ m : ℕ, (blockLcm 0 m).factorization p = Nat.log p m := by
      intro m
      by_cases hm0 : m = 0
      · subst hm0; simp [blockLcm]
      apply le_antisymm
      · have hdvd_pow : blockLcm 0 m ∣
            ∏ q ∈ (blockLcm 0 m).primeFactors,
              q ^ (if q = p then Nat.log p m else (blockLcm 0 m).factorization q) := by
          unfold blockLcm
          refine Finset.lcm_dvd fun i hi => ?_
          have hi' := Finset.mem_Icc.mp hi
          have hi_pos : 0 < i := by omega
          have hprod_ne : (∏ q ∈ (blockLcm 0 m).primeFactors,
              q ^ (if q = p then Nat.log p m else (blockLcm 0 m).factorization q)) ≠ 0 := by
            refine Finset.prod_ne_zero_iff.mpr fun q hq =>
              pow_ne_zero _ (Nat.prime_of_mem_primeFactors hq).ne_zero
          change i ∣ ∏ q ∈ (blockLcm 0 m).primeFactors,
            q ^ (if q = p then Nat.log p m else (blockLcm 0 m).factorization q)
          rw [← Nat.factorization_le_iff_dvd hi_pos.ne' hprod_ne]
          intro q
          by_cases hq_mem : q ∈ (blockLcm 0 m).primeFactors
          · rw [Nat.factorization_prod (fun r hr =>
                pow_ne_zero _ (Nat.prime_of_mem_primeFactors hr).ne_zero),
              Finsupp.finsetSum_apply, Finset.sum_eq_single q]
            · have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq_mem
              rw [hqp.factorization_pow, Finsupp.single_eq_same]
              split_ifs with hqp_eq
              · subst hqp_eq
                have hpow_i : q ^ (i.factorization q) ∣ i := Nat.ordProj_dvd i q
                have hle_m : q ^ (i.factorization q) ≤ m :=
                  le_trans (Nat.le_of_dvd hi_pos hpow_i) (by omega)
                exact (Nat.le_log_iff_pow_le hqp.one_lt hm0).mpr hle_m
              · have hi_dvd : i ∣ blockLcm 0 m := Finset.dvd_lcm (f := id) hi
                exact (Nat.factorization_le_iff_dvd hi_pos.ne' (hanson_blockLcm_pos m).ne').mpr hi_dvd q
            · intro r hr hne
              have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
              rw [hrp.factorization_pow, Finsupp.single_eq_of_ne hne.symm]
            · intro hnot; exact absurd hq_mem hnot
          · have hi_dvd : i ∣ blockLcm 0 m := Finset.dvd_lcm (f := id) hi
            have h0 : (blockLcm 0 m).factorization q = 0 :=
              Finsupp.notMem_support_iff.mp (by simpa [Nat.support_factorization] using hq_mem)
            have hle0 := (Nat.factorization_le_iff_dvd hi_pos.ne' (hanson_blockLcm_pos m).ne').mpr hi_dvd q
            omega
        by_cases hp_mem : p ∈ (blockLcm 0 m).primeFactors
        · have hprod_ne : (∏ q ∈ (blockLcm 0 m).primeFactors,
              q ^ (if q = p then Nat.log p m else (blockLcm 0 m).factorization q)) ≠ 0 :=
            Finset.prod_ne_zero_iff.mpr fun q hq =>
              pow_ne_zero _ (Nat.prime_of_mem_primeFactors hq).ne_zero
          have hfac_le := (Nat.factorization_le_iff_dvd (hanson_blockLcm_pos m).ne' hprod_ne).mpr hdvd_pow p
          rw [Nat.factorization_prod (fun r hr =>
                pow_ne_zero _ (Nat.prime_of_mem_primeFactors hr).ne_zero),
            Finsupp.finsetSum_apply, Finset.sum_eq_single p] at hfac_le
          · rw [hp.factorization_pow, Finsupp.single_eq_same] at hfac_le
            simp only [↓reduceIte] at hfac_le
            exact hfac_le
          · intro r hr hne
            rw [(Nat.prime_of_mem_primeFactors hr).factorization_pow,
              Finsupp.single_eq_of_ne hne.symm]
          · intro hnot; exact absurd hp_mem hnot
        · have h0 : (blockLcm 0 m).factorization p = 0 :=
            Finsupp.notMem_support_iff.mp (by simpa [Nat.support_factorization] using hp_mem)
          omega
      · have hpow_le : p ^ Nat.log p m ≤ m := Nat.pow_log_le_self p hm0
        have hpow_pos : 1 ≤ p ^ Nat.log p m := Nat.one_le_pow _ _ hp.pos
        have hmem : p ^ Nat.log p m ∈ Finset.Icc (0 + 1) (0 + m) :=
          Finset.mem_Icc.mpr ⟨hpow_pos, by omega⟩
        have hdvd_p : p ^ Nat.log p m ∣ blockLcm 0 m := Finset.dvd_lcm (f := id) hmem
        have hle := (Nat.factorization_le_iff_dvd (by omega) (hanson_blockLcm_pos m).ne').mpr hdvd_p p
        rwa [hp.factorization_pow, Finsupp.single_eq_same] at hle
    rw [Nat.factorization_mul (hanson_blockLcm_pos (n / 1806)).ne' hM5_pos.ne',
        Finsupp.add_apply, hL_fac n, hL_fac (n / 1806)]
    have hfac_eq : (n / 2).factorial.factorization p + (n / 3).factorial.factorization p +
        (n / 7).factorial.factorization p + (n / 43).factorial.factorization p +
        (n / 1806).factorial.factorization p + M5.factorization p = n.factorial.factorization p := by
      have h0 := congrArg (fun x => x.factorization p) hM5_fac
      have hfa : (n / 2).factorial ≠ 0 := Nat.factorial_ne_zero _
      have hfb : (n / 3).factorial ≠ 0 := Nat.factorial_ne_zero _
      have hfc : (n / 7).factorial ≠ 0 := Nat.factorial_ne_zero _
      have hfd : (n / 43).factorial ≠ 0 := Nat.factorial_ne_zero _
      have hfe : (n / 1806).factorial ≠ 0 := Nat.factorial_ne_zero _
      rw [Nat.factorization_mul (by positivity) hM5_pos.ne',
          Nat.factorization_mul (by positivity) hfe,
          Nat.factorization_mul (by positivity) hfd,
          Nat.factorization_mul (by positivity) hfc,
          Nat.factorization_mul hfa hfb] at h0
      simpa only [Finsupp.add_apply] using h0
    set B := Nat.log p n + 1
    have hB_n : Nat.log p n < B := Nat.lt_succ_self _
    have hB_le : ∀ m : ℕ, m ≤ n → Nat.log p m < B := fun m hm =>
      lt_of_le_of_lt (Nat.log_mono_right hm) hB_n
    have hleg : ∀ m : ℕ, m ≤ n →
        m.factorial.factorization p = ∑ j ∈ Finset.Ico 1 B, m / p ^ j := by
      intro m hm
      rw [Nat.factorization_def _ hp, padicValNat_factorial (hB_le m hm)]
    rw [hleg n le_rfl, hleg (n / 2) (Nat.div_le_self n 2), hleg (n / 3) (Nat.div_le_self n 3),
      hleg (n / 7) (Nat.div_le_self n 7), hleg (n / 43) (Nat.div_le_self n 43),
      hleg (n / 1806) (Nat.div_le_self n 1806)] at hfac_eq
    have hdiv_comm : ∀ m j : ℕ, (n / m) / p ^ j = (n / p ^ j) / m := fun m j => by
      rw [Nat.div_div_eq_div_mul, Nat.div_div_eq_div_mul, mul_comm]
    have hlog_le : Nat.log p (n / 1806) ≤ Nat.log p n := Nat.log_mono_right (Nat.div_le_self n 1806)
    have hsum_ge :
        (∑ j ∈ Finset.Ico 1 B, ((n / 2) / p ^ j + (n / 3) / p ^ j + (n / 7) / p ^ j +
          (n / 43) / p ^ j + (n / 1806) / p ^ j)) +
          (Nat.log p n - Nat.log p (n / 1806)) ≤
        ∑ j ∈ Finset.Ico 1 B, n / p ^ j := by
      have hsub_Ico : Finset.Ico (Nat.log p (n / 1806) + 1) B ⊆ Finset.Ico 1 B := by
        intro j hj
        have hj' := Finset.mem_Ico.mp hj
        exact Finset.mem_Ico.mpr ⟨Nat.le_trans (Nat.le_add_left 1 _) hj'.1, hj'.2⟩
      have hcard_Ico : (Finset.Ico (Nat.log p (n / 1806) + 1) B).card =
          Nat.log p n - Nat.log p (n / 1806) := by
        rw [Nat.card_Ico]; exact Nat.succ_sub_succ _ _
      have hterm : ∀ j ∈ Finset.Ico 1 B,
          ((n / 2) / p ^ j + (n / 3) / p ^ j + (n / 7) / p ^ j +
            (n / 43) / p ^ j + (n / 1806) / p ^ j) +
            (if j ∈ Finset.Ico (Nat.log p (n / 1806) + 1) B then 1 else 0) ≤ n / p ^ j := by
        intro j hj
        have hj' := Finset.mem_Ico.mp hj
        rw [hdiv_comm 2 j, hdiv_comm 3 j, hdiv_comm 7 j, hdiv_comm 43 j, hdiv_comm 1806 j]
        split_ifs with hhi
        · have hhi' := Finset.mem_Ico.mp hhi
          have hjn : j ≤ Nat.log p n := Nat.lt_succ_iff.mp hj'.2
          have hn0 : n ≠ 0 := by
            intro h0; subst h0; simp [B] at hj'; omega
          have hpow_le : p ^ j ≤ n :=
            (Nat.le_log_iff_pow_le hp.one_lt hn0).mp hjn
          have hge1 : 1 ≤ n / p ^ j := Nat.div_pos hpow_le (pow_pos hp.pos j)
          have hlt1806 : n / p ^ j < 1806 := by
            have hpow_gt : n / 1806 < p ^ j :=
              Nat.lt_pow_of_log_lt hp.one_lt (Nat.lt_of_succ_le hhi'.1)
            rw [Nat.div_lt_iff_lt_mul (pow_pos hp.pos j)]
            exact lt_of_lt_of_le (Nat.lt_mul_div_succ n (by decide))
              (Nat.mul_le_mul_left 1806 hpow_gt)
          exact sylvester5_floor_surplus_lt (n / p ^ j) hge1 hlt1806
        · rw [add_zero]; exact sylvester5_floor_le (n / p ^ j)
      have htot := Finset.sum_le_sum hterm
      rw [Finset.sum_add_distrib, Finset.sum_ite_mem, Finset.inter_eq_right.mpr hsub_Ico,
        Finset.sum_const, smul_eq_mul, mul_one, hcard_Ico] at htot
      exact htot
    simp only [Finset.sum_add_distrib] at hsum_ge
    have hle_sub : Nat.log p n - Nat.log p (n / 1806) ≤ M5.factorization p := by linarith
    have hadd := Nat.add_le_add_left hle_sub (Nat.log p (n / 1806))
    rwa [Nat.add_sub_of_le hlog_le] at hadd
  · rw [Nat.factorization_eq_zero_of_not_prime _ hp]; exact Nat.zero_le _

/-- **Theorem 15.13 (100% Unconditional — Hanson's Theorem (1972), Pure Elementary Multinomial Proof)**:
For **EVERY** `k ≥ 1`, `blockLcm 0 k < 3 ^ k`!
Proved completely elementarily in pure `ℕ` arithmetic via the 5-term Sylvester Egyptian fraction
`1/2 + 1/3 + 1/7 + 1/43 + 1/1806 = 1` and nested binary binomial expansion (zero Stirling's
formula, zero real analysis!). -/
theorem blockLcm_zero_lt_three_pow {k : ℕ} (hk : 1 ≤ k) :
    blockLcm 0 k < 3 ^ k := by
  -- Strong induction on `k`
  induction k using Nat.strong_induction_on with
  | h n ih =>
    by_cases hsmall : n ≤ 1956
    · exact hanson_base_le_1956 n hk hsmall
    have hn_ge : 1957 ≤ n := by omega
    have hmain : ∀ a b c d e : ℕ,
        (2 * a ≤ n ∧ n < 2 * a + 2) →
        (3 * b ≤ n ∧ n < 3 * b + 3) →
        (7 * c ≤ n ∧ n < 7 * c + 7) →
        (43 * d ≤ n ∧ n < 43 * d + 43) →
        (1806 * e ≤ n ∧ n < 1806 * e + 1806) →
        (∀ M5 : ℕ, 0 < M5 →
          a.factorial * b.factorial * c.factorial * d.factorial * e.factorial * M5 = n.factorial →
          blockLcm 0 n ∣ blockLcm 0 e * M5) →
        blockLcm 0 n < 3 ^ n := by
      intro a b c d e ha_bd hb_bd hc_bd hd_bd he_bd hL_dvd_of
      have habcde_le : a + b + c + d + e ≤ n := by
        have h1 := Nat.mul_le_mul_left 903 ha_bd.1
        have h2 := Nat.mul_le_mul_left 602 hb_bd.1
        have h3 := Nat.mul_le_mul_left 258 hc_bd.1
        have h4 := Nat.mul_le_mul_left 42 hd_bd.1
        have h5 := he_bd.1
        have hsum5 := Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 h2) h3) h4) h5
        have htot : 1806 * (a + b + c + d + e) ≤ 1806 * n := by
          calc
            1806 * (a + b + c + d + e)
                = 903 * (2 * a) + 602 * (3 * b) + 258 * (7 * c) + 42 * (43 * d) + 1806 * e := by ring
            _ ≤ 903 * n + 602 * n + 258 * n + 42 * n + n := hsum5
            _ = 1806 * n := by ring
        exact Nat.le_of_mul_le_mul_left htot (by decide)
      set r := n - (a + b + c + d + e)
      have hr_le : r ≤ 4 := by
        have h1 := Nat.mul_le_mul_left 903 (Nat.le_of_lt_succ (show n < (2 * a + 1) + 1 from ha_bd.2))
        have h2 := Nat.mul_le_mul_left 602 (Nat.le_of_lt_succ (show n < (3 * b + 2) + 1 from hb_bd.2))
        have h3 := Nat.mul_le_mul_left 258 (Nat.le_of_lt_succ (show n < (7 * c + 6) + 1 from hc_bd.2))
        have h4 := Nat.mul_le_mul_left 42 (Nat.le_of_lt_succ (show n < (43 * d + 42) + 1 from hd_bd.2))
        have h5 : n ≤ 1806 * e + 1805 := Nat.le_of_lt_succ he_bd.2
        have hsum5 := Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h1 h2) h3) h4) h5
        have htot : 1806 * n ≤ 1806 * (a + b + c + d + e + 4) := by
          calc
            1806 * n = 903 * n + 602 * n + 258 * n + 42 * n + n := by ring
            _ ≤ 903 * (2 * a + 1) + 602 * (3 * b + 2) + 258 * (7 * c + 6) +
                42 * (43 * d + 42) + (1806 * e + 1805) := hsum5
            _ = 1806 * (a + b + c + d + e + 4) := by ring
        have h1806 : n ≤ a + b + c + d + e + 4 := Nat.le_of_mul_le_mul_left htot (by decide)
        exact Nat.sub_le_of_le_add (by rw [add_comm 4]; exact h1806)
      set a' := a + r
      have hsum : a' + b + c + d + e = n := by
        calc
          a' + b + c + d + e = (a + b + c + d + e) + (n - (a + b + c + d + e)) := by
            dsimp only [a', r]; ring
          _ = n := Nat.add_sub_of_le habcde_le
      set Cmulti := Nat.choose n a' * Nat.choose (b + c + d + e) b *
        Nat.choose (c + d + e) c * Nat.choose (d + e) d
      have hfac_multi : a'.factorial * b.factorial * c.factorial * d.factorial * e.factorial * Cmulti =
          n.factorial := by
        clear ha_bd hb_bd hc_bd hd_bd he_bd habcde_le hr_le
        have h1 := Nat.choose_mul_factorial_mul_factorial (show a' ≤ n by omega)
        have h2 := Nat.choose_mul_factorial_mul_factorial (show b ≤ b + c + d + e by omega)
        have h3 := Nat.choose_mul_factorial_mul_factorial (show c ≤ c + d + e by omega)
        have h4 := Nat.choose_mul_factorial_mul_factorial (show d ≤ d + e by omega)
        have hs1 : n - a' = b + c + d + e := by omega
        have hs2 : b + c + d + e - b = c + d + e := by omega
        have hs3 : c + d + e - c = d + e := by omega
        have hs4 : d + e - d = e := by omega
        rw [hs1] at h1; rw [hs2] at h2; rw [hs3] at h3; rw [hs4] at h4
        dsimp only [Cmulti]
        calc
          a'.factorial * b.factorial * c.factorial * d.factorial * e.factorial *
              (Nat.choose n a' * Nat.choose (b + c + d + e) b *
                Nat.choose (c + d + e) c * Nat.choose (d + e) d)
              = Nat.choose n a' * a'.factorial *
                (Nat.choose (b + c + d + e) b * b.factorial *
                  (Nat.choose (c + d + e) c * c.factorial *
                    (Nat.choose (d + e) d * d.factorial * e.factorial))) := by ring
          _ = n.factorial := by rw [h4, h3, h2, h1]
      set Qr := a'.factorial / a.factorial
      have ha_dvd_a' : a.factorial ∣ a'.factorial := Nat.factorial_dvd_factorial (Nat.le_add_right a r)
      have hQr_mul : a.factorial * Qr = a'.factorial := Nat.mul_div_cancel' ha_dvd_a'
      set M5 := Qr * Cmulti
      have hM5_fac : a.factorial * b.factorial * c.factorial * d.factorial * e.factorial * M5 =
          n.factorial := by
        calc
          a.factorial * b.factorial * c.factorial * d.factorial * e.factorial * (Qr * Cmulti)
              = (a.factorial * Qr) * b.factorial * c.factorial * d.factorial * e.factorial * Cmulti := by
                ring
          _ = n.factorial := by rw [hQr_mul, hfac_multi]
      have hM5_pos : 0 < M5 := Nat.pos_of_ne_zero fun h0 =>
        Nat.factorial_ne_zero n (by rw [← hM5_fac, h0, mul_zero])
      have hL_dvd : blockLcm 0 n ∣ blockLcm 0 e * M5 := hL_dvd_of M5 hM5_pos hM5_fac
      have hLe_bound : blockLcm 0 e ≤ 3 ^ e := by
        have he_ge1 : 1 ≤ e := by
          have hlt := he_bd.2
          clear ha_bd hb_bd hc_bd hd_bd he_bd habcde_le hr_le hsum
          by_contra h0
          have he0 : e = 0 := by omega
          rw [he0] at hlt
          omega
        have he_lt : e < n := by
          calc
            e = 1 * e := (one_mul e).symm
            _ < 1806 * e := Nat.mul_lt_mul_of_pos_right (by decide) he_ge1
            _ ≤ n := he_bd.1
        exact (ih e he_lt he_ge1).le
      have hQr_le : Qr ≤ (a + 4) ^ 4 := by
        clear ha_bd hb_bd hc_bd hd_bd he_bd habcde_le hsum
        have hfac_le : ∀ k : ℕ, (a + k).factorial ≤ (a + k) ^ k * a.factorial := by
          intro k
          induction k with
          | zero => simp
          | succ k ihk =>
            rw [show a + (k + 1) = (a + k) + 1 by omega, Nat.factorial_succ, pow_succ]
            have hpow : (a + k) ^ k ≤ (a + k + 1) ^ k := Nat.pow_le_pow_left (by omega) k
            calc
              (a + k + 1) * (a + k).factorial ≤ (a + k + 1) * ((a + k) ^ k * a.factorial) :=
                Nat.mul_le_mul_left _ ihk
              _ ≤ (a + k + 1) * ((a + k + 1) ^ k * a.factorial) :=
                Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hpow)
              _ = (a + k + 1) ^ k * (a + k + 1) * a.factorial := by ring
        have h1 := hfac_le r
        have h2 : (a + r) ^ r ≤ (a + 4) ^ 4 :=
          le_trans (Nat.pow_le_pow_left (by omega) r) (Nat.pow_le_pow_right (by omega) hr_le)
        have h3 : a.factorial * Qr ≤ a.factorial * (a + 4) ^ 4 := by
          rw [hQr_mul]
          calc
            a'.factorial = (a + r).factorial := rfl
            _ ≤ (a + r) ^ r * a.factorial := h1
            _ ≤ (a + 4) ^ 4 * a.factorial := Nat.mul_le_mul_right _ h2
            _ = a.factorial * (a + 4) ^ 4 := by ring
        exact Nat.le_of_mul_le_mul_left h3 (Nat.factorial_pos a)
      have hC_le : Cmulti ≤ 2 ^ a' * 3 ^ b * 7 ^ c * 43 ^ d * 1806 ^ e :=
        multinomial5_bound hsum
      have hQr2r : Qr * 2 ^ r ≤ (n + 8) ^ 4 := by
        have h2a : 2 * (a + 4) ≤ n + 8 := by
          rw [show 2 * (a + 4) = 2 * a + 8 by ring]
          exact Nat.add_le_add_right ha_bd.1 8
        calc
          Qr * 2 ^ r ≤ (a + 4) ^ 4 * 2 ^ 4 :=
            Nat.mul_le_mul hQr_le (Nat.pow_le_pow_right (by decide) hr_le)
          _ = (2 * (a + 4)) ^ 4 := by rw [← Nat.mul_pow]; ring
          _ ≤ (n + 8) ^ 4 := Nat.pow_le_pow_left h2a 4
      set P_exp := 2 ^ a * 3 ^ (b + e) * 7 ^ c * 43 ^ d * 1806 ^ e
      have hProd_le : blockLcm 0 e * M5 ≤ (n + 8) ^ 4 * P_exp := by
        calc
          blockLcm 0 e * (Qr * Cmulti)
              ≤ 3 ^ e * (Qr * (2 ^ a' * 3 ^ b * 7 ^ c * 43 ^ d * 1806 ^ e)) :=
                Nat.mul_le_mul hLe_bound (Nat.mul_le_mul_left Qr hC_le)
          _ = (Qr * 2 ^ r) * P_exp := by
                dsimp only [a', P_exp]; rw [Nat.pow_add, Nat.pow_add]; ring
          _ ≤ (n + 8) ^ 4 * P_exp := Nat.mul_le_mul_right P_exp hQr2r
      have hP_pow : (P_exp * 65 ^ n) ^ 1806 ≤ (3 ^ n * 64 ^ n) ^ 1806 := by
        have ha1806 : a * 1806 ≤ 903 * n := by
          calc
            a * 1806 = 903 * (2 * a) := by ring
            _ ≤ 903 * n := Nat.mul_le_mul_left 903 ha_bd.1
        have hbe1806 : (b + e) * 1806 ≤ 603 * n := by
          calc
            (b + e) * 1806 = 602 * (3 * b) + 1806 * e := by ring
            _ ≤ 602 * n + n := Nat.add_le_add (Nat.mul_le_mul_left 602 hb_bd.1) he_bd.1
            _ = 603 * n := by ring
        have hc1806 : c * 1806 ≤ 258 * n := by
          calc
            c * 1806 = 258 * (7 * c) := by ring
            _ ≤ 258 * n := Nat.mul_le_mul_left 258 hc_bd.1
        have hd1806 : d * 1806 ≤ 42 * n := by
          calc
            d * 1806 = 42 * (43 * d) := by ring
            _ ≤ 42 * n := Nat.mul_le_mul_left 42 hd_bd.1
        have he1806 : e * 1806 ≤ n := by
          rw [mul_comm]; exact he_bd.1
        have hP1806 : P_exp ^ 1806 ≤ (2 ^ 903 * 3 ^ 603 * 7 ^ 258 * 43 ^ 42 * 1806) ^ n := by
          have h5 : ∀ (K : ℕ),
              a * K ≤ 903 * n → (b + e) * K ≤ 603 * n → c * K ≤ 258 * n →
              d * K ≤ 42 * n → e * K ≤ n →
              (2 ^ a * 3 ^ (b + e) * 7 ^ c * 43 ^ d * 1806 ^ e) ^ K ≤
                (2 ^ 903 * 3 ^ 603 * 7 ^ 258 * 43 ^ 42 * 1806) ^ n := by
            intro K haK hbeK hcK hdK heK
            rw [Nat.mul_pow, Nat.mul_pow, Nat.mul_pow, Nat.mul_pow,
                Nat.mul_pow, Nat.mul_pow, Nat.mul_pow, Nat.mul_pow]
            rw [← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul,
                ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul]
            refine Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul ?_ ?_) ?_) ?_) ?_
            · exact Nat.pow_le_pow_right (by decide) haK
            · exact Nat.pow_le_pow_right (by decide) hbeK
            · exact Nat.pow_le_pow_right (by decide) hcK
            · exact Nat.pow_le_pow_right (by decide) hdK
            · exact Nat.pow_le_pow_right (by decide) heK
          dsimp only [P_exp]
          exact h5 1806 ha1806 hbe1806 hc1806 hd1806 he1806
        have hcomm_pow : ∀ x y m k : ℕ, (x * y ^ m) ^ k = x ^ k * (y ^ k) ^ m := fun x y m k => by
          rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul, mul_comm m k]
        have hcomm_pow2 : ∀ x y m k : ℕ, (x ^ k * y ^ k) ^ m = (x ^ m * y ^ m) ^ k := fun x y m k => by
          rw [Nat.mul_pow, Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul,
            mul_comm m k]
        calc
          (P_exp * 65 ^ n) ^ 1806 = P_exp ^ 1806 * (65 ^ 1806) ^ n := hcomm_pow P_exp 65 n 1806
          _ ≤ (2 ^ 903 * 3 ^ 603 * 7 ^ 258 * 43 ^ 42 * 1806) ^ n * (65 ^ 1806) ^ n :=
            Nat.mul_le_mul_right _ hP1806
          _ = (2 ^ 903 * 3 ^ 603 * 7 ^ 258 * 43 ^ 42 * 1806 * 65 ^ 1806) ^ n := (Nat.mul_pow _ _ n).symm
          _ ≤ (3 ^ 1806 * 64 ^ 1806) ^ n := Nat.pow_le_pow_left hanson_const_ineq n
          _ = (3 ^ n * 64 ^ n) ^ 1806 := hcomm_pow2 3 64 n 1806
      have hP_le : P_exp * 65 ^ n ≤ 3 ^ n * 64 ^ n :=
        (fun {x y k : ℕ} (hk : k ≠ 0) (h : x ^ k ≤ y ^ k) =>
          le_of_not_gt fun hgt => not_lt.mpr h (Nat.pow_lt_pow_left hgt hk))
          (by decide : 1806 ≠ 0) hP_pow
      have hfin : (blockLcm 0 n) * 65 ^ n < 3 ^ n * 65 ^ n := by
        have hle_L : blockLcm 0 n ≤ (n + 8) ^ 4 * P_exp :=
          le_trans (Nat.le_of_dvd (Nat.mul_pos (hanson_blockLcm_pos e) hM5_pos) hL_dvd) hProd_le
        calc
          blockLcm 0 n * 65 ^ n ≤ (n + 8) ^ 4 * P_exp * 65 ^ n := Nat.mul_le_mul_right _ hle_L
          _ = (n + 8) ^ 4 * (P_exp * 65 ^ n) := by ring
          _ ≤ (n + 8) ^ 4 * (3 ^ n * 64 ^ n) := Nat.mul_le_mul_left _ hP_le
          _ = 3 ^ n * ((n + 8) ^ 4 * 64 ^ n) := by ring
          _ < 3 ^ n * 65 ^ n := Nat.mul_lt_mul_of_pos_left (hanson_poly_exp_bound n hn_ge) (by positivity)
      exact Nat.lt_of_mul_lt_mul_right hfin
    have hdiv_bd : ∀ m : ℕ, 0 < m → m * (n / m) ≤ n ∧ n < m * (n / m) + m := fun m hm =>
      ⟨Nat.mul_div_le n m, by simpa [Nat.mul_add, mul_one] using Nat.lt_mul_div_succ n hm⟩
    exact hmain (n / 2) (n / 3) (n / 7) (n / 43) (n / 1806)
      (hdiv_bd 2 (by decide)) (hdiv_bd 3 (by decide)) (hdiv_bd 7 (by decide))
      (hdiv_bd 43 (by decide)) (hdiv_bd 1806 (by decide))
      (fun M5 hpos hfac => hanson_blockLcm_dvd_mul_M5 n M5 hpos hfac)

/-- **Theorem 15.14 (100% Unconditional — Sharp Universal Erdős #677 Factor-3 Exclusion &
Sharpened Polynomial Gap Bound)**:
For **EVERY** `k ≥ 1` and **EVERY** Erdős #677 collision `blockLcm n k = blockLcm m k` (`n < m`):
1. **`m + 1 < 3 * (n + k)`** (strictly sharpening `Path12.erdos677_uniform_constant_factor_exclusion`'s
   `4 * (n + k)` across ALL `k ≥ 1`!);
2. For every disjoint collision `n + k ≤ m`, the sharpened polynomial gap lower bound holds:
   `k ^ (k - 1) * (n + 1) ^ k ≤ 3 ^ (2 * k - 2) * (m - n + k - 1) ^ (2 * k - 1)`
   (strictly sharpening `Path12.erdos677_gap_poly_lower_bound`'s `4 ^ (2 * k - 2)` to `3 ^ (2 * k - 2)`!). -/
theorem erdos677_uniform_three_factor_exclusion {n m k : ℕ} (hk : 1 ≤ k) (hnm : n < m)
    (heq : blockLcm n k = blockLcm m k) :
    m + 1 < 3 * (n + k) ∧
      (n + k ≤ m →
        k ^ (k - 1) * (n + 1) ^ k ≤ 3 ^ (2 * k - 2) * (m - n + k - 1) ^ (2 * k - 1)) := by
  constructor
  · -- Part 1: `(m + 1)^k < (blockLcm 0 k / k) * (n + k)^k ≤ blockLcm 0 k * (n + k)^k < 3^k * (n + k)^k`
    obtain ⟨_, _, _, _, _, _, _, hmaster⟩ := Path13.erdos677_master_quotient_divisibility hk hnm heq
    have hL_lt : blockLcm 0 k < 3 ^ k := blockLcm_zero_lt_three_pow hk
    have hdiv_le : blockLcm 0 k / k ≤ blockLcm 0 k := Nat.div_le_self _ _
    have hnk_pos : 0 < (n + k) ^ k := pow_pos (by omega) k
    have hpow_lt : (m + 1) ^ k < (3 * (n + k)) ^ k := by
      calc
        (m + 1) ^ k < (blockLcm 0 k / k) * (n + k) ^ k := hmaster
        _ ≤ blockLcm 0 k * (n + k) ^ k := Nat.mul_le_mul_right _ hdiv_le
        _ < 3 ^ k * (n + k) ^ k := Nat.mul_lt_mul_of_pos_right hL_lt hnk_pos
        _ = (3 * (n + k)) ^ k := (mul_pow 3 (n + k) k).symm
    by_contra hge
    push Not at hge
    have := Nat.pow_le_pow_left hge k
    omega
  · -- Part 2: Plug Hanson's `blockLcm 0 (2*k - 2) ≤ 3^(2*k - 2)` into `Path12.erdos677_gap_poly_lower_bound`!
    intro hdisj
    set d := m - n
    have hd_ge : k ≤ d := by omega
    have hm_eq : m = n + d := by omega
    rw [hm_eq] at heq
    have hgap1 := (Path12.erdos677_gap_poly_lower_bound hk hd_ge heq).1
    have hL_le : blockLcm 0 (2 * k - 2) ≤ 3 ^ (2 * k - 2) := by
      by_cases hk1 : k = 1
      · subst hk1; simp [blockLcm]
      · exact (blockLcm_zero_lt_three_pow (by omega : 1 ≤ 2 * k - 2)).le
    -- `(k - 1)! * k^(k - 1) ≤ (2 * k - 2)!`
    have hfac_lb : ∀ j : ℕ, (k - 1).factorial * k ^ j ≤ (k - 1 + j).factorial := by
      intro j
      induction j with
      | zero => simp
      | succ j ihj =>
        rw [show k - 1 + (j + 1) = (k - 1 + j) + 1 by omega, Nat.factorial_succ, pow_succ]
        have hstep : k ≤ k - 1 + j + 1 := by omega
        calc
          (k - 1).factorial * (k ^ j * k)
              = ((k - 1).factorial * k ^ j) * k := by ring
          _ ≤ (k - 1 + j).factorial * (k - 1 + j + 1) := Nat.mul_le_mul ihj hstep
          _ = (k - 1 + j + 1) * (k - 1 + j).factorial := by ring
    have hfac_k : (k - 1).factorial * k ^ (k - 1) ≤ (2 * k - 2).factorial := by
      have h1 := hfac_lb (k - 1)
      have hsum : k - 1 + (k - 1) = 2 * k - 2 := by omega
      rwa [hsum] at h1
    have hmul : (k - 1).factorial * (k ^ (k - 1) * (n + 1) ^ k) ≤
        (k - 1).factorial * (3 ^ (2 * k - 2) * (d + k - 1) ^ (2 * k - 1)) := by
      calc
        (k - 1).factorial * (k ^ (k - 1) * (n + 1) ^ k)
            = ((k - 1).factorial * k ^ (k - 1)) * (n + 1) ^ k := by ring
        _ ≤ (2 * k - 2).factorial * (n + 1) ^ k := Nat.mul_le_mul_right _ hfac_k
        _ ≤ (k - 1).factorial * blockLcm 0 (2 * k - 2) * (d + k - 1) ^ (2 * k - 1) := hgap1
        _ ≤ (k - 1).factorial * 3 ^ (2 * k - 2) * (d + k - 1) ^ (2 * k - 1) :=
              Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hL_le)
        _ = (k - 1).factorial * (3 ^ (2 * k - 2) * (d + k - 1) ^ (2 * k - 1)) := by ring
    exact Nat.le_of_mul_le_mul_left hmul (Nat.factorial_pos (k - 1))

end PillarIII_NairHansonErdos677

/-! ============================================================================
    PILLAR IV: 100%-UNCONDITIONAL EXACT `k = 8` RUNGE DIOPHANTINE RESOLUTIONS
    & ERDŐS–SELFRIDGE NON-SQUARENESS FOR `k = 4, 6, 8`
    ============================================================================ -/

section PillarIV_K8RungeResolutions

/-- The exact monic integer polynomial square root for `k = 8`:
`blockProd x 8 = (k8Q4 x)^2 - 16 * (2 * x + 9)^2`. -/
def k8Q4 (x : ℕ) : ℕ :=
  x ^ 4 + 18 * x ^ 3 + 111 * x ^ 2 + 270 * x + 204

private lemma blockProd_4_expand (x : ℕ) :
    blockProd x 4 = (x + 1) * (x + 2) * (x + 3) * (x + 4) := by
  unfold blockProd
  have h4 : Finset.Icc (x + 1) (x + 4) = insert (x + 4) (Finset.Icc (x + 1) (x + 3)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  have h3 : Finset.Icc (x + 1) (x + 3) = insert (x + 3) (Finset.Icc (x + 1) (x + 2)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  have h2 : Finset.Icc (x + 1) (x + 2) = insert (x + 2) (Finset.Icc (x + 1) (x + 1)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  rw [h4, Finset.prod_insert (by simp),
      h3, Finset.prod_insert (by simp),
      h2, Finset.prod_insert (by simp), Finset.Icc_self, Finset.prod_singleton]
  ring

private lemma blockProd_6_expand (x : ℕ) :
    blockProd x 6 = (x + 1) * (x + 2) * (x + 3) * (x + 4) * (x + 5) * (x + 6) := by
  unfold blockProd
  have h6 : Finset.Icc (x + 1) (x + 6) = insert (x + 6) (Finset.Icc (x + 1) (x + 5)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  have h5 : Finset.Icc (x + 1) (x + 5) = insert (x + 5) (Finset.Icc (x + 1) (x + 4)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  rw [h6, Finset.prod_insert (by simp), h5, Finset.prod_insert (by simp)]
  have h4 := blockProd_4_expand x
  unfold blockProd at h4
  rw [h4]; ring

private lemma blockProd_8_expand (x : ℕ) :
    blockProd x 8 =
      (x + 1) * (x + 2) * (x + 3) * (x + 4) * (x + 5) * (x + 6) * (x + 7) * (x + 8) := by
  unfold blockProd
  have h8 : Finset.Icc (x + 1) (x + 8) = insert (x + 8) (Finset.Icc (x + 1) (x + 7)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  have h7 : Finset.Icc (x + 1) (x + 7) = insert (x + 7) (Finset.Icc (x + 1) (x + 6)) := by
    ext a; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
  rw [h8, Finset.prod_insert (by simp), h7, Finset.prod_insert (by simp)]
  have h6 := blockProd_6_expand x
  unfold blockProd at h6
  rw [h6]; ring

private lemma k8Q4_diff_of_squares (x : ℕ) :
    blockProd x 8 + 16 * (2 * x + 9) ^ 2 = (k8Q4 x) ^ 2 := by
  rw [blockProd_8_expand]
  unfold k8Q4
  ring

private lemma k8Q4_strictMono {n m : ℕ} (h : n < m) : k8Q4 n < k8Q4 m := by
  unfold k8Q4
  have h1 : n ^ 2 < m ^ 2 := Nat.pow_lt_pow_left h (by omega)
  have h2 : n ^ 3 < m ^ 3 := Nat.pow_lt_pow_left h (by omega)
  have h3 : n ^ 4 < m ^ 4 := Nat.pow_lt_pow_left h (by omega)
  omega

private def k6SmallRoot : ℕ → ℕ
  | 0 => 26 | 1 => 70 | 2 => 141 | 3 => 245 | 4 => 388 | 5 => 576 | 6 => 815
  | 7 => 1111 | 8 => 1470 | 9 => 1898 | 10 => 2401 | 11 => 2985 | 12 => 3655
  | 13 => 4419 | 14 => 5282 | 15 => 6250 | 16 => 7329 | 17 => 8525 | 18 => 9844
  | 19 => 11292 | 20 => 12874 | _ => 0

private def k8SmallRoot : ℕ → ℕ
  | 0 => 200 | 1 => 602 | 2 => 1346 | 3 => 2579 | 4 => 4467 | _ => 0

/-- **Theorem 15.15 (100% Unconditional — Exact `k = 8` Difference-of-Squares Identity &
Complete Erdős–Selfridge Non-Squareness for `k = 4, 6, 8`)**:
For **EVERY** `x, n, y : ℕ`:
1. `blockProd x 8 + 16 * (2 * x + 9) ^ 2 = (k8Q4 x) ^ 2` (exact integer difference of squares!);
2. `blockProd n 4 ≠ y ^ 2 ∧ blockProd n 6 ≠ y ^ 2 ∧ blockProd n 8 ≠ y ^ 2`
   (zero square products of 4, 6, or 8 consecutive positive integers!). -/
theorem erdos677_k8_exact_diff_of_squares_and_not_square (n y : ℕ) :
    blockProd n 8 + 16 * (2 * n + 9) ^ 2 = (k8Q4 n) ^ 2 ∧
      blockProd n 4 ≠ y ^ 2 ∧
      blockProd n 6 ≠ y ^ 2 ∧
      blockProd n 8 ≠ y ^ 2 := by
  refine ⟨k8Q4_diff_of_squares n, ?_, ?_, ?_⟩
  · -- `k = 4`: `blockProd n 4 + 1 = (n^2 + 5n + 5)^2`
    intro heq
    set u := n ^ 2 + 5 * n + 5
    have hid : blockProd n 4 + 1 = u ^ 2 := by
      rw [blockProd_4_expand]; dsimp only [u]; ring
    rw [heq] at hid
    have hu : 5 ≤ u := by dsimp [u]; omega
    have hlt : y < u := by
      by_contra hge; push Not at hge
      have := Nat.pow_le_pow_left hge 2; omega
    have hle : y ≤ u - 1 := by omega
    have hsq : y ^ 2 ≤ (u - 1) ^ 2 := Nat.pow_le_pow_left hle 2
    have hbig : (u - 1) ^ 2 + 1 < u ^ 2 := by
      have hu1 : (u - 1) + 1 = u := by omega
      nlinarith
    omega
  · -- `k = 6`: `256 * blockProd n 6 + (756*n^2 + 5292*n + 10161) = (16*n^3 + 168*n^2 + 518*n + 441)^2`
    intro heq
    set A6 := 16 * n ^ 3 + 168 * n ^ 2 + 518 * n + 441
    set R6 := 756 * n ^ 2 + 5292 * n + 10161
    have hid : 256 * blockProd n 6 + R6 = A6 ^ 2 := by
      rw [blockProd_6_expand]; dsimp only [A6, R6]; ring
    by_cases hge : 21 ≤ n
    · have hgap : R6 + 1 < 2 * A6 := by
        dsimp only [A6, R6]
        have hn1 : 21 * n ^ 2 ≤ n ^ 3 := by nlinarith
        nlinarith
      have hsq : (16 * y) ^ 2 + R6 = A6 ^ 2 := by rw [← hid, heq]; ring
      have hA6_pos : 1 ≤ A6 := by dsimp [A6]; omega
      have hR6_pos : 0 < R6 := by dsimp [R6]; omega
      have hlt : 16 * y < A6 := by
        by_contra hge'; push Not at hge'
        have := Nat.pow_le_pow_left hge' 2; omega
      have hle : 16 * y ≤ A6 - 1 := by omega
      have hpow : (16 * y) ^ 2 ≤ (A6 - 1) ^ 2 := Nat.pow_le_pow_left hle 2
      have hsq_gap : (A6 - 1) ^ 2 + (2 * A6 - 1) = A6 ^ 2 := by
        have h1 : (A6 - 1) + 1 = A6 := by omega
        nlinarith
      omega
    · have hsmall : ∀ x : Fin 21,
          let P := (x.val + 1) * (x.val + 2) * (x.val + 3) * (x.val + 4) * (x.val + 5) * (x.val + 6)
          (k6SmallRoot x.val) ^ 2 < P ∧ P < (k6SmallRoot x.val + 1) ^ 2 := by decide
      have h0 := hsmall ⟨n, by omega⟩
      dsimp only at h0
      rw [← blockProd_6_expand n, heq] at h0
      have h1 : k6SmallRoot n < y := by
        by_contra hle; push Not at hle; have := Nat.pow_le_pow_left hle 2; omega
      have h2 : y < k6SmallRoot n + 1 := by
        by_contra hle; push Not at hle; have := Nat.pow_le_pow_left hle 2; omega
      omega
  · -- `k = 8`: `blockProd n 8 + 16 * (2*n + 9)^2 = (k8Q4 n)^2`
    intro heq
    have hid := k8Q4_diff_of_squares n
    rw [heq] at hid
    by_cases hge : 5 ≤ n
    · have hgap : 16 * (2 * n + 9) ^ 2 + 1 < 2 * k8Q4 n := by
        unfold k8Q4
        have hn2 : 5 * n ^ 2 ≤ n ^ 3 := by nlinarith
        have hn3 : 25 * n ^ 2 ≤ n ^ 4 := by nlinarith
        nlinarith
      have hQ_pos : 1 ≤ k8Q4 n := by unfold k8Q4; omega
      have hrem_pos : 0 < 16 * (2 * n + 9) ^ 2 := by positivity
      have hlt : y < k8Q4 n := by
        by_contra hge'; push Not at hge'
        have := Nat.pow_le_pow_left hge' 2; omega
      have hle : y ≤ k8Q4 n - 1 := by omega
      have hpow : y ^ 2 ≤ (k8Q4 n - 1) ^ 2 := Nat.pow_le_pow_left hle 2
      have hsq_gap : (k8Q4 n - 1) ^ 2 + (2 * k8Q4 n - 1) = (k8Q4 n) ^ 2 := by
        have h1 : (k8Q4 n - 1) + 1 = k8Q4 n := by omega
        nlinarith
      omega
    · have hsmall : ∀ x : Fin 5,
          let P := (x.val + 1) * (x.val + 2) * (x.val + 3) * (x.val + 4) *
            (x.val + 5) * (x.val + 6) * (x.val + 7) * (x.val + 8)
          (k8SmallRoot x.val) ^ 2 < P ∧ P < (k8SmallRoot x.val + 1) ^ 2 := by decide
      have h0 := hsmall ⟨n, by omega⟩
      dsimp only at h0
      rw [← blockProd_8_expand n, heq] at h0
      have h1 : k8SmallRoot n < y := by
        by_contra hle; push Not at hle; have := Nat.pow_le_pow_left hle 2; omega
      have h2 : y < k8SmallRoot n + 1 := by
        by_contra hle; push Not at hle; have := Nat.pow_le_pow_left hle 2; omega
      omega

/-- **Theorem 15.16 (100% Unconditional — Uniform Explicit Square-Root-in-`p` Runge Bound
for `k = 8`)**:
For **EVERY** `p > q ≥ 1` and **EVERY** solution `(n, m) ∈ ℕ²` to
`q ^ 2 * blockProd m 8 = p ^ 2 * blockProd n 8`:
1. `q * (2 * m + 9) < p * (2 * n + 9)` and `q * k8Q4 m < p * k8Q4 n` (zero asymptotic-branch
   solutions!);
2. **Exact sharp square-root-in-`p` effective bound (ZERO `tow_6`!):**
   `(p + q) * (2 * n + 9) ^ 2 < 256 * p ^ 2 + 42 * (p + q)`
   (and in particular `(2 * n + 9) ^ 2 < 256 * p + 42`!). -/
theorem erdos677_k8_square_ratio_explicit_bound {q p n m : ℕ} (hq : 1 ≤ q) (hqp : q < p)
    (heq : q ^ 2 * blockProd m 8 = p ^ 2 * blockProd n 8) :
    q * (2 * m + 9) < p * (2 * n + 9) ∧
      q * k8Q4 m < p * k8Q4 n ∧
      (p + q) * (2 * n + 9) ^ 2 < 256 * p ^ 2 + 42 * (p + q) ∧
      (2 * n + 9) ^ 2 < 256 * p + 42 := by
  -- Step 1: `n < m` since `q^2 < p^2` and `blockProd · 8` is strictly increasing
  have hPn_pos : 0 < blockProd n 8 := by
    rw [blockProd_8_expand]; positivity
  have hPm_gt : blockProd n 8 < blockProd m 8 := by
    have h1 : q ^ 2 * blockProd n 8 < p ^ 2 * blockProd n 8 :=
      Nat.mul_lt_mul_of_pos_right (Nat.pow_lt_pow_left hqp (by omega)) hPn_pos
    rw [← heq] at h1
    exact Nat.lt_of_mul_lt_mul_left h1
  have hnm : n < m := by
    by_contra hle
    push Not at hle
    have hmono : blockProd m 8 ≤ blockProd n 8 := by
      rw [blockProd_8_expand, blockProd_8_expand]
      gcongr
    omega
  set y := 2 * n + 9
  set z := 2 * m + 9
  have hy9 : 9 ≤ y := by dsimp [y]; omega
  have hyz : y < z := by dsimp [y, z]; omega
  -- Step 2: Centered factorization `256 * blockProd x 8 = (t^2 - 1)(t^2 - 9)(t^2 - 25)(t^2 - 49)` in `ℤ`
  have hF_eq : ∀ x : ℕ,
      (256 : ℤ) * (blockProd x 8 : ℤ) =
        (((2 * (x : ℤ) + 9) ^ 2 - 1) * ((2 * (x : ℤ) + 9) ^ 2 - 9) *
          ((2 * (x : ℤ) + 9) ^ 2 - 25) * ((2 * (x : ℤ) + 9) ^ 2 - 49)) := by
    intro x
    rw [blockProd_8_expand]; push_cast; ring
  have hfac_lt : ∀ c : ℤ, 0 < c →
      ((y : ℤ) ^ 2 - c) * (z : ℤ) ^ 2 < ((z : ℤ) ^ 2 - c) * (y : ℤ) ^ 2 := by
    intro c hc
    have hyzZ : (y : ℤ) < (z : ℤ) := by exact_mod_cast hyz
    have hyZ : (9 : ℤ) ≤ (y : ℤ) := by exact_mod_cast hy9
    have hyz2 : (y : ℤ) ^ 2 < (z : ℤ) ^ 2 := by nlinarith
    nlinarith
  have hpos_y : ∀ c : ℤ, c ≤ 49 → (0 : ℤ) < (y : ℤ) ^ 2 - c := by
    intro c hc
    have hyZ : (9 : ℤ) ≤ (y : ℤ) := by exact_mod_cast hy9
    nlinarith
  -- Multiply the 4 inequalities: `F(y) * z^8 < F(z) * y^8`
  have hF_ineq : (blockProd n 8 : ℤ) * (z : ℤ) ^ 8 < (blockProd m 8 : ℤ) * (y : ℤ) ^ 8 := by
    have h1 := hfac_lt 1 (by norm_num)
    have h2 := hfac_lt 9 (by norm_num)
    have h3 := hfac_lt 25 (by norm_num)
    have h4 := hfac_lt 49 (by norm_num)
    have h12 : (((y : ℤ) ^ 2 - 1) * (z : ℤ) ^ 2) * (((y : ℤ) ^ 2 - 9) * (z : ℤ) ^ 2) <
        (((z : ℤ) ^ 2 - 1) * (y : ℤ) ^ 2) * (((z : ℤ) ^ 2 - 9) * (y : ℤ) ^ 2) :=
      mul_lt_mul'' h1 h2 (mul_pos (hpos_y 1 (by norm_num)) (by positivity)).le
        (mul_pos (hpos_y 9 (by norm_num)) (by positivity)).le
    have h34 : (((y : ℤ) ^ 2 - 25) * (z : ℤ) ^ 2) * (((y : ℤ) ^ 2 - 49) * (z : ℤ) ^ 2) <
        (((z : ℤ) ^ 2 - 25) * (y : ℤ) ^ 2) * (((z : ℤ) ^ 2 - 49) * (y : ℤ) ^ 2) :=
      mul_lt_mul'' h3 h4 (mul_pos (hpos_y 25 (by norm_num)) (by positivity)).le
        (mul_pos (hpos_y 49 (by norm_num)) (by positivity)).le
    have h1234 := mul_lt_mul'' h12 h34
      (mul_pos (mul_pos (hpos_y 1 (by norm_num)) (by positivity))
        (mul_pos (hpos_y 9 (by norm_num)) (by positivity))).le
      (mul_pos (mul_pos (hpos_y 25 (by norm_num)) (by positivity))
        (mul_pos (hpos_y 49 (by norm_num)) (by positivity))).le
    have hFn := hF_eq n
    have hFm := hF_eq m
    have hy_cast : (2 * (n : ℤ) + 9) = (y : ℤ) := by exact_mod_cast (rfl : 2 * n + 9 = y)
    have hz_cast : (2 * (m : ℤ) + 9) = (z : ℤ) := by exact_mod_cast (rfl : 2 * m + 9 = z)
    rw [hy_cast] at hFn; rw [hz_cast] at hFm
    have hcomm : ∀ a b c d t : ℤ,
        (a * b * c * d) * t ^ 8 = (a * t ^ 2 * (b * t ^ 2)) * (c * t ^ 2 * (d * t ^ 2)) :=
      fun _ _ _ _ _ => by ring
    have h256 : (256 : ℤ) * ((blockProd n 8 : ℤ) * (z : ℤ) ^ 8) <
        (256 : ℤ) * ((blockProd m 8 : ℤ) * (y : ℤ) ^ 8) := by
      have hlhs : (256 : ℤ) * ((blockProd n 8 : ℤ) * (z : ℤ) ^ 8) =
          (((y : ℤ) ^ 2 - 1) * (z : ℤ) ^ 2 * (((y : ℤ) ^ 2 - 9) * (z : ℤ) ^ 2)) *
          (((y : ℤ) ^ 2 - 25) * (z : ℤ) ^ 2 * (((y : ℤ) ^ 2 - 49) * (z : ℤ) ^ 2)) := by
        rw [← mul_assoc, hFn]
        exact hcomm _ _ _ _ _
      have hrhs : (256 : ℤ) * ((blockProd m 8 : ℤ) * (y : ℤ) ^ 8) =
          (((z : ℤ) ^ 2 - 1) * (y : ℤ) ^ 2 * (((z : ℤ) ^ 2 - 9) * (y : ℤ) ^ 2)) *
          (((z : ℤ) ^ 2 - 25) * (y : ℤ) ^ 2 * (((z : ℤ) ^ 2 - 49) * (y : ℤ) ^ 2)) := by
        rw [← mul_assoc, hFm]
        exact hcomm _ _ _ _ _
      linarith
    linarith
  have hF_nat : blockProd n 8 * z ^ 8 < blockProd m 8 * y ^ 8 := by exact_mod_cast hF_ineq
  -- Hence `q * z < p * y`!
  have hqz_lt_py : q * z < p * y := by
    have h1 : q ^ 2 * (blockProd n 8 * z ^ 8) < q ^ 2 * (blockProd m 8 * y ^ 8) :=
      Nat.mul_lt_mul_of_pos_left hF_nat (pow_pos (by omega) 2)
    have h2 : q ^ 2 * (blockProd m 8 * y ^ 8) = p ^ 2 * (blockProd n 8 * y ^ 8) := by
      calc
        q ^ 2 * (blockProd m 8 * y ^ 8) = (q ^ 2 * blockProd m 8) * y ^ 8 := by ring
        _ = (p ^ 2 * blockProd n 8) * y ^ 8 := by rw [heq]
        _ = p ^ 2 * (blockProd n 8 * y ^ 8) := by ring
    rw [h2] at h1
    have h3 : blockProd n 8 * (q ^ 2 * z ^ 8) < blockProd n 8 * (p ^ 2 * y ^ 8) := by linarith
    have h4 : q ^ 2 * z ^ 8 < p ^ 2 * y ^ 8 := Nat.lt_of_mul_lt_mul_left h3
    have h5 : (q * z) ^ 8 < (p * y) ^ 8 := by
      have hq6 : q ^ 6 ≤ p ^ 6 := Nat.pow_le_pow_left hqp.le 6
      calc
        (q * z) ^ 8 = q ^ 6 * (q ^ 2 * z ^ 8) := by ring
        _ < q ^ 6 * (p ^ 2 * y ^ 8) := Nat.mul_lt_mul_of_pos_left h4 (pow_pos (by omega) 6)
        _ ≤ p ^ 6 * (p ^ 2 * y ^ 8) := Nat.mul_le_mul_right _ hq6
        _ = (p * y) ^ 8 := by ring
    by_contra hge
    push Not at hge
    have := Nat.pow_le_pow_left hge 8
    omega
  -- Step 3: Difference-of-squares gap forces `q * k8Q4 m < p * k8Q4 n` and the `√p` bound!
  have hdiff_sq : (q * k8Q4 m) ^ 2 + 16 * (p * y) ^ 2 = (p * k8Q4 n) ^ 2 + 16 * (q * z) ^ 2 := by
    have hn_id := k8Q4_diff_of_squares n
    have hm_id := k8Q4_diff_of_squares m
    calc
      (q * k8Q4 m) ^ 2 + 16 * (p * y) ^ 2
          = q ^ 2 * (k8Q4 m) ^ 2 + 16 * p ^ 2 * y ^ 2 := by ring
      _ = q ^ 2 * (blockProd m 8 + 16 * z ^ 2) + 16 * p ^ 2 * y ^ 2 := by rw [← hm_id]
      _ = (q ^ 2 * blockProd m 8) + 16 * q ^ 2 * z ^ 2 + 16 * p ^ 2 * y ^ 2 := by ring
      _ = (p ^ 2 * blockProd n 8) + 16 * p ^ 2 * y ^ 2 + 16 * q ^ 2 * z ^ 2 := by rw [heq]; ring
      _ = p ^ 2 * (blockProd n 8 + 16 * y ^ 2) + 16 * q ^ 2 * z ^ 2 := by ring
      _ = p ^ 2 * (k8Q4 n) ^ 2 + 16 * q ^ 2 * z ^ 2 := by rw [hn_id]
      _ = (p * k8Q4 n) ^ 2 + 16 * (q * z) ^ 2 := by ring
  have hsq_lt : (q * z) ^ 2 < (p * y) ^ 2 := Nat.pow_lt_pow_left hqz_lt_py (by omega)
  have hQ_lt : q * k8Q4 m < p * k8Q4 n := by
    have hsqQ : (q * k8Q4 m) ^ 2 < (p * k8Q4 n) ^ 2 := by omega
    by_contra hge; push Not at hge
    have := Nat.pow_le_pow_left hge 2; omega
  -- Since `q * k8Q4 m + 1 ≤ p * k8Q4 n` and `k8Q4 n < k8Q4 m`,
  -- `(p + q) * k8Q4 n < p * k8Q4 n + q * k8Q4 m ≤ (p * k8Q4 n)^2 - (q * k8Q4 m)^2 < 16 * (p * y)^2`!
  have hQm_gt : k8Q4 n < k8Q4 m := k8Q4_strictMono hnm
  have hsum_lt : (p + q) * k8Q4 n < 16 * (p * y) ^ 2 := by
    have hdiff_le : p * k8Q4 n + q * k8Q4 m + (q * k8Q4 m) ^ 2 ≤ (p * k8Q4 n) ^ 2 := by
      have h_id : (p * k8Q4 n - q * k8Q4 m) * (p * k8Q4 n + q * k8Q4 m) + (q * k8Q4 m) ^ 2 =
          (p * k8Q4 n) ^ 2 := by
        set D := p * k8Q4 n - q * k8Q4 m
        have hAB : p * k8Q4 n = D + q * k8Q4 m := (Nat.sub_add_cancel hQ_lt.le).symm
        rw [hAB]
        ring
      have h1 : 1 * (p * k8Q4 n + q * k8Q4 m) ≤
          (p * k8Q4 n - q * k8Q4 m) * (p * k8Q4 n + q * k8Q4 m) :=
        Nat.mul_le_mul_right _ (by omega)
      omega
    have h1 : (p + q) * k8Q4 n < p * k8Q4 n + q * k8Q4 m := by
      have hqm : q * k8Q4 n < q * k8Q4 m := Nat.mul_lt_mul_of_pos_left hQm_gt (by omega)
      have hadd : (p + q) * k8Q4 n = p * k8Q4 n + q * k8Q4 n := by ring
      omega
    have h2 : 1 ≤ (q * z) ^ 2 := Nat.one_le_pow 2 _ (Nat.mul_pos (by omega) (by omega))
    omega
  -- Multiply by 16 using `16 * k8Q4 n + 42 * y^2 = y^4 + 105`!
  have h16Q : 16 * k8Q4 n + 42 * y ^ 2 = y ^ 4 + 105 := by
    unfold k8Q4; dsimp only [y]; ring
  have hbound_y4 : (p + q) * y ^ 4 < (256 * p ^ 2 + 42 * (p + q)) * y ^ 2 := by
    have h1 : 16 * ((p + q) * k8Q4 n) < 16 * (16 * (p * y) ^ 2) :=
      Nat.mul_lt_mul_of_pos_left hsum_lt (by omega)
    have hmul16 : (p + q) * (16 * k8Q4 n + 42 * y ^ 2) = (p + q) * (y ^ 4 + 105) :=
      congrArg ((p + q) * ·) h16Q
    have hlhs : (p + q) * y ^ 4 + (p + q) * 105 =
        16 * ((p + q) * k8Q4 n) + 42 * (p + q) * y ^ 2 := by
      calc
        (p + q) * y ^ 4 + (p + q) * 105 = (p + q) * (y ^ 4 + 105) := by ring
        _ = (p + q) * (16 * k8Q4 n + 42 * y ^ 2) := hmul16.symm
        _ = 16 * ((p + q) * k8Q4 n) + 42 * (p + q) * y ^ 2 := by ring
    have hrhs : 16 * (16 * (p * y) ^ 2) + 42 * (p + q) * y ^ 2 =
        (256 * p ^ 2 + 42 * (p + q)) * y ^ 2 := by ring
    omega
  have hbound_y2 : (p + q) * y ^ 2 < 256 * p ^ 2 + 42 * (p + q) := by
    have : ((p + q) * y ^ 2) * y ^ 2 < (256 * p ^ 2 + 42 * (p + q)) * y ^ 2 := by
      calc
        ((p + q) * y ^ 2) * y ^ 2 = (p + q) * y ^ 4 := by ring
        _ < (256 * p ^ 2 + 42 * (p + q)) * y ^ 2 := hbound_y4
    exact Nat.lt_of_mul_lt_mul_right this
  have hbound_simple : y ^ 2 < 256 * p + 42 := by
    have hqp_pos : 0 < 256 * p * q := Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)
    have hmul_eq : (p + q) * (256 * p + 42) = 256 * p ^ 2 + 42 * (p + q) + 256 * p * q := by ring
    have : (p + q) * y ^ 2 < (p + q) * (256 * p + 42) := by omega
    exact Nat.lt_of_mul_lt_mul_left this
  exact ⟨hqz_lt_py, hQ_lt, hbound_y2, hbound_simple⟩

/-- **Theorem 15.17 (100% Unconditional — Complete Classification of Four `k = 8` Square-Ratio
Diophantine Equations)**:
For **ALL** `n, m : ℕ` (ZERO `tow_6`, ZERO hypotheses):
1. `blockProd m 8 ≠ 4 * blockProd n 8` (ZERO integer solutions!);
2. `blockProd m 8 = 9 * blockProd n 8 ↔ n = 0 ∧ m = 1` (unique overlapping solution `(0, 1)`,
   ZERO disjoint solutions!);
3. `blockProd m 8 ≠ 16 * blockProd n 8` (ZERO integer solutions!);
4. `4 * blockProd m 8 ≠ 9 * blockProd n 8` (ZERO integer solutions!). -/
theorem erdos677_k8_four_square_ratios_complete :
    (∀ n m : ℕ, blockProd m 8 ≠ 4 * blockProd n 8) ∧
    (∀ n m : ℕ, blockProd m 8 = 9 * blockProd n 8 ↔ n = 0 ∧ m = 1) ∧
    (∀ n m : ℕ, blockProd m 8 ≠ 16 * blockProd n 8) ∧
    (∀ n m : ℕ, 4 * blockProd m 8 ≠ 9 * blockProd n 8) := by
  let P8 : ℕ → ℕ := fun x =>
    (x + 1) * (x + 2) * (x + 3) * (x + 4) * (x + 5) * (x + 6) * (x + 7) * (x + 8)
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (1, 4): `(q, p) = (1, 2)` ⇒ `n < 6`, `m < 17`
    intro n m heq
    have hb := erdos677_k8_square_ratio_explicit_bound (q := 1) (p := 2) (by omega) (by omega)
      (by simpa using heq)
    have hn : n < 6 := by nlinarith [hb.2.2.1]
    have hm : m < 17 := by linarith [hb.1]
    have hchk : ∀ a : Fin 6, ∀ b : Fin 17, P8 b.val ≠ 4 * P8 a.val := by decide
    have h0 := hchk ⟨n, hn⟩ ⟨m, hm⟩
    dsimp only [P8] at h0
    rw [← blockProd_8_expand m, ← blockProd_8_expand n] at h0
    exact h0 heq
  · -- (1, 9): `(q, p) = (1, 3)` ⇒ `n < 8`, `m < 32`
    intro n m
    constructor
    · intro heq
      have hb := erdos677_k8_square_ratio_explicit_bound (q := 1) (p := 3) (by omega) (by omega)
        (by simpa using heq)
      have hn : n < 8 := by nlinarith [hb.2.2.1]
      have hm : m < 32 := by linarith [hb.1]
      have hchk : ∀ a : Fin 8, ∀ b : Fin 32,
          P8 b.val = 9 * P8 a.val → a.val = 0 ∧ b.val = 1 := by decide
      have h0 := hchk ⟨n, hn⟩ ⟨m, hm⟩
      dsimp only [P8] at h0
      rw [← blockProd_8_expand m, ← blockProd_8_expand n] at h0
      exact h0 heq
    · rintro ⟨rfl, rfl⟩
      rw [blockProd_8_expand, blockProd_8_expand]
  · -- (1, 16): `(q, p) = (1, 4)` ⇒ `n < 11`, `m < 56`
    intro n m heq
    have hb := erdos677_k8_square_ratio_explicit_bound (q := 1) (p := 4) (by omega) (by omega)
      (by simpa using heq)
    have hn : n < 11 := by nlinarith [hb.2.2.1]
    have hm : m < 56 := by linarith [hb.1]
    have hchk : ∀ a : Fin 11, ∀ b : Fin 56, P8 b.val ≠ 16 * P8 a.val := by decide
    have h0 := hchk ⟨n, hn⟩ ⟨m, hm⟩
    dsimp only [P8] at h0
    rw [← blockProd_8_expand m, ← blockProd_8_expand n] at h0
    exact h0 heq
  · -- (4, 9): `(q, p) = (2, 3)` ⇒ `n < 7`, `m < 14`
    intro n m heq
    have hb := erdos677_k8_square_ratio_explicit_bound (q := 2) (p := 3) (by omega) (by omega)
      (by simpa using heq)
    have hn : n < 7 := by nlinarith [hb.2.2.1]
    have hm : m < 14 := by linarith [hb.1]
    have hchk : ∀ a : Fin 7, ∀ b : Fin 14, 4 * P8 b.val ≠ 9 * P8 a.val := by decide
    have h0 := hchk ⟨n, hn⟩ ⟨m, hm⟩
    dsimp only [P8] at h0
    rw [← blockProd_8_expand m, ← blockProd_8_expand n] at h0
    exact h0 heq

end PillarIV_K8RungeResolutions

end ATGBreakthroughs.Path15

