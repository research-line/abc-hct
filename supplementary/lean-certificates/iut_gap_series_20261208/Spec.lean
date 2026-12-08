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
# Machine-Checked Obstructions to the `IUTchIII`, Corollary 3.12 Numerical Bridge (`Spec.lean`)

Frozen formal specification for Pipeline 6 (`.LEAN`, `leanprover/lean4:v4.36.0`, Mathlib `fc4f59e5`)
formalizing the four structural and analytic core theorems of the *abc Gap Series*
(Part 1 `v6.4`, Concept DOI `10.5281/zenodo.19960781`; Part 2, `10.5281/zenodo.21960476`;
Part 3, `10.5281/zenodo.21925803`; Part 6, `10.5281/zenodo.21952486`; Tool Supplement S,
`10.5281/zenodo.21924253`):

1. `iut_gap1_multiradial_gauge_unprovability_and_invariant_mean`:
   - Unique normalized linear functional `uniformMean` on `Fin d → ℝ` invariant under any
     transitive permutation family `G` (covering `𝔽_lˣ` on `X = 𝔽_lˣ / {±1}`, Part 1, Prop. 4.1);
   - Centering annihilation `uniformMean (centerProfile u) = 0` paired with raw-residual
     non-invariance `(B + uniformMean u) - (B + uniformMean (centerProfile u)) = uniformMean u`
     (Part 1, Section II.B) and weighted-residual non-descent `r j - r (l - j) = (2j - l) log q ≠ 0`
     under conjugate theta-norm symmetry (Part 1, Equation (4.2));
   - Sufficiency of the finite-dimensional radial gauge inequality `MetricGaugeCoupling`
     (a linear-algebraic model abstraction motivated by the readout-compatibility and
     order-transfer Obligations 6–7 of Part 3 `v0.3`), together with an explicit non-vacuous
     coupled realization (`hullReadout < 0`), contrasted against an explicit coupled
     orientation-preserving multiradial transport countermodel family (`theater1 = containerEquiv theater0`,
     both theaters strictly negative radial means, quotient identity on `1⊥`) achieving arbitrarily
     large positive `hullReadout = M > 0` (`¬ ∀ P : QualitativeCor312Package d, P.hullReadout ≤ 0`).

2. `iut_gap2_product_formula_weight_rigidity_rat_and_abstract`:
   - Concrete standard product formula on prime generators `(p : ℚ)`, finite prime-power products,
     and arbitrary nonzero rationals `x ∈ ℚˣ` using Mathlib's `padicValRat` and `Real.log`;
   - Exact All-Place Product-Formula Weight Rigidity equivalence over `ℚˣ`: `(wArch, wPadic)`
     satisfies `IsProductFormulaWeightOnQ wArch wPadic` if and only if `wPadic p = wArch` for
     every prime `p` (Part 6 & Tool Supplement S; Paper A, Remark 7.3 / Obstruction Class IV);
   - Abstract Artin–Whaples place-separation rigidity forcing 1-dimensional constant weights
     `wPlace v = wPlace v₀` across arbitrary place systems with two-place separating elements.

3. `iut_gap3_part1_theta_torsion_l5_counterexample_and_scaling`:
   - Exact cyclotomic roots-of-unity factorization over `ℂ` (`(1 - w) ∏_{j=1}^{l-1} (1 - ζ^j w) = 1 - w^l`
     and `∏_{j=1}^{l-1} (1 - ζ^j) = l`) underlying the Jacobi torsion product (Part 1, Theorem 3.3);
   - Unconditional integer-valuation negativity `r_j^v < 0` for `v_q ≥ 1` above `l ≥ 3` (Part 1,
     Lemma 3.2), paired with the explicit `l = 5, v_q = 1 / 8` ramified fractional-valuation
     counterexample yielding `r_1^v = log 5 / 8 > 0`, `r_2^v = 0`, and positive local sum
     `r_1^v + r_2^v = log 5 / 8 > 0` (Part 1 `v6.4`, Remark 3.8);
   - Strictly negative archimedean torsion-normalized upper envelope `< -log l / (2d) < 0` and
     strict `(0, 1)` factor bounds for `1 - q^m` on `q ∈ (0, 1)` (Part 1, Lemma 3.5);
   - Exact cubic sum `∑_{j=1}^d j(j - 1) = d(d - 1)(d + 1) / 3` and fixed-parameter quadratic
     local scaling `(((l - 3)(l + 1)) / 12) |log ρ|` dominating `O(l)` archimedean profiles at rate
     `O(1 / l)` (Part 1, Proposition 6.2).

4. `iut_gap4_rank_one_secular_kernel_and_sign_indeterminacy`:
   - Exact rank-one secular kernel characterization `ker(T₀ + c |q̂⟩⟨q̂|) = ℝ · 1` whenever
     `1 + c ⟨q̂, S₀ q̂⟩ ≠ 0` (Part 1, Lemma 4.2);
   - Explicit secular breakdown witness at `c = -1`, `‖q̂‖ = 1` where `q̂ ∈ ker T_J \ ℝ · 1`
     (Part 1, Section IV.C);
   - Kernel-to-sign non-implication: `T_J` and `-T_J` share the exact same 1-dimensional kernel
     `ℝ · 1` while flipping quadratic-form signs on `1⊥ \ {0}`.
-/

-- ============================================================================
-- Definitions for Theorem 1: Multiradial Gauge Unprovability & Invariant Mean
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

-- ============================================================================
-- Definitions for Theorem 2: All-Place Product-Formula Weight Rigidity
-- ============================================================================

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

-- ============================================================================
-- Definitions for Theorem 3: Theta Torsion Product, l = 5 Counterexample & Scaling
-- ============================================================================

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

-- ============================================================================
-- Definitions for Theorem 4: Rank-One Secular Kernel & Sign Indeterminacy
-- ============================================================================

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
-- Theorem 1: Multiradial Gauge Unprovability & Invariant Mean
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
  sorry

-- ============================================================================
-- Theorem 2: All-Place Product-Formula Weight Rigidity (ℚˣ & Abstract)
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
  sorry

-- ============================================================================
-- Theorem 3: Cyclotomic Theta Product, l = 5 Counterexample & O(1/l) Scaling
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
  sorry

-- ============================================================================
-- Theorem 4: Rank-One Secular Kernel, Secular Breakdown & Sign Indeterminacy
-- ============================================================================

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
  sorry

end ResearchProofs.Projects.IutGapSeries
