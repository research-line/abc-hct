import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators Polynomial

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace ResearchProofs.Projects.IutGapSeries

/-!
# Machine-Checked Proofs for the `IUTchIII`, Corollary 3.12 Obstructions (`Proof.lean`)

Complete `0 sorry`, `0 admit`, `0` custom-axiom Lean 4 proofs matching
`ResearchProofs.Projects.IutGapSeries.Spec` character-for-character on all public definitions,
structures, and theorem signatures (`leanprover/lean4:v4.36.0`, Mathlib `fc4f59e5`).
-/

-- ============================================================================
-- Public Definitions (Verbatim Match to Spec.lean)
-- ============================================================================

/-- Uniform coordinate mean `A(u) = (1 / d) ∑_{i} u_i` on `Fin d → ℝ` (Part 1, Proposition 4.1). -/
noncomputable def uniformMean {d : ℕ} (u : Fin d → ℝ) : ℝ :=
  (∑ i : Fin d, u i) / (d : ℝ)

/-- Constant all-ones vector `1 = (1, …, 1)` in `Fin d → ℝ`. -/
def onesVec (d : ℕ) : Fin d → ℝ :=
  fun _ ↦ 1

/-- Centering projection `u^ess = u - A(u) · 1` onto the zero-mean hyperplane `1⊥`
(Part 1, Section II.B). -/
noncomputable def centerProfile {d : ℕ} (u : Fin d → ℝ) : Fin d → ℝ :=
  fun i ↦ u i - uniformMean u

/-- Finite-dimensional linear-algebraic model abstraction (`QualitativeCor312Package`) motivated by
the two-theater comparison interface at Step `(ξ-d) → (ξ-f)` of `IUTchIII`, Corollary 3.12 (Part 1,
Section II.B; abstracting quotient-level container transport without the numerical readout
compatibility and order-transfer Obligations 6–7 of Part 3 `v0.3`):
- `baseline < 0` models a restricted classical baseline inequality;
- `theater0` and `theater1` model log-shell coordinate readouts in two distinct theaters, both
  carrying strictly negative raw radial log-means (`uniformMean < 0`);
- `containerEquiv` is an orientation-preserving linear transport isomorphism between the two real
  readout containers acting as the exact identity on the zero-mean quotient `1⊥`
  (`∀ u, centerProfile (containerEquiv u) = centerProfile u`) and preserving positive orientation
  on the radial line `ℝ · 1` (`containerEquiv 1 = α • 1` with `α > 0`);
- `h_transport : theater1 = containerEquiv theater0` couples the target readout directly to the
  source readout via `containerEquiv` (forcing `centerProfile theater1 = centerProfile theater0`);
- `hullReadout` is the raw cross-theater comparison residual `baseline + (A(u₁) - A(u₀))`. -/
structure QualitativeCor312Package (d : ℕ) where
  hd : 1 ≤ d
  baseline : ℝ
  h_baseline_neg : baseline < 0
  theater0 : Fin d → ℝ
  theater1 : Fin d → ℝ
  h_theater0_neg : uniformMean theater0 < 0
  h_theater1_neg : uniformMean theater1 < 0
  containerEquiv : (Fin d → ℝ) ≃ₗ[ℝ] (Fin d → ℝ)
  h_quotient_id : ∀ u : Fin d → ℝ, centerProfile (containerEquiv u) = centerProfile u
  h_radial_pos : ∃ α : ℝ, 0 < α ∧ containerEquiv (onesVec d) = α • onesVec d
  h_transport : theater1 = containerEquiv theater0
  h_centered_match : centerProfile theater1 = centerProfile theater0
  hullReadout : ℝ
  h_hull_def : hullReadout = baseline + (uniformMean theater1 - uniformMean theater0)

/-- Sufficient radial gauge inequality (`MetricGaugeCoupling`): finite-dimensional model hypothesis
bounding the radial mean of `theater1` by that of `theater0` (modeling the numerical scale/order
coupling required across Bridge Certificate Obligations 6–7 in Part 2 & Part 3 `v0.3`). -/
def MetricGaugeCoupling {d : ℕ} (P : QualitativeCor312Package d) : Prop :=
  uniformMean P.theater1 ≤ uniformMean P.theater0

/-- Archimedean logarithmic absolute value `log |x|` on `ℚ` (for `x ≠ 0`). -/
noncomputable def ratArchLogAbs (x : ℚ) : ℝ :=
  Real.log |(x : ℝ)|

/-- Normalized `p`-adic logarithmic absolute value `-v_p(x) log p` on `ℚ` using Mathlib's
`padicValRat p x`. -/
noncomputable def ratPadicLogAbs (p : ℕ) (x : ℚ) : ℝ :=
  -(padicValRat p x : ℝ) * Real.log (p : ℝ)

/-- Weighted product-formula predicate on `ℚˣ`: `(wArch, wPadic)` preserves the logarithmic
product formula across every finite prime support `S` and every nonzero rational `x ∈ ℚˣ`
unramified outside `S` (Part 6 & Tool Supplement S; Paper A, Remark 7.3). -/
def IsProductFormulaWeightOnQ (wArch : ℝ) (wPadic : ℕ → ℝ) : Prop :=
  ∀ (S : Finset ℕ), (∀ p ∈ S, Nat.Prime p) →
    ∀ (x : ℚ), x ≠ 0 →
      (∀ q : ℕ, Nat.Prime q → q ∉ S → padicValRat q x = 0) →
      wArch * ratArchLogAbs x + ∑ p ∈ S, wPadic p * ratPadicLogAbs p x = 0

/-- Exact `l`-adic torsion-normalized local residual `r_j^v = log l · (1 / (l - 1) - j · v_q)`
reflecting `|Θ_tors(q_v, ζ_l^j)|_v = l^{-1/(l-1)}` at `v ∣ l` (Part 1 `v6.4`, Lemma 3.2 &
Remark 3.8). -/
noncomputable def lAdicTorsionResidual (l j : ℕ) (v_q : ℝ) : ℝ :=
  Real.log (l : ℝ) * (1 / ((l : ℝ) - 1) - (j : ℝ) * v_q)

/-- Archimedean torsion-normalized upper envelope `((d + 1) / 2) log q - log l / (2d)`
obtained after dropping the negative Pochhammer ratio Term III (Part 1, Lemma 3.5, Eq. (3.12)). -/
noncomputable def archTorsionUpperEnvelope (d l : ℕ) (q : ℝ) : ℝ :=
  (((d : ℝ) + 1) / 2) * Real.log q - Real.log (l : ℝ) / (2 * (d : ℝ))

/-- Fixed-parameter local power-profile mean `R_l = (1 / d) ∑_{j=1}^d j(1 - j) log ρ` for
`ρ = |q_v|_v ∈ (0, 1)` and `d = (l - 1) / 2` (Part 1, Proposition 6.2, Eq. (6.7)). -/
noncomputable def powerProfileLocalMean (d : ℕ) (ρ : ℝ) : ℝ :=
  (1 / (d : ℝ)) * ∑ j ∈ Finset.Icc 1 d, ((j : ℝ) * (1 - (j : ℝ)) * Real.log ρ)

/-- Standard Euclidean inner product `⟨u, v⟩ = ∑_i u_i v_i` on `Fin n → ℝ`. -/
def dotVec {n : ℕ} (u v : Fin n → ℝ) : ℝ :=
  ∑ i : Fin n, u i * v i

/-- Membership in the zero-mean orthogonal complement `H = 1⊥ = {u | ⟨1, u⟩ = 0}`. -/
def InZeroMeanSubspace {n : ℕ} (u : Fin n → ℝ) : Prop :=
  dotVec (onesVec n) u = 0

/-- Rank-one secular perturbation `T_J(f) = T₀(f) + c ⟨q̂, f⟩ q̂` on `Fin n → ℝ`
(Part 1, Section IV.C, Lemma 4.2). -/
def rankOnePerturb {n : ℕ} (T₀ : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ))
    (qHat : Fin n → ℝ) (c : ℝ) (f : Fin n → ℝ) : Fin n → ℝ :=
  T₀ f + (c * dotVec qHat f) • qHat

-- ============================================================================
-- Private Helper Lemmas
-- ============================================================================

private lemma uniformMean_const {d : ℕ} (hd : 1 ≤ d) (c : ℝ) :
    uniformMean (fun _ : Fin d ↦ c) = c := by
  unfold uniformMean
  have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin, hd_ne]

private lemma uniformMean_centerProfile_eq_zero {d : ℕ} (hd : 1 ≤ d) (u : Fin d → ℝ) :
    uniformMean (centerProfile u) = 0 := by
  dsimp only [uniformMean, centerProfile]
  have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  rw [Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ hd_ne, sub_self, zero_div]

private lemma pi_eq_sum_single {d : ℕ} (u : Fin d → ℝ) :
    u = ∑ i : Fin d, u i • Pi.single i (1 : ℝ) := by
  ext j
  rw [Finset.sum_apply]
  simp [Pi.single_apply]

private lemma single_comp_perm {d : ℕ} (σ : Equiv.Perm (Fin d)) (i i₀ : Fin d)
    (hσ : σ i = i₀) :
    (Pi.single i₀ (1 : ℝ)) ∘ σ = Pi.single i (1 : ℝ) := by
  ext j
  simp only [Function.comp_apply, Pi.single_apply]
  by_cases hji : j = i
  · subst hji
    simp [hσ]
  · have hneq : σ j ≠ i₀ := by
      intro h
      exact hji (σ.injective (h.trans hσ.symm))
    simp [hji, hneq]

private lemma uniformMean_add {d : ℕ} (u v : Fin d → ℝ) :
    uniformMean (u + v) = uniformMean u + uniformMean v := by
  unfold uniformMean
  simp only [Pi.add_apply, Finset.sum_add_distrib]
  ring

private lemma uniformMean_smul {d : ℕ} (r : ℝ) (u : Fin d → ℝ) :
    uniformMean (r • u) = r * uniformMean u := by
  unfold uniformMean
  simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
  ring

private noncomputable def radialDilationMap (d : ℕ) (α : ℝ) :
    (Fin d → ℝ) →ₗ[ℝ] (Fin d → ℝ) where
  toFun u i := centerProfile u i + α * uniformMean u
  map_add' u v := by
    ext i
    simp only [Pi.add_apply, centerProfile, uniformMean_add]
    ring
  map_smul' r u := by
    ext i
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, centerProfile, uniformMean_smul]
    ring

private lemma uniformMean_radialDilationMap {d : ℕ} (hd : 1 ≤ d) (α : ℝ) (u : Fin d → ℝ) :
    uniformMean (radialDilationMap d α u) = α * uniformMean u := by
  have hsplit : radialDilationMap d α u =
      centerProfile u + (fun _ ↦ α * uniformMean u) := rfl
  rw [hsplit, uniformMean_add, uniformMean_centerProfile_eq_zero hd u,
    uniformMean_const hd (α * uniformMean u), zero_add]

private lemma centerProfile_radialDilationMap {d : ℕ} (hd : 1 ≤ d) (α : ℝ) (u : Fin d → ℝ) :
    centerProfile (radialDilationMap d α u) = centerProfile u := by
  ext i
  change (centerProfile u i + α * uniformMean u) -
    uniformMean (radialDilationMap d α u) = centerProfile u i
  rw [uniformMean_radialDilationMap hd α u]
  ring

private noncomputable def radialDilationEquiv (d : ℕ) (hd : 1 ≤ d) (α : ℝ) (hα : 0 < α) :
    (Fin d → ℝ) ≃ₗ[ℝ] (Fin d → ℝ) :=
  { radialDilationMap d α with
    invFun := radialDilationMap d α⁻¹
    left_inv := fun u ↦ by
      ext i
      have hα_ne : α ≠ 0 := ne_of_gt hα
      change centerProfile (radialDilationMap d α u) i +
        α⁻¹ * uniformMean (radialDilationMap d α u) = u i
      rw [centerProfile_radialDilationMap hd α u,
        uniformMean_radialDilationMap hd α u]
      unfold centerProfile
      rw [← mul_assoc, inv_mul_cancel₀ hα_ne, one_mul]
      ring
    right_inv := fun u ↦ by
      ext i
      have hα_ne : α ≠ 0 := ne_of_gt hα
      change centerProfile (radialDilationMap d α⁻¹ u) i +
        α * uniformMean (radialDilationMap d α⁻¹ u) = u i
      rw [centerProfile_radialDilationMap hd α⁻¹ u,
        uniformMean_radialDilationMap hd α⁻¹ u]
      unfold centerProfile
      rw [← mul_assoc, mul_inv_cancel₀ hα_ne, one_mul]
      ring }

private lemma radialDilationEquiv_ones {d : ℕ} (hd : 1 ≤ d) (α : ℝ) (hα : 0 < α) :
    radialDilationEquiv d hd α hα (onesVec d) = α • onesVec d := by
  ext i
  change centerProfile (onesVec d) i + α * uniformMean (onesVec d) = (α • onesVec d) i
  unfold centerProfile onesVec
  rw [uniformMean_const hd 1]
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

private lemma padicValRat_prime_other {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hne : q ≠ p) : padicValRat q (p : ℚ) = 0 := by
  have hcast : (p : ℚ) = ((p : ℤ) : ℚ) := by norm_cast
  rw [hcast, padicValRat.of_int]
  have hndvd_nat : ¬ (q ∣ p) := by
    intro hdvd
    rcases (Nat.dvd_prime hp).mp hdvd with h1 | heq
    · exact hq.ne_one h1
    · exact hne heq
  have hndvd_int : ¬ ((q : ℤ) ∣ (p : ℤ)) := by
    exact_mod_cast hndvd_nat
  exact_mod_cast padicValInt.eq_zero_of_not_dvd hndvd_int

private lemma padicValRat_zpow_prime {p : ℕ} (hp : Nat.Prime p) (k : ℤ) :
    padicValRat p ((p : ℚ) ^ k) = k := by
  have _ : Fact p.Prime := ⟨hp⟩
  rw [padicValRat.zpow (p : ℚ), padicValRat.self hp.one_lt, mul_one]

private lemma padicValRat_zpow_other {p q : ℕ} (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hne : q ≠ p) (k : ℤ) :
    padicValRat q ((p : ℚ) ^ k) = 0 := by
  have _ : Fact q.Prime := ⟨hq⟩
  rw [padicValRat.zpow (p : ℚ), padicValRat_prime_other hp hq hne, mul_zero]

private lemma padicValRat_prod_primes (S : Finset ℕ) (hS : ∀ p ∈ S, Nat.Prime p)
    (e : ℕ → ℤ) (q : ℕ) (hq : Nat.Prime q) :
    padicValRat q (∏ p ∈ S, (p : ℚ) ^ (e p)) = if q ∈ S then e q else 0 := by
  classical
  have _ : Fact q.Prime := ⟨hq⟩
  induction S using Finset.induction_on with
  | empty =>
    simp
  | @insert a s ha ih =>
    have ha_prime : Nat.Prime a := hS a (Finset.mem_insert_self a s)
    have hs_primes : ∀ p ∈ s, Nat.Prime p := fun p hp ↦ hS p (Finset.mem_insert_of_mem hp)
    rw [Finset.prod_insert ha]
    have ha0 : (a : ℚ) ^ (e a) ≠ 0 := zpow_ne_zero _ (Nat.cast_ne_zero.mpr ha_prime.ne_zero)
    have hs0 : (∏ p ∈ s, (p : ℚ) ^ (e p)) ≠ 0 := by
      apply Finset.prod_ne_zero_iff.mpr
      intro p hp
      exact zpow_ne_zero _ (Nat.cast_ne_zero.mpr (hs_primes p hp).ne_zero)
    rw [padicValRat.mul ha0 hs0, ih hs_primes]
    by_cases hqa : q = a
    · subst hqa
      rw [padicValRat_zpow_prime ha_prime]
      simp [ha]
    · rw [padicValRat_zpow_other ha_prime hq hqa, zero_add]
      simp [Finset.mem_insert, hqa]

private lemma archLogAbs_prod_primes (S : Finset ℕ) (hS : ∀ p ∈ S, Nat.Prime p) (e : ℕ → ℤ) :
    ratArchLogAbs (∏ p ∈ S, (p : ℚ) ^ (e p)) =
      ∑ p ∈ S, (e p : ℝ) * Real.log (p : ℝ) := by
  classical
  unfold ratArchLogAbs
  induction S using Finset.induction_on with
  | empty =>
    simp
  | @insert a s ha ih =>
    have ha_prime : Nat.Prime a := hS a (Finset.mem_insert_self a s)
    have hs_primes : ∀ p ∈ s, Nat.Prime p := fun p hp ↦ hS p (Finset.mem_insert_of_mem hp)
    rw [Finset.prod_insert ha, Finset.sum_insert ha]
    push_cast
    have ha_pos : (0 : ℝ) < (a : ℝ) ^ (e a) :=
      zpow_pos (Nat.cast_pos.mpr ha_prime.pos) (e a)
    have hs_pos : (0 : ℝ) < ∏ p ∈ s, (p : ℝ) ^ (e p) := by
      apply Finset.prod_pos
      intro p hp
      exact zpow_pos (Nat.cast_pos.mpr (hs_primes p hp).pos) (e p)
    rw [abs_mul, abs_of_pos ha_pos, abs_of_pos hs_pos,
      Real.log_mul (ne_of_gt ha_pos) (ne_of_gt hs_pos)]
    have hlog_zpow : Real.log ((a : ℝ) ^ (e a)) = (e a : ℝ) * Real.log (a : ℝ) :=
      Real.log_zpow (a : ℝ) (e a)
    have h_ih : Real.log (∏ p ∈ s, (p : ℝ) ^ (e p)) =
        ∑ p ∈ s, (e p : ℝ) * Real.log (p : ℝ) := by
      have h_eq : Real.log |((∏ p ∈ s, (p : ℚ) ^ (e p) : ℚ) : ℝ)| =
          Real.log (∏ p ∈ s, (p : ℝ) ^ (e p)) := by
        push_cast
        rw [abs_of_pos hs_pos]
      rw [← h_eq, ih hs_primes]
    rw [hlog_zpow, h_ih]

private lemma padicValRat_nat_nonneg {q : ℕ} (hq : Nat.Prime q) :
    ∀ (n : ℕ), n ≠ 0 → 0 ≤ padicValRat q (n : ℚ) := by
  have _ : Fact q.Prime := ⟨hq⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hn1 : n = 1
    · subst hn1; simp
    · rcases Nat.exists_prime_and_dvd hn1 with ⟨p₀, hp₀, m, rfl⟩
      have hm0 : m ≠ 0 := fun hm ↦ hn (by simp [hm])
      have hm_lt : m < p₀ * m := by
        have hp2 : 2 ≤ p₀ := hp₀.two_le
        have hm_pos : 0 < m := Nat.pos_of_ne_zero hm0
        nlinarith
      have hcast : ((p₀ * m : ℕ) : ℚ) = (p₀ : ℚ) * (m : ℚ) := by push_cast; rfl
      rw [hcast, padicValRat.mul (Nat.cast_ne_zero.mpr hp₀.ne_zero) (Nat.cast_ne_zero.mpr hm0)]
      have h1 : 0 ≤ padicValRat q (p₀ : ℚ) := by
        by_cases hqp : q = p₀
        · subst hqp; rw [padicValRat.self hq.one_lt]; norm_num
        · rw [padicValRat_prime_other hp₀ hq hqp]
      have h2 : 0 ≤ padicValRat q (m : ℚ) := ih m hm_lt hm0
      linarith

private lemma padicValRat_nat_eq_zero_of_not_dvd {q : ℕ} (hq : Nat.Prime q) :
    ∀ (n : ℕ), n ≠ 0 → ¬ (q ∣ n) → padicValRat q (n : ℚ) = 0 := by
  have _ : Fact q.Prime := ⟨hq⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn hndvd
    by_cases hn1 : n = 1
    · subst hn1; simp
    · rcases Nat.exists_prime_and_dvd hn1 with ⟨p₀, hp₀, m, rfl⟩
      have hm0 : m ≠ 0 := fun hm ↦ hn (by simp [hm])
      have hm_lt : m < p₀ * m := by
        have hp2 : 2 ≤ p₀ := hp₀.two_le
        have hm_pos : 0 < m := Nat.pos_of_ne_zero hm0
        nlinarith
      have hqp : q ≠ p₀ := fun h ↦ hndvd (h ▸ dvd_mul_right p₀ m)
      have hqm : ¬ (q ∣ m) := fun h ↦ hndvd (dvd_mul_of_dvd_right h p₀)
      have hcast : ((p₀ * m : ℕ) : ℚ) = (p₀ : ℚ) * (m : ℚ) := by push_cast; rfl
      rw [hcast, padicValRat.mul (Nat.cast_ne_zero.mpr hp₀.ne_zero) (Nat.cast_ne_zero.mpr hm0),
        padicValRat_prime_other hp₀ hq hqp, ih m hm_lt hm0 hqm, add_zero]

private lemma padicValRat_nat_pos_of_dvd {q n : ℕ} (hq : Nat.Prime q) (hn : n ≠ 0)
    (hdvd : q ∣ n) : 0 < padicValRat q (n : ℚ) := by
  have _ : Fact q.Prime := ⟨hq⟩
  rcases hdvd with ⟨m, rfl⟩
  have hm0 : m ≠ 0 := fun hm ↦ hn (by simp [hm])
  have hcast : ((q * m : ℕ) : ℚ) = (q : ℚ) * (m : ℚ) := by push_cast; rfl
  rw [hcast, padicValRat.mul (Nat.cast_ne_zero.mpr hq.ne_zero) (Nat.cast_ne_zero.mpr hm0),
    padicValRat.self hq.one_lt]
  have hm_nonneg := padicValRat_nat_nonneg hq m hm0
  linarith

private lemma log_nat_eq_sum_padicValRat (S : Finset ℕ) (hS : ∀ p ∈ S, Nat.Prime p) :
    ∀ (n : ℕ), n ≠ 0 → (∀ q : ℕ, Nat.Prime q → q ∣ n → q ∈ S) →
      Real.log (n : ℝ) = ∑ p ∈ S, (padicValRat p (n : ℚ) : ℝ) * Real.log (p : ℝ) := by
  classical
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn hdiv
    by_cases hn1 : n = 1
    · subst hn1; simp
    · rcases Nat.exists_prime_and_dvd hn1 with ⟨p₀, hp₀, hdvd⟩
      have hp₀S : p₀ ∈ S := hdiv p₀ hp₀ hdvd
      rcases hdvd with ⟨m, rfl⟩
      have hm0 : m ≠ 0 := fun hm ↦ hn (by simp [hm])
      have hm_lt : m < p₀ * m := by
        have hp2 : 2 ≤ p₀ := hp₀.two_le
        have hm_pos : 0 < m := Nat.pos_of_ne_zero hm0
        nlinarith
      have hm_div : ∀ q : ℕ, Nat.Prime q → q ∣ m → q ∈ S :=
        fun q hq hqm ↦ hdiv q hq (dvd_mul_of_dvd_right hqm p₀)
      have h_ih := ih m hm_lt hm0 hm_div
      have hp₀_pos : (0 : ℝ) < (p₀ : ℝ) := Nat.cast_pos.mpr hp₀.pos
      have hm_pos_r : (0 : ℝ) < (m : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm0)
      have hlog_mul : Real.log ((p₀ * m : ℕ) : ℝ) = Real.log (p₀ : ℝ) + Real.log (m : ℝ) := by
        push_cast
        exact Real.log_mul (ne_of_gt hp₀_pos) (ne_of_gt hm_pos_r)
      have hpadic_split :
          (∑ p ∈ S, (padicValRat p ((p₀ * m : ℕ) : ℚ) : ℝ) * Real.log (p : ℝ)) =
            (∑ p ∈ S, (padicValRat p (p₀ : ℚ) : ℝ) * Real.log (p : ℝ)) +
            (∑ p ∈ S, (padicValRat p (m : ℚ) : ℝ) * Real.log (p : ℝ)) := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun p hp ↦ ?_
        have _ : Fact p.Prime := ⟨hS p hp⟩
        have hcast_q : ((p₀ * m : ℕ) : ℚ) = (p₀ : ℚ) * (m : ℚ) := by push_cast; rfl
        rw [hcast_q,
          padicValRat.mul (Nat.cast_ne_zero.mpr hp₀.ne_zero) (Nat.cast_ne_zero.mpr hm0)]
        push_cast
        ring
      have hsingle : (∑ p ∈ S, (padicValRat p (p₀ : ℚ) : ℝ) * Real.log (p : ℝ)) =
          Real.log (p₀ : ℝ) := by
        rw [Finset.sum_eq_single p₀]
        · rw [padicValRat.self hp₀.one_lt]; simp
        · intro p hp hne
          rw [padicValRat_prime_other hp₀ (hS p hp) hne]; simp
        · intro hnot; exact False.elim (hnot hp₀S)
      rw [hlog_mul, hpadic_split, hsingle, h_ih]

private lemma rat_standard_product_formula (S : Finset ℕ) (hS : ∀ p ∈ S, Nat.Prime p)
    (x : ℚ) (hx : x ≠ 0) (hsupp : ∀ q : ℕ, Nat.Prime q → q ∉ S → padicValRat q x = 0) :
    ratArchLogAbs x + ∑ p ∈ S, ratPadicLogAbs p x = 0 := by
  obtain ⟨a, ha_def⟩ : ∃ a : ℕ, x.num.natAbs = a := ⟨x.num.natAbs, rfl⟩
  obtain ⟨b, hb_def⟩ : ∃ b : ℕ, x.den = b := ⟨x.den, rfl⟩
  have hb0 : b ≠ 0 := hb_def ▸ x.den_nz
  have hmul_q : x * (b : ℚ) = (x.num : ℚ) := by
    rw [← hb_def]
    exact Rat.mul_den_eq_num x
  have hb_q0 : (b : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hb0
  have hnum_q0 : (x.num : ℚ) ≠ 0 := by
    rw [← hmul_q]
    exact mul_ne_zero hx hb_q0
  have hnum0 : x.num ≠ 0 := Int.cast_ne_zero.mp hnum_q0
  have ha0 : a ≠ 0 := ha_def ▸ Int.natAbs_ne_zero.mpr hnum0
  have hcop : Nat.Coprime a b := by
    rw [← ha_def, ← hb_def]
    exact x.reduced
  have hpadic_num : ∀ q : ℕ, padicValRat q (x.num : ℚ) = padicValRat q (a : ℚ) := by
    intro q
    rcases Int.natAbs_eq x.num with hpos | hneg
    · rw [ha_def] at hpos
      have hq_eq : (x.num : ℚ) = (a : ℚ) := by exact_mod_cast hpos
      rw [hq_eq]
    · rw [ha_def] at hneg
      have hq_eq : (x.num : ℚ) = -(a : ℚ) := by exact_mod_cast hneg
      rw [hq_eq, padicValRat.neg]
  have hpadic_eq : ∀ q : ℕ, Nat.Prime q →
      padicValRat q x + padicValRat q (b : ℚ) = padicValRat q (a : ℚ) := by
    intro q hq
    have _ : Fact q.Prime := ⟨hq⟩
    rw [← padicValRat.mul hx hb_q0, hmul_q, hpadic_num q]
  have ha_div : ∀ q : ℕ, Nat.Prime q → q ∣ a → q ∈ S := by
    intro q hq hqa
    by_contra hqS
    have hqb : ¬ (q ∣ b) := by
      intro hqb_dvd
      exact hq.not_dvd_one (hcop.gcd_eq_one ▸ Nat.dvd_gcd hqa hqb_dvd)
    have hv_a : 0 < padicValRat q (a : ℚ) := padicValRat_nat_pos_of_dvd hq ha0 hqa
    have hv_b : padicValRat q (b : ℚ) = 0 := padicValRat_nat_eq_zero_of_not_dvd hq b hb0 hqb
    have hv_x : padicValRat q x = 0 := hsupp q hq hqS
    have hrel := hpadic_eq q hq
    linarith
  have hb_div : ∀ q : ℕ, Nat.Prime q → q ∣ b → q ∈ S := by
    intro q hq hqb
    by_contra hqS
    have hqa : ¬ (q ∣ a) := by
      intro hqa_dvd
      exact hq.not_dvd_one (hcop.gcd_eq_one ▸ Nat.dvd_gcd hqa_dvd hqb)
    have hv_b : 0 < padicValRat q (b : ℚ) := padicValRat_nat_pos_of_dvd hq hb0 hqb
    have hv_a : padicValRat q (a : ℚ) = 0 := padicValRat_nat_eq_zero_of_not_dvd hq a ha0 hqa
    have hv_x : padicValRat q x = 0 := hsupp q hq hqS
    have hrel := hpadic_eq q hq
    linarith
  have ha_pos_r : (0 : ℝ) < (a : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero ha0)
  have hb_pos_r : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hb0)
  have habs_num : |((x.num : ℚ) : ℝ)| = (a : ℝ) := by
    rcases Int.natAbs_eq x.num with hpos | hneg
    · rw [ha_def] at hpos
      have hr_eq : ((x.num : ℚ) : ℝ) = (a : ℝ) := by exact_mod_cast hpos
      rw [hr_eq, abs_of_pos ha_pos_r]
    · rw [ha_def] at hneg
      have hr_eq : ((x.num : ℚ) : ℝ) = -(a : ℝ) := by exact_mod_cast hneg
      rw [hr_eq, abs_neg, abs_of_pos ha_pos_r]
  have hmul_r : |(x : ℝ)| * (b : ℝ) = (a : ℝ) := by
    have hcast_r : (x : ℝ) * (b : ℝ) = ((x.num : ℚ) : ℝ) := by exact_mod_cast hmul_q
    calc
      |(x : ℝ)| * (b : ℝ) = |(x : ℝ)| * |(b : ℝ)| := by rw [abs_of_pos hb_pos_r]
      _ = |(x : ℝ) * (b : ℝ)| := (abs_mul (x : ℝ) (b : ℝ)).symm
      _ = |((x.num : ℚ) : ℝ)| := by rw [hcast_r]
      _ = (a : ℝ) := habs_num
  have hx_abs_pos : 0 < |(x : ℝ)| := abs_pos.mpr (by exact_mod_cast hx)
  have hlog_arch : ratArchLogAbs x = Real.log (a : ℝ) - Real.log (b : ℝ) := by
    unfold ratArchLogAbs
    have h1 : Real.log (|(x : ℝ)| * (b : ℝ)) = Real.log (a : ℝ) := by rw [hmul_r]
    rw [Real.log_mul (ne_of_gt hx_abs_pos) (ne_of_gt hb_pos_r)] at h1
    linarith
  have hlog_a := log_nat_eq_sum_padicValRat S hS a ha0 ha_div
  have hlog_b := log_nat_eq_sum_padicValRat S hS b hb0 hb_div
  have hsum_padic : (∑ p ∈ S, ratPadicLogAbs p x) = -(Real.log (a : ℝ) - Real.log (b : ℝ)) := by
    rw [hlog_a, hlog_b, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun p hp ↦ ?_
    unfold ratPadicLogAbs
    have hrel := hpadic_eq p (hS p hp)
    have hrel_r : (padicValRat p x : ℝ) =
        (padicValRat p (a : ℚ) : ℝ) - (padicValRat p (b : ℚ) : ℝ) := by
      have hcast_z : (padicValRat p x : ℝ) + (padicValRat p (b : ℚ) : ℝ) =
          (padicValRat p (a : ℚ) : ℝ) := by exact_mod_cast hrel
      linarith
    rw [hrel_r]
    ring
  rw [hlog_arch, hsum_padic]
  ring

private lemma poly_X_pow_sub_one_eq_prod (l : ℕ) (hl : 2 ≤ l) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ l) :
    (Polynomial.X ^ l - 1 : ℂ[X]) =
      ∏ j ∈ Finset.range l, (Polynomial.X - Polynomial.C (ζ ^ j)) := by
  classical
  set Q : ℂ[X] := Polynomial.X ^ l - Polynomial.C (1 : ℂ)
  set P : ℂ[X] := ∏ j ∈ Finset.range l, (Polynomial.X - Polynomial.C (ζ ^ j))
  have hl_pos : 0 < l := by omega
  have hQ_monic : Q.Monic := Polynomial.monic_X_pow_sub_C (1 : ℂ) (by omega)
  have hP_monic : P.Monic :=
    Polynomial.monic_prod_of_monic _ _ (fun j _ ↦ Polynomial.monic_X_sub_C (ζ ^ j))
  have hQ_deg : Q.natDegree = l := by
    dsimp [Q]
    exact Polynomial.natDegree_X_pow_sub_C (1 : ℂ)
  have hP_deg : P.natDegree = l := by
    rw [Polynomial.natDegree_prod_of_monic _ _ (fun j _ ↦ Polynomial.monic_X_sub_C (ζ ^ j))]
    trans (∑ _j ∈ Finset.range l, 1)
    · exact Finset.sum_congr rfl fun j _ ↦ Polynomial.natDegree_X_sub_C (ζ ^ j)
    · simp
  have hQ_eq : (Polynomial.X ^ l - 1 : ℂ[X]) = Q := by simp [Q]
  rw [hQ_eq]
  by_contra hne
  set D : ℂ[X] := Q - P
  have hD_ne : D ≠ 0 := sub_ne_zero.mpr hne
  have hD_coeff_l : D.coeff l = 0 := by
    have hQc : Q.coeff l = 1 := by
      rw [← hQ_deg]
      exact hQ_monic.leadingCoeff
    have hPc : P.coeff l = 1 := by
      rw [← hP_deg]
      exact hP_monic.leadingCoeff
    simp [D, hQc, hPc]
  have hD_natDeg_le : D.natDegree ≤ l := by
    apply Polynomial.natDegree_le_iff_coeff_eq_zero.mpr
    intro N hN
    have hQN : Q.coeff N = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
    have hPN : P.coeff N = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
    simp [D, hQN, hPN]
  have hD_natDeg_ne : D.natDegree ≠ l := by
    intro heq
    apply hD_ne
    apply Polynomial.leadingCoeff_eq_zero.mp
    rw [Polynomial.leadingCoeff, heq]
    exact hD_coeff_l
  have hD_natDeg_lt : D.natDegree < l := Nat.lt_of_le_of_ne hD_natDeg_le hD_natDeg_ne
  set Rset : Finset ℂ := (Finset.range l).image (fun j ↦ ζ ^ j)
  have hR_card : Rset.card = l := by
    rw [Finset.card_image_of_injOn]
    · exact Finset.card_range l
    · intro i hi j hj hij
      exact hζ.pow_inj (Finset.mem_range.mp hi) (Finset.mem_range.mp hj) hij
  have hR_sub' : ∀ r ∈ Rset, r ∈ D.roots := by
    intro r hr
    rw [Polynomial.mem_roots hD_ne, Polynomial.IsRoot.def]
    rcases Finset.mem_image.mp hr with ⟨j, hj, rfl⟩
    have hQ_ev : Q.eval (ζ ^ j) = 0 := by
      simp only [Q, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
        Polynomial.eval_C]
      rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow, sub_self]
    have hP_ev : P.eval (ζ ^ j) = 0 := by
      rw [Polynomial.eval_prod]
      apply Finset.prod_eq_zero hj
      simp
    simp [D, hQ_ev, hP_ev]
  have hcard_le : Rset.card ≤ D.roots.card :=
    Multiset.card_le_card (Finset.val_le_iff_val_subset.mpr (fun x hx ↦ hR_sub' x hx))
  have hroots_le : D.roots.card ≤ D.natDegree := Polynomial.card_roots' D
  omega

private lemma range_eq_insert_zero_Icc (l : ℕ) (hl : 2 ≤ l) :
    Finset.range l = insert 0 (Finset.Icc 1 (l - 1)) := by
  ext j
  simp only [Finset.mem_range, Finset.mem_insert, Finset.mem_Icc]
  omega

private lemma cubic_sum_identity (d : ℕ) :
    3 * (∑ j ∈ Finset.Icc 1 d, (j : ℝ) * ((j : ℝ) - 1)) =
      (d : ℝ) * ((d : ℝ) - 1) * ((d : ℝ) + 1) := by
  induction d with
  | zero =>
    have h_empty : Finset.Icc 1 0 = ∅ := by decide
    rw [h_empty]
    simp
  | succ k ih =>
    have h_split : Finset.Icc 1 (k + 1) = insert (k + 1) (Finset.Icc 1 k) := by
      ext x
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    have h_not_mem : (k + 1) ∉ Finset.Icc 1 k := by
      simp only [Finset.mem_Icc]
      omega
    rw [h_split, Finset.sum_insert h_not_mem, mul_add, ih]
    push_cast
    ring

-- ============================================================================
-- Theorem 1 Proof
-- ============================================================================

/-- **Theorem IUT-G1 (`iut_gap1_multiradial_gauge_unprovability_and_invariant_mean`):**
1. *Unique invariant mean under any transitive action (Part 1, Prop. 4.1):* For any transitive
   permutation family `G : Set (Equiv.Perm (Fin d))` (motivated by `𝔽_lˣ` acting transitively on
   `X = 𝔽_lˣ / {±1}`), any `G`-invariant linear functional `L : (Fin d → ℝ) →ₗ[ℝ] ℝ` normalized
   by `L(1) = 1` (`d ≥ 1`) equals `uniformMean` identically.
2. *Centering annihilation vs. raw non-invariance (Part 1, §II.B):* `uniformMean (centerProfile u) = 0`,
   `(B + uniformMean u) - (B + uniformMean (centerProfile u)) = uniformMean u`, and at `u = 1, B = 0`
   the raw residual is `1` while the centered residual is `0`.
3. *Weighted-residual non-descent (Part 1, Eq. (4.2)):* For any odd `l ≥ 3`, `q ∈ (0, 1)`, and
   conjugate-symmetric `τ(j) = τ(l - j)`, `r(j) - r(l - j) = (2j - l) log q ≠ 0` for all `1 ≤ j < l`.
4. *Sufficiency & non-vacuity of `MetricGaugeCoupling` (model abstraction for Obligations 6–7):*
   Under `MetricGaugeCoupling P`, `P.hullReadout ≤ P.baseline < 0`, and a concrete coupled package
   exists for every `d ≥ 1`.
5. *Model-theoretic non-derivability without `MetricGaugeCoupling`:* For every `d ≥ 1`, `B < 0`,
   and arbitrarily large `M > 0`, there exists a coupled `P : QualitativeCor312Package d` with
   `P.baseline = B` and `P.hullReadout = M > 0`; hence
   `¬ (∀ P : QualitativeCor312Package d, P.hullReadout ≤ 0)`. -/
theorem iut_gap1_multiradial_gauge_unprovability_and_invariant_mean
    (d : ℕ) (hd : 1 ≤ d) :
    (∀ (G : Set (Equiv.Perm (Fin d))),
      (∀ i j : Fin d, ∃ σ ∈ G, σ i = j) →
      ∀ L : (Fin d → ℝ) →ₗ[ℝ] ℝ,
        (∀ σ ∈ G, ∀ u : Fin d → ℝ, L (u ∘ σ) = L u) →
        L (onesVec d) = 1 →
        ∀ u : Fin d → ℝ, L u = uniformMean u) ∧
    ((∀ (B : ℝ) (u : Fin d → ℝ),
        uniformMean (centerProfile u) = 0 ∧
        (B + uniformMean u) - (B + uniformMean (centerProfile u)) = uniformMean u) ∧
      uniformMean (onesVec d) = 1 ∧
      uniformMean (centerProfile (onesVec d)) = 0) ∧
    (∀ (l : ℕ), Odd l → 3 ≤ l →
      ∀ (q : ℝ), 0 < q → q < 1 →
      ∀ (τ : ℕ → ℝ), (∀ j : ℕ, 1 ≤ j → j < l → τ j = τ (l - j)) →
      let r : ℕ → ℝ := fun j ↦ (j : ℝ) * Real.log q - τ j
      ∀ j : ℕ, 1 ≤ j → j < l →
        r j - r (l - j) = (2 * (j : ℝ) - (l : ℝ)) * Real.log q ∧
        r j - r (l - j) ≠ 0) ∧
    ((∀ P : QualitativeCor312Package d, MetricGaugeCoupling P →
        P.hullReadout ≤ P.baseline ∧ P.hullReadout < 0) ∧
      ∃ P_pos : QualitativeCor312Package d,
        MetricGaugeCoupling P_pos ∧ P_pos.hullReadout < 0) ∧
    ((∀ (B M : ℝ), B < 0 → 0 < M →
        ∃ P_bad : QualitativeCor312Package d,
          P_bad.baseline = B ∧ P_bad.hullReadout = M ∧ 0 < P_bad.hullReadout) ∧
      ¬ (∀ P : QualitativeCor312Package d, P.hullReadout ≤ 0)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (1) Uniqueness of normalized linear functional under any transitive action
    intro G htrans L hperm hnorm u
    let i₀ : Fin d := ⟨0, by omega⟩
    have h_basis : ∀ i : Fin d, L (Pi.single i (1 : ℝ)) = L (Pi.single i₀ (1 : ℝ)) := by
      intro i
      rcases htrans i i₀ with ⟨σ, hσG, hσi⟩
      rw [← single_comp_perm σ i i₀ hσi]
      exact hperm σ hσG (Pi.single i₀ (1 : ℝ))
    have h_ones_eq : onesVec d = ∑ i : Fin d, (1 : ℝ) • Pi.single i (1 : ℝ) :=
      pi_eq_sum_single (onesVec d)
    have h_L_i0 : (d : ℝ) * L (Pi.single i₀ (1 : ℝ)) = 1 := by
      have h1 : L (onesVec d) = ∑ i : Fin d, L (Pi.single i (1 : ℝ)) := by
        conv_lhs => rw [h_ones_eq]
        rw [map_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        simp
      rw [hnorm] at h1
      have h2 : (∑ i : Fin d, L (Pi.single i (1 : ℝ))) =
          (d : ℝ) * L (Pi.single i₀ (1 : ℝ)) := by
        trans (∑ _i : Fin d, L (Pi.single i₀ (1 : ℝ)))
        · exact Finset.sum_congr rfl fun i _ ↦ h_basis i
        · simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin]
      linarith
    have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have h_val : L (Pi.single i₀ (1 : ℝ)) = 1 / (d : ℝ) := by
      apply mul_left_cancel₀ hd_ne
      rw [h_L_i0, mul_one_div_cancel hd_ne]
    conv_lhs => rw [pi_eq_sum_single u]
    rw [map_sum]
    have h_sum : (∑ i : Fin d, L (u i • Pi.single i (1 : ℝ))) =
        ∑ i : Fin d, u i * (1 / (d : ℝ)) := by
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [map_smul, smul_eq_mul, h_basis i, h_val]
    rw [h_sum, ← Finset.sum_mul]
    unfold uniformMean
    ring
  · -- (2) Centering annihilation vs. raw non-invariance
    refine ⟨fun B u ↦ ?_, uniformMean_const hd 1, uniformMean_centerProfile_eq_zero hd (onesVec d)⟩
    have hc := uniformMean_centerProfile_eq_zero hd u
    exact ⟨hc, by rw [hc]; ring⟩
  · -- (3) Weighted-residual non-descent under conjugate symmetry
    intro l hodd hl3 q hq0 hq1 τ hτ r j hj1 hjl
    have h_sym := hτ j hj1 hjl
    have hcast : ((l - j : ℕ) : ℝ) = (l : ℝ) - (j : ℝ) := Nat.cast_sub (le_of_lt hjl)
    have hdiff : r j - r (l - j) = (2 * (j : ℝ) - (l : ℝ)) * Real.log q := by
      dsimp [r]
      rw [h_sym, hcast]
      ring
    refine ⟨hdiff, ?_⟩
    rw [hdiff]
    apply mul_ne_zero
    · rcases hodd with ⟨k, rfl⟩
      have h2j_ne : (2 * j : ℕ) ≠ 2 * k + 1 := by omega
      intro hzero
      have hreal_eq : (2 : ℝ) * (j : ℝ) = 2 * (k : ℝ) + 1 := by
        push_cast at hzero
        linarith
      have hnat_eq : 2 * j = 2 * k + 1 := by exact_mod_cast hreal_eq
      exact h2j_ne hnat_eq
    · exact ne_of_lt (Real.log_neg hq0 hq1)
  · -- (4) Sufficiency & non-vacuity of Bridge Certificate Obligation 6
    refine ⟨fun P hcouple ↦ ?_, ?_⟩
    · unfold MetricGaugeCoupling at hcouple
      have hle : P.hullReadout ≤ P.baseline := by linarith [P.h_hull_def, hcouple]
      exact ⟨hle, lt_of_le_of_lt hle P.h_baseline_neg⟩
    · let e1 := radialDilationEquiv d hd 1 (by norm_num)
      let u0 : Fin d → ℝ := fun _ ↦ -1
      have hu0_mean : uniformMean u0 = -1 := uniformMean_const hd (-1)
      have he1_u0 : uniformMean (e1 u0) = -1 := by
        change uniformMean (radialDilationMap d 1 u0) = -1
        rw [uniformMean_radialDilationMap hd 1 u0, hu0_mean]
        ring
      refine ⟨{
        hd := hd
        baseline := -1
        h_baseline_neg := by norm_num
        theater0 := u0
        theater1 := e1 u0
        h_theater0_neg := by rw [hu0_mean]; norm_num
        h_theater1_neg := by rw [he1_u0]; norm_num
        containerEquiv := e1
        h_quotient_id := fun u ↦ centerProfile_radialDilationMap hd 1 u
        h_radial_pos := ⟨1, by norm_num, radialDilationEquiv_ones hd 1 (by norm_num)⟩
        h_transport := rfl
        h_centered_match := centerProfile_radialDilationMap hd 1 u0
        hullReadout := -1
        h_hull_def := by rw [he1_u0, hu0_mean]; ring
      }, ?_, by norm_num⟩
      unfold MetricGaugeCoupling
      dsimp
      rw [he1_u0, hu0_mean]
  · -- (5) Unbounded coupled countermodel family & formal unprovability without Obligation 6
    have h_family : ∀ (B M : ℝ), B < 0 → 0 < M →
        ∃ P_bad : QualitativeCor312Package d,
          P_bad.baseline = B ∧ P_bad.hullReadout = M ∧ 0 < P_bad.hullReadout := by
      intro B M hB hM
      let S : ℝ := M - B + 1
      have hS_pos : 0 < S := by dsimp [S]; linarith
      have hS_ne : S ≠ 0 := ne_of_gt hS_pos
      let α : ℝ := 1 / S
      have hα_pos : 0 < α := div_pos zero_lt_one hS_pos
      let eα := radialDilationEquiv d hd α hα_pos
      let u0 : Fin d → ℝ := fun _ ↦ -S
      have hu0_mean : uniformMean u0 = -S := uniformMean_const hd (-S)
      have heα_u0 : uniformMean (eα u0) = -1 := by
        change uniformMean (radialDilationMap d α u0) = -1
        rw [uniformMean_radialDilationMap hd α u0, hu0_mean]
        dsimp [α]
        field_simp [hS_ne]
      refine ⟨{
        hd := hd
        baseline := B
        h_baseline_neg := hB
        theater0 := u0
        theater1 := eα u0
        h_theater0_neg := by rw [hu0_mean]; linarith
        h_theater1_neg := by rw [heα_u0]; norm_num
        containerEquiv := eα
        h_quotient_id := fun u ↦ centerProfile_radialDilationMap hd α u
        h_radial_pos := ⟨α, hα_pos, radialDilationEquiv_ones hd α hα_pos⟩
        h_transport := rfl
        h_centered_match := centerProfile_radialDilationMap hd α u0
        hullReadout := M
        h_hull_def := by
          rw [heα_u0, hu0_mean]
          dsimp [S]
          ring
      }, rfl, rfl, hM⟩
    refine ⟨h_family, ?_⟩
    intro hall
    rcases h_family (-1) 1 (by norm_num) (by norm_num) with ⟨P_bad, _, hM_eq, hM_pos⟩
    have hle := hall P_bad
    linarith

-- ============================================================================
-- Theorem 2 Proof
-- ============================================================================

/-- **Theorem IUT-G2 (`iut_gap2_product_formula_weight_rigidity_rat_and_abstract`):**
1. *Standard product formula & prime-generator valuations on `ℚˣ`:* For every prime `p`,
   `(p : ℚ) ≠ 0`, `padicValRat p (p : ℚ) = 1`, `padicValRat q (p : ℚ) = 0` for primes `q ≠ p`,
   `ratArchLogAbs (p : ℚ) + ratPadicLogAbs p (p : ℚ) = 0`, for every finite prime set `S`
   and integer exponent vector `e : ℕ → ℤ`, `x = ∏ p ∈ S, (p : ℚ) ^ (e p)` satisfies
   `ratArchLogAbs x + ∑ p ∈ S, ratPadicLogAbs p x = 0`, and every constant weight `c : ℝ`
   satisfies `IsProductFormulaWeightOnQ c (fun _ ↦ c)` across all `x ∈ ℚˣ`.
2. *Exact All-Place Weight Rigidity equivalence over `ℚˣ` (Part 6 & Supplement S; Paper A, Barrier II):*
   `IsProductFormulaWeightOnQ wArch wPadic ↔ ∀ p : ℕ, Nat.Prime p → wPadic p = wArch`
   (place-selective product-formula weights do not exist).
3. *Abstract Artin–Whaples place-separation rigidity:* Across any place family `V` with reference
   place `v₀` and two-place separating elements satisfying the unweighted and `wPlace`-weighted
   product formulas, `∀ v : V, wPlace v = wPlace v₀`. -/
theorem iut_gap2_product_formula_weight_rigidity_rat_and_abstract :
    ((∀ p : ℕ, Nat.Prime p →
        (p : ℚ) ≠ 0 ∧
        padicValRat p (p : ℚ) = 1 ∧
        (∀ q : ℕ, Nat.Prime q → q ≠ p → padicValRat q (p : ℚ) = 0) ∧
        ratArchLogAbs (p : ℚ) + ratPadicLogAbs p (p : ℚ) = 0) ∧
      (∀ (S : Finset ℕ), (∀ p ∈ S, Nat.Prime p) →
        ∀ (e : ℕ → ℤ),
          let x : ℚ := ∏ p ∈ S, (p : ℚ) ^ (e p)
          x ≠ 0 ∧ ratArchLogAbs x + ∑ p ∈ S, ratPadicLogAbs p x = 0) ∧
      (∀ c : ℝ, IsProductFormulaWeightOnQ c (fun _ ↦ c))) ∧
    (∀ (wArch : ℝ) (wPadic : ℕ → ℝ),
      IsProductFormulaWeightOnQ wArch wPadic ↔
      (∀ p : ℕ, Nat.Prime p → wPadic p = wArch)) ∧
    (∀ (V G : Type) [DecidableEq V] (v₀ : V) (ℓ : V → G → ℝ) (wPlace : V → ℝ),
      (∀ v : V, v ≠ v₀ →
        ∃ (x : G) (S : Finset V),
          v₀ ∈ S ∧ v ∈ S ∧
          (∀ w ∈ S, w ≠ v₀ → w ≠ v → ℓ w x = 0) ∧
          ℓ v x ≠ 0 ∧
          ℓ v₀ x + ℓ v x = 0 ∧
          ∑ w ∈ S, wPlace w * ℓ w x = 0) →
      ∀ v : V, wPlace v = wPlace v₀) := by
  have h_const_weight : ∀ c : ℝ, IsProductFormulaWeightOnQ c (fun _ ↦ c) := by
    intro c S hS x hx hsupp
    have hpf := rat_standard_product_formula S hS x hx hsupp
    rw [← Finset.mul_sum]
    linear_combination c * hpf
  refine ⟨⟨?_, ?_, h_const_weight⟩, ?_, ?_⟩
  · -- (1a) Prime generator valuations & standard product formula
    intro p hp
    have hp0 : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
    have hp_val : padicValRat p (p : ℚ) = 1 := padicValRat.self hp.one_lt
    refine ⟨hp0, hp_val, fun q hq hne ↦ padicValRat_prime_other hp hq hne, ?_⟩
    unfold ratArchLogAbs ratPadicLogAbs
    rw [hp_val]
    have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
    have hcast_abs : |((p : ℚ) : ℝ)| = (p : ℝ) := by
      push_cast
      exact abs_of_pos hp_pos
    rw [hcast_abs]
    ring
  · -- (1b) Finite prime-power product S-unit product formula
    intro S hS e
    dsimp
    have hx_ne : (∏ p ∈ S, (p : ℚ) ^ (e p)) ≠ 0 := by
      apply Finset.prod_ne_zero_iff.mpr
      intro p hp
      exact zpow_ne_zero _ (Nat.cast_ne_zero.mpr (hS p hp).ne_zero)
    refine ⟨hx_ne, ?_⟩
    rw [archLogAbs_prod_primes S hS e]
    have h_padic_sum : (∑ p ∈ S, ratPadicLogAbs p (∏ q ∈ S, (q : ℚ) ^ (e q))) =
        ∑ p ∈ S, -(e p : ℝ) * Real.log (p : ℝ) := by
      refine Finset.sum_congr rfl fun p hp ↦ ?_
      unfold ratPadicLogAbs
      rw [padicValRat_prod_primes S hS e p (hS p hp)]
      simp only [hp, ↓reduceIte]
    rw [h_padic_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro p _
    ring
  · -- (2) Exact All-Place Weight Rigidity Equivalence over ℚˣ
    intro wArch wPadic
    constructor
    · intro hW p hp
      have hp_mem : ∀ r ∈ ({p} : Finset ℕ), Nat.Prime r := by
        intro r hr
        rcases Finset.mem_singleton.mp hr with rfl
        exact hp
      have hp_ne : (p : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
      have hp_supp : ∀ q : ℕ, Nat.Prime q → q ∉ ({p} : Finset ℕ) → padicValRat q (p : ℚ) = 0 := by
        intro q hq hq_not
        have hne : q ≠ p := fun h ↦ hq_not (Finset.mem_singleton.mpr h)
        exact padicValRat_prime_other hp hq hne
      have heq := hW {p} hp_mem (p : ℚ) hp_ne hp_supp
      rw [Finset.sum_singleton] at heq
      unfold ratArchLogAbs ratPadicLogAbs at heq
      rw [padicValRat.self hp.one_lt] at heq
      have hp_pos : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp.pos
      have hcast_abs : |((p : ℚ) : ℝ)| = (p : ℝ) := by
        push_cast
        exact abs_of_pos hp_pos
      rw [hcast_abs] at heq
      have hlog_pos : 0 < Real.log (p : ℝ) :=
        Real.log_pos (by exact_mod_cast hp.one_lt)
      have hlog_ne : Real.log (p : ℝ) ≠ 0 := ne_of_gt hlog_pos
      have hfactor : (wArch - wPadic p) * Real.log (p : ℝ) = 0 := by
        push_cast at heq
        linarith
      rcases mul_eq_zero.mp hfactor with hdiff | hlog0
      · linarith
      · exact False.elim (hlog_ne hlog0)
    · intro h_eq S hS x hx hsupp
      have hsum_eq : (∑ p ∈ S, wPadic p * ratPadicLogAbs p x) =
          ∑ p ∈ S, wArch * ratPadicLogAbs p x := by
        refine Finset.sum_congr rfl fun p hp ↦ ?_
        rw [h_eq p (hS p hp)]
      rw [hsum_eq]
      exact h_const_weight wArch S hS x hx hsupp
  · -- (3) Abstract Artin-Whaples Place-Separation Rigidity
    intro V G _ v₀ ℓ wPlace hsep v
    by_cases hv : v = v₀
    · subst hv; rfl
    · rcases hsep v hv with ⟨x, S, hv0S, hvS, hzero, hlv_ne, hpf, hw_pf⟩
      have hpair_sub : ({v₀, v} : Finset V) ⊆ S := by
        intro w hw
        simp only [Finset.mem_insert, Finset.mem_singleton] at hw
        rcases hw with rfl | rfl <;> assumption
      have hsum_eq : (∑ w ∈ S, wPlace w * ℓ w x) =
          ∑ w ∈ ({v₀, v} : Finset V), wPlace w * ℓ w x := by
        symm
        apply Finset.sum_subset hpair_sub
        intro w hwS hwnot
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hwnot
        rw [hzero w hwS hwnot.1 hwnot.2, mul_zero]
      have hv0_ne_v : v₀ ≠ v := Ne.symm hv
      rw [hsum_eq, Finset.sum_pair hv0_ne_v] at hw_pf
      have hlv0 : ℓ v₀ x = -ℓ v x := by linarith
      rw [hlv0] at hw_pf
      have hfactor : (wPlace v - wPlace v₀) * ℓ v x = 0 := by linarith
      rcases mul_eq_zero.mp hfactor with hdiff | hlv0'
      · linarith
      · exact False.elim (hlv_ne hlv0')

-- ============================================================================
-- Theorem 3 Proof
-- ============================================================================

/-- **Theorem IUT-G3 (`iut_gap3_part1_theta_torsion_l5_counterexample_and_scaling`):**
1. *Exact cyclotomic roots-of-unity factorization over `ℂ` (Part 1, Theorem 3.3):* For any `l ≥ 2`
   and primitive `l`-th root of unity `ζ : ℂ`, `(1 - w) ∏_{j=1}^{l-1} (1 - ζ^j w) = 1 - w^l` for
   all `w ∈ ℂ`, and `∏_{j=1}^{l-1} (1 - ζ^j) = (l : ℂ)`.
2. *Integer-valuation negativity above `l` (Part 1, Lemma 3.2):* For `l ≥ 3`, `j ≥ 1`, `v_q ≥ 1`,
   `lAdicTorsionResidual l j v_q ≤ -((l - 2) log l) / (l - 1) < 0`.
3. *Ramified `l = 5, v_q = 1 / 8` positive-residual counterexample (Part 1 `v6.4`, Remark 3.8):*
   `Nat.Prime 5`, `0 < (1 / 8 : ℝ)`, `lAdicTorsionResidual 5 1 (1 / 8) = log 5 / 8 > 0`,
   `lAdicTorsionResidual 5 2 (1 / 8) = 0`, and `∑_{j=1}^2 r_j^v(5, 1/8) = log 5 / 8 > 0`.
4. *Archimedean upper envelope & Pochhammer factor bounds (Part 1, Lemma 3.5):* For `q ∈ (0, 1)`,
   `d ≥ 1`, `l = 2d + 1`, `archTorsionUpperEnvelope d l q < -log l / (2d) < 0` and
   `∀ m ≥ 1, 0 < 1 - q^m ∧ 1 - q^m < 1`.
5. *Exact cubic sum & quadratic-vs.-linear `O(1/l)` scaling (Part 1, Prop. 6.2):* Exact identity
   `R_l(ρ) = ((d² - 1) / 3)(-log ρ) = (((l - 3)(l + 1)) / 12)(-log ρ) > 0` (`d ≥ 2`, `ρ ∈ (0, 1)`)
   and explicit ratio bound `|A_l| / R_l(ρ) ≤ (12 C / (-log ρ)) · (l / ((l - 3)(l + 1)))`. -/
theorem iut_gap3_part1_theta_torsion_l5_counterexample_and_scaling :
    (∀ (l : ℕ), 2 ≤ l →
      ∀ (ζ : ℂ), IsPrimitiveRoot ζ l →
        (∀ w : ℂ, (1 - w) * (∏ j ∈ Finset.Icc 1 (l - 1), (1 - ζ ^ j * w)) = 1 - w ^ l) ∧
        (∏ j ∈ Finset.Icc 1 (l - 1), (1 - ζ ^ j)) = (l : ℂ)) ∧
    (∀ (l j : ℕ) (v_q : ℝ), 3 ≤ l → 1 ≤ j → 1 ≤ v_q →
      lAdicTorsionResidual l j v_q ≤ -(((l : ℝ) - 2) * Real.log (l : ℝ)) / ((l : ℝ) - 1) ∧
      lAdicTorsionResidual l j v_q < 0) ∧
    (Nat.Prime 5 ∧
      (0 : ℝ) < 1 / 8 ∧
      lAdicTorsionResidual 5 1 (1 / 8) = Real.log 5 / 8 ∧
      0 < lAdicTorsionResidual 5 1 (1 / 8) ∧
      lAdicTorsionResidual 5 2 (1 / 8) = 0 ∧
      (∑ j ∈ Finset.Icc 1 2, lAdicTorsionResidual 5 j (1 / 8)) = Real.log 5 / 8 ∧
      0 < (∑ j ∈ Finset.Icc 1 2, lAdicTorsionResidual 5 j (1 / 8))) ∧
    (∀ (d : ℕ) (q : ℝ), 1 ≤ d → 0 < q → q < 1 →
      let l := 2 * d + 1
      archTorsionUpperEnvelope d l q < -Real.log (l : ℝ) / (2 * (d : ℝ)) ∧
      -Real.log (l : ℝ) / (2 * (d : ℝ)) < 0 ∧
      ∀ m : ℕ, 1 ≤ m → 0 < 1 - q ^ m ∧ 1 - q ^ m < 1) ∧
    (∀ (d : ℕ) (ρ : ℝ), 2 ≤ d → 0 < ρ → ρ < 1 →
      let l := 2 * d + 1
      3 * (∑ j ∈ Finset.Icc 1 d, (j : ℝ) * ((j : ℝ) - 1)) =
        (d : ℝ) * ((d : ℝ) - 1) * ((d : ℝ) + 1) ∧
      powerProfileLocalMean d ρ = (((d : ℝ) ^ 2 - 1) / 3) * (-Real.log ρ) ∧
      powerProfileLocalMean d ρ = (((((l : ℝ) - 3) * ((l : ℝ) + 1)) / 12) * (-Real.log ρ)) ∧
      0 < powerProfileLocalMean d ρ ∧
      ∀ (A_l C : ℝ), 0 ≤ C → |A_l| ≤ C * (l : ℝ) →
        |A_l| / powerProfileLocalMean d ρ ≤
          (12 * C / (-Real.log ρ)) * ((l : ℝ) / (((l : ℝ) - 3) * ((l : ℝ) + 1)))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (1) Cyclotomic roots-of-unity factorization over ℂ
    intro l hl ζ hζ
    have hpoly := poly_X_pow_sub_one_eq_prod l hl ζ hζ
    have hnot0 : (0 : ℕ) ∉ Finset.Icc 1 (l - 1) := by simp
    refine ⟨?_, ?_⟩
    · intro w
      by_cases hw : w = 0
      · subst hw
        simp [zero_pow (by omega : l ≠ 0)]
      · have hev := congrArg (Polynomial.eval w⁻¹) hpoly
        simp only [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X,
          Polynomial.eval_one, Polynomial.eval_prod, Polynomial.eval_C] at hev
        have hwl_prod : (∏ _j ∈ Finset.range l, w) = w ^ l := by
          simp [Finset.prod_const, Finset.card_range]
        have hmul : w ^ l * (w⁻¹ ^ l - 1) =
            w ^ l * (∏ j ∈ Finset.range l, (w⁻¹ - ζ ^ j)) :=
          congrArg (fun z : ℂ ↦ w ^ l * z) hev
        have hlhs : w ^ l * (w⁻¹ ^ l - 1) = 1 - w ^ l := by
          rw [mul_sub, mul_one, ← mul_pow, mul_inv_cancel₀ hw, one_pow]
        have hrhs : w ^ l * (∏ j ∈ Finset.range l, (w⁻¹ - ζ ^ j)) =
            ∏ j ∈ Finset.range l, (1 - ζ ^ j * w) := by
          rw [← hwl_prod, ← Finset.prod_mul_distrib]
          refine Finset.prod_congr rfl fun j _ ↦ ?_
          rw [mul_sub, mul_inv_cancel₀ hw]
          ring
        rw [hlhs, hrhs, range_eq_insert_zero_Icc l hl, Finset.prod_insert hnot0] at hmul
        simpa [pow_zero] using hmul.symm
    · -- ∏_{j=1}^{l-1} (1 - ζ^j) = l
      rw [range_eq_insert_zero_Icc l hl, Finset.prod_insert hnot0] at hpoly
      simp only [pow_zero, Polynomial.C_1] at hpoly
      have hgeom : (Polynomial.X ^ l - 1 : ℂ[X]) =
          (Polynomial.X - 1) * ∑ k ∈ Finset.range l, (Polynomial.X : ℂ[X]) ^ k := by
        rw [mul_comm, geom_sum_mul]
      rw [hgeom] at hpoly
      have hX1_ne : (Polynomial.X - 1 : ℂ[X]) ≠ 0 :=
        Polynomial.X_sub_C_ne_zero (1 : ℂ)
      have hquot : (∑ k ∈ Finset.range l, (Polynomial.X : ℂ[X]) ^ k) =
          ∏ j ∈ Finset.Icc 1 (l - 1), (Polynomial.X - Polynomial.C (ζ ^ j)) :=
        mul_left_cancel₀ hX1_ne hpoly
      have heval_sum : ∀ m : ℕ,
          Polynomial.eval (1 : ℂ) (∑ k ∈ Finset.range m, (Polynomial.X : ℂ[X]) ^ k) =
            (m : ℂ) := by
        intro m
        induction m with
        | zero => simp
        | succ m ih =>
          rw [Finset.sum_range_succ, Polynomial.eval_add, ih,
            Polynomial.eval_pow, Polynomial.eval_X, one_pow]
          push_cast
          rfl
      have hev1 := congrArg (Polynomial.eval (1 : ℂ)) hquot
      rw [heval_sum l, Polynomial.eval_prod] at hev1
      simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at hev1
      exact hev1.symm
  · -- (2) Integer-valuation negativity above l (Lemma 3.2)
    intro l j v_q hl3 hj1 hvq
    unfold lAdicTorsionResidual
    have hl_gt1 : (1 : ℝ) < (l : ℝ) := by
      have : 1 < l := by omega
      exact_mod_cast this
    have hl_sub_pos : (0 : ℝ) < (l : ℝ) - 1 := by linarith
    have hlog_pos : 0 < Real.log (l : ℝ) := Real.log_pos hl_gt1
    have hj_real : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast hj1
    have hjv : (1 : ℝ) ≤ (j : ℝ) * v_q := one_le_mul_of_one_le_of_one_le hj_real hvq
    have hbracket_le : 1 / ((l : ℝ) - 1) - (j : ℝ) * v_q ≤
        -((l : ℝ) - 2) / ((l : ℝ) - 1) := by
      have h1 : 1 / ((l : ℝ) - 1) - 1 = -((l : ℝ) - 2) / ((l : ℝ) - 1) := by
        field_simp
        ring
      linarith
    have hres_le : Real.log (l : ℝ) * (1 / ((l : ℝ) - 1) - (j : ℝ) * v_q) ≤
        -(((l : ℝ) - 2) * Real.log (l : ℝ)) / ((l : ℝ) - 1) := by
      have hmul := mul_le_mul_of_nonneg_left hbracket_le (le_of_lt hlog_pos)
      have hrw : Real.log (l : ℝ) * (-((l : ℝ) - 2) / ((l : ℝ) - 1)) =
          -(((l : ℝ) - 2) * Real.log (l : ℝ)) / ((l : ℝ) - 1) := by ring
      linarith
    have hl_ge3 : (3 : ℝ) ≤ (l : ℝ) := by exact_mod_cast hl3
    have hnum_pos : 0 < ((l : ℝ) - 2) * Real.log (l : ℝ) := by
      apply mul_pos <;> linarith
    have hrhs_neg : -(((l : ℝ) - 2) * Real.log (l : ℝ)) / ((l : ℝ) - 1) < 0 := by
      rw [neg_div]
      exact neg_neg_of_pos (div_pos hnum_pos hl_sub_pos)
    exact ⟨hres_le, lt_of_le_of_lt hres_le hrhs_neg⟩
  · -- (3) Ramified l = 5, v_q = 1 / 8 positive-residual counterexample
    have hlog5_pos : (0 : ℝ) < Real.log 5 := Real.log_pos (by norm_num)
    have hr1 : lAdicTorsionResidual 5 1 (1 / 8) = Real.log 5 / 8 := by
      unfold lAdicTorsionResidual
      norm_num
      ring
    have hr2 : lAdicTorsionResidual 5 2 (1 / 8) = 0 := by
      unfold lAdicTorsionResidual
      norm_num
    have hsum : (∑ j ∈ Finset.Icc 1 2, lAdicTorsionResidual 5 j (1 / 8)) = Real.log 5 / 8 := by
      have hIcc : Finset.Icc (1 : ℕ) 2 = {1, 2} := by decide
      rw [hIcc, Finset.sum_pair (by decide), hr1, hr2, add_zero]
    refine ⟨by decide, by norm_num, hr1, ?_, hr2, hsum, ?_⟩
    · rw [hr1]; positivity
    · rw [hsum]; positivity
  · -- (4) Archimedean upper envelope & Pochhammer factor bounds
    intro d q hd1 hq0 hq1 l
    unfold archTorsionUpperEnvelope
    have hd_pos : (0 : ℝ) < (d : ℝ) := by
      have : 0 < d := by omega
      exact_mod_cast this
    have hl_gt1 : (1 : ℝ) < (l : ℝ) := by
      have : 1 < l := by dsimp [l]; omega
      exact_mod_cast this
    have hlogq_neg : Real.log q < 0 := Real.log_neg hq0 hq1
    have hlogl_pos : 0 < Real.log (l : ℝ) := Real.log_pos hl_gt1
    have hterm1_neg : (((d : ℝ) + 1) / 2) * Real.log q < 0 :=
      mul_neg_of_pos_of_neg (by positivity) hlogq_neg
    refine ⟨?_, ?_, fun m hm ↦ ?_⟩
    · rw [neg_div]
      linarith
    · rw [neg_div]
      have h2d_pos : (0 : ℝ) < 2 * (d : ℝ) := by positivity
      have hdiv_pos : 0 < Real.log (l : ℝ) / (2 * (d : ℝ)) := div_pos hlogl_pos h2d_pos
      linarith
    · have hqm_pos : 0 < q ^ m := pow_pos hq0 m
      have hqm_lt1 : q ^ m < 1 := pow_lt_one₀ (le_of_lt hq0) hq1 (by omega)
      exact ⟨by linarith, by linarith⟩
  · -- (5) Exact cubic sum & O(1 / l) fixed-parameter scaling law
    intro d ρ hd2 hρ0 hρ1 l
    have hcubic := cubic_sum_identity d
    have hd_ne : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hlogρ_neg : Real.log ρ < 0 := Real.log_neg hρ0 hρ1
    have hneg_log_pos : 0 < -Real.log ρ := by linarith
    have hmean1 : powerProfileLocalMean d ρ = (((d : ℝ) ^ 2 - 1) / 3) * (-Real.log ρ) := by
      unfold powerProfileLocalMean
      have hpull : (∑ j ∈ Finset.Icc 1 d, (j : ℝ) * (1 - (j : ℝ)) * Real.log ρ) =
          -(∑ j ∈ Finset.Icc 1 d, (j : ℝ) * ((j : ℝ) - 1)) * Real.log ρ := by
        rw [← Finset.sum_mul, ← Finset.sum_neg_distrib]
        congr 1
        refine Finset.sum_congr rfl fun j _ ↦ ?_
        ring
      rw [hpull]
      have hsum_val : (∑ j ∈ Finset.Icc 1 d, (j : ℝ) * ((j : ℝ) - 1)) =
          (d : ℝ) * ((d : ℝ) - 1) * ((d : ℝ) + 1) / 3 := by linarith
      rw [hsum_val]
      field_simp
      ring
    have hl_cast : (l : ℝ) = 2 * (d : ℝ) + 1 := by
      dsimp [l]
      push_cast
      ring
    have hmean2 : powerProfileLocalMean d ρ =
        (((((l : ℝ) - 3) * ((l : ℝ) + 1)) / 12) * (-Real.log ρ)) := by
      rw [hmean1, hl_cast]
      ring
    have hl2_pos : 0 < ((l : ℝ) - 3) * ((l : ℝ) + 1) := by
      have hd_ge2 : (2 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd2
      rw [hl_cast]
      nlinarith
    have hmean_pos : 0 < powerProfileLocalMean d ρ := by
      rw [hmean2]
      positivity
    refine ⟨hcubic, hmean1, hmean2, hmean_pos, ?_⟩
    intro A_l C hC hAl
    have hdiv := div_le_div_of_nonneg_right hAl (le_of_lt hmean_pos)
    have hrhs_eq : (C * (l : ℝ)) / powerProfileLocalMean d ρ =
        (12 * C / (-Real.log ρ)) * ((l : ℝ) / (((l : ℝ) - 3) * ((l : ℝ) + 1))) := by
      rw [hmean2]
      have h1 : -Real.log ρ ≠ 0 := ne_of_gt hneg_log_pos
      have h2 : ((l : ℝ) - 3) * ((l : ℝ) + 1) ≠ 0 := ne_of_gt hl2_pos
      field_simp
    linarith

-- ============================================================================
-- Theorem 4 Proof
-- ============================================================================

private noncomputable def twoDimCenterMap : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) where
  toFun f := fun i ↦ f i - (f 0 + f 1) / 2
  map_add' f g := by
    ext i
    fin_cases i <;> dsimp <;> ring
  map_smul' c f := by
    ext i
    fin_cases i <;> dsimp <;> ring

/-- **Theorem IUT-G4 (`iut_gap4_rank_one_secular_kernel_and_sign_indeterminacy`):**
1. *Rank-one secular kernel characterization (Part 1, Lemma 4.2):* Whenever `T₀(1) = 0`, `T₀` and
   `S₀` are mutual left-inverses on `H = 1⊥`, `q̂ ∈ H`, and `1 + c ⟨q̂, S₀ q̂⟩ ≠ 0`,
   `rankOnePerturb T₀ qHat c f = 0 ↔ ∃ α : ℝ, f = α • onesVec n`.
2. *Secular breakdown at `c = -1` (Part 1, §IV.C):* Explicit `n = 2` operator `T₀` with
   `T₀(1) = 0`, `T₀|_H = id`, unit vector `q̂ ∈ H` (`⟨q̂, q̂⟩ = 1`), and `c = -1` where
   `rankOnePerturb T₀ qHat (-1) qHat = 0` yet `¬ (∃ α : ℝ, qHat = α • onesVec 2)`.
3. *Kernel-to-sign non-implication (Part 1, §IV.C):* Reversing `T_J ↦ -T_J` preserves the exact
   kernel `ℝ · 1` identically while reversing quadratic-form signs from `+1 > 0` to `-1 < 0` on
   `H \ {0}`. -/
theorem iut_gap4_rank_one_secular_kernel_and_sign_indeterminacy :
    (∀ (n : ℕ), 1 ≤ n →
      ∀ (T₀ S₀ : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ)) (qHat : Fin n → ℝ) (c : ℝ),
        T₀ (onesVec n) = 0 →
        (∀ h : Fin n → ℝ, InZeroMeanSubspace h →
          InZeroMeanSubspace (T₀ h) ∧ InZeroMeanSubspace (S₀ h) ∧ S₀ (T₀ h) = h) →
        InZeroMeanSubspace qHat →
        1 + c * dotVec qHat (S₀ qHat) ≠ 0 →
        ∀ f : Fin n → ℝ,
          rankOnePerturb T₀ qHat c f = 0 ↔ ∃ α : ℝ, f = α • onesVec n) ∧
    (∃ (T₀ : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ)) (qHat : Fin 2 → ℝ),
      T₀ (onesVec 2) = 0 ∧
      (∀ h : Fin 2 → ℝ, InZeroMeanSubspace h → T₀ h = h) ∧
      InZeroMeanSubspace qHat ∧
      dotVec qHat qHat = 1 ∧
      rankOnePerturb T₀ qHat (-1) qHat = 0 ∧
      ¬ (∃ α : ℝ, qHat = α • onesVec 2) ∧
      (∀ f : Fin 2 → ℝ,
        (T₀ f = 0 ↔ ∃ α : ℝ, f = α • onesVec 2) ∧
        ((-T₀) f = 0 ↔ ∃ α : ℝ, f = α • onesVec 2)) ∧
      dotVec qHat (T₀ qHat) = 1 ∧
      dotVec qHat ((-T₀) qHat) = -1) := by
  refine ⟨?_, ?_⟩
  · -- (1) Rank-one secular kernel characterization (Lemma 4.2)
    intro n hn T₀ S₀ qHat c hT1 hTS hqH hsec f
    have h_dot_comm : ∀ u v : Fin n → ℝ, dotVec u v = dotVec v u := by
      intro u v
      unfold dotVec
      refine Finset.sum_congr rfl fun i _ ↦ mul_comm (u i) (v i)
    have hq1 : dotVec qHat (onesVec n) = 0 := by
      rw [h_dot_comm]
      exact hqH
    constructor
    · intro hker
      let α : ℝ := uniformMean f
      let h : Fin n → ℝ := centerProfile f
      have hf_split : f = α • onesVec n + h := by
        ext i
        dsimp [α, h, centerProfile, onesVec]
        ring
      have hh_H : InZeroMeanSubspace h := by
        unfold InZeroMeanSubspace dotVec onesVec
        dsimp [h]
        have hc := uniformMean_centerProfile_eq_zero hn f
        unfold uniformMean at hc
        have hn_ne : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        have hsum0 : (∑ i : Fin n, centerProfile f i) = 0 :=
          (div_eq_zero_iff.mp hc).resolve_right hn_ne
        simpa using hsum0
      have hT_f : T₀ f = T₀ h := by
        rw [hf_split, map_add, map_smul, hT1, smul_zero, zero_add]
      have hdot_f : dotVec qHat f = dotVec qHat h := by
        unfold dotVec at hq1 ⊢
        have : (∑ i : Fin n, qHat i * f i) =
            α * (∑ i : Fin n, qHat i * (onesVec n) i) + ∑ i : Fin n, qHat i * h i := by
          rw [Finset.mul_sum, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun i _ ↦ ?_
          have hfi : f i = α * (onesVec n) i + h i := by
            have := congrFun hf_split i
            simpa using this
          rw [hfi]
          ring
        rw [this, hq1, mul_zero, zero_add]
      unfold rankOnePerturb at hker
      rw [hT_f, hdot_f] at hker
      have hTh_eq : T₀ h = (-(c * dotVec qHat h)) • qHat := by
        ext i
        have hi := congrFun hker i
        dsimp at hi ⊢
        linarith
      have hS_Th := (hTS h hh_H).2.2
      let μ : ℝ := -(c * dotVec qHat h)
      have hh_eq : h = μ • S₀ qHat := by
        calc
          h = S₀ (T₀ h) := hS_Th.symm
          _ = S₀ (μ • qHat) := by rw [hTh_eq]
          _ = μ • S₀ qHat := map_smul S₀ μ qHat
      have hdot_smul : ∀ (r : ℝ) (v : Fin n → ℝ), dotVec qHat (r • v) = r * dotVec qHat v := by
        intro r v
        unfold dotVec
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        simp only [Pi.smul_apply, smul_eq_mul]
        ring
      have hdot_hh : dotVec qHat h = μ * dotVec qHat (S₀ qHat) := by
        calc
          dotVec qHat h = dotVec qHat (μ • S₀ qHat) := by rw [hh_eq]
          _ = μ * dotVec qHat (S₀ qHat) := hdot_smul μ (S₀ qHat)
      have hsecular_prod : (1 + c * dotVec qHat (S₀ qHat)) * dotVec qHat h = 0 := by
        dsimp [μ] at hdot_hh
        linarith
      have hdot0 : dotVec qHat h = 0 :=
        (mul_eq_zero.mp hsecular_prod).resolve_left hsec
      have hμ0 : μ = 0 := by
        dsimp [μ]
        rw [hdot0]
        ring
      have hh0 : h = 0 := by
        rw [hh_eq, hμ0, zero_smul]
      refine ⟨α, ?_⟩
      rw [hf_split, hh0, add_zero]
    · rintro ⟨α, rfl⟩
      unfold rankOnePerturb
      rw [map_smul, hT1, smul_zero, zero_add]
      have hdot_α : dotVec qHat (α • onesVec n) = α * dotVec qHat (onesVec n) := by
        unfold dotVec
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        dsimp
        ring
      rw [hdot_α, hq1, mul_zero, mul_zero, zero_smul]
  · -- (2 & 3) Explicit n = 2 secular breakdown at c = -1 & kernel-to-sign non-implication
    let s2 : ℝ := Real.sqrt 2
    have hs2_sq : s2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have hs2_pos : 0 < s2 := Real.sqrt_pos.mpr (by norm_num)
    have hs2_ne : s2 ≠ 0 := ne_of_gt hs2_pos
    let qHat : Fin 2 → ℝ := ![1 / s2, -(1 / s2)]
    refine ⟨twoDimCenterMap, qHat, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- T₀(1) = 0
      ext i
      fin_cases i <;> simp [twoDimCenterMap, onesVec]
    · -- ∀ h ∈ H, T₀ h = h
      intro h hh
      unfold InZeroMeanSubspace dotVec onesVec at hh
      rw [Fin.sum_univ_two] at hh
      simp only [one_mul] at hh
      ext i
      fin_cases i <;> dsimp [twoDimCenterMap] <;> linarith
    · -- qHat ∈ H
      unfold InZeroMeanSubspace dotVec onesVec
      rw [Fin.sum_univ_two]
      simp [qHat]
    · -- ⟨qHat, qHat⟩ = 1
      unfold dotVec
      rw [Fin.sum_univ_two]
      dsimp [qHat]
      field_simp [hs2_ne]
      linarith [hs2_sq]
    · -- rankOnePerturb T₀ qHat (-1) qHat = 0
      have hdot1 : dotVec qHat qHat = 1 := by
        unfold dotVec
        rw [Fin.sum_univ_two]
        dsimp [qHat]
        field_simp [hs2_ne]
        linarith [hs2_sq]
      unfold rankOnePerturb
      rw [hdot1]
      ext i
      fin_cases i <;> dsimp [twoDimCenterMap, qHat] <;> ring
    · -- qHat ∉ ℝ · 1
      rintro ⟨α, hα⟩
      have h0 := congrFun hα 0
      have h1 := congrFun hα 1
      dsimp [qHat, onesVec] at h0 h1
      have hinv_pos : 0 < 1 / s2 := div_pos one_pos hs2_pos
      linarith
    · -- ker(T₀) = ker(-T₀) = ℝ · 1
      intro f
      have hker_T0 : twoDimCenterMap f = 0 ↔ ∃ α : ℝ, f = α • onesVec 2 := by
        constructor
        · intro hf0
          have h0 := congrFun hf0 0
          dsimp [twoDimCenterMap] at h0
          refine ⟨f 0, ?_⟩
          ext i
          fin_cases i <;> dsimp [onesVec] <;> linarith
        · rintro ⟨α, rfl⟩
          ext i
          fin_cases i <;> dsimp [twoDimCenterMap, onesVec] <;> ring
      refine ⟨hker_T0, ?_⟩
      rw [LinearMap.neg_apply, neg_eq_zero]
      exact hker_T0
    · -- ⟨qHat, T₀ qHat⟩ = 1
      unfold dotVec
      rw [Fin.sum_univ_two]
      dsimp [twoDimCenterMap, qHat]
      field_simp [hs2_ne]
      linarith [hs2_sq]
    · -- ⟨qHat, (-T₀) qHat⟩ = -1
      unfold dotVec
      rw [Fin.sum_univ_two]
      dsimp [twoDimCenterMap, qHat]
      field_simp [hs2_ne]
      linarith [hs2_sq]

end ResearchProofs.Projects.IutGapSeries
