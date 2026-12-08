import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Ring.Parity
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Int.ModEq
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ResearchProofs.Projects.NoGoCores

/-!
# Formal Specifications for Open Stage-1 No-Go Cores (`Projects.NoGoCores.Spec`)

Frozen specification contract for Pipeline 6 (`.RESEARCH/.LEAN`) covering the two remaining open
algebraic cores from
`.LAB/.HCT/abc/_proof-notes/abc_dezember_konsolidierung_g4_2026-12-07/STUFENPRUEFUNG_K1_K3_K2_STAGE1_2026-12-07.md`
(and refined scope contract `Satz K2-1*` in `LEAN_BLUEPRINT_NOGO_CORES_2026-12-08.md`):

1. `k1_frey_mod3_trace_zero_and_twotorsion_mod4` (`Satz K1-1` — Universal Frey Small-Trace Law for
   `P + 16 = Q`):
   - Mod-4 sign `freySign4 P = ε₄(P)`, mod-8 sign `freySign8 P = ε₈(P)`, minimal Weierstrass
     `x²`-coefficient `freyC2 P = (ε₄(P)(P - 16) - 1) / 4`, true affine `𝔽_t`-point set
     `freyModAffinePts P t` of `E_{P,P+16} : y² + x y = x³ + c₂(P) x² - P x` over `ZMod t`,
     projective point count `freyProjCard P t = #E_{P,P+16}(𝔽_t)`, and true Frobenius trace
     `freyTrace P t = t + 1 - #E_{P,P+16}(𝔽_t)`;
   - Automatic coprimality `IsCoprime P (P + 16)` for odd `P`, exact division-free integrality
     `4 * freyC2 P = freySign4 P * (P - 16) - 1`, and odd minimal discriminant identity
     `(1 + 4 * freyC2 P) ^ 2 * P ^ 2 + 64 * P ^ 3 = P ^ 2 * (P + 16) ^ 2`;
   - Place `t = 2`: `freyTrace P 2 = freySign8 P` and `3 - freyTrace P 2 ∈ {2, 4}`;
   - Place `t = 3`: for `3 ∤ P(P + 16)`, `P % 3 = 1`, `(P + 16) % 3 = 2`, `#E_{P,P+16}(𝔽₃) = 4`
     matching `Y² = X³ - X`, and `freyTrace P 3 = 0`;
   - Odd good auxiliary primes `t ≥ 3` (`Nat.Prime t`, `t ≠ 2`, `t ∤ P`, `t ∤ (P + 16)`): `3`
     nontrivial affine `2`-torsion points (`2 y + x = 0`), unconditional `(4 : ℤ) ∣ freyProjCard P t`
     and `freyTrace P t ≡ t + 1 [ZMOD 4]`, plus concrete trace sets at `t ∈ {5, 7, 11, 13}`.

2. `k2_kummer_galois_schur_orthogonality` (`Satz K2-1*` / `NG-M13` — Fermat–Belyi Kummer–Galois–Schur
   Orthogonality and Bombieri–Mumford–Vojta Product-Divisor Sign Barrier):
   - Separates the **geometric** `(ZMod n × ZMod n)`-Fermat action `α_geom` (annihilating all three
     `ℙ¹`-fiber sums `H_Y`, `H_X`, and diagonal `H_Z` without fixing `x₁`) from the **arithmetic**
     Galois action `γ_gal` of `G₂ ≅ Gal(K₁ K₂ / K₁)` (`B`-invariant, fixing `x₁`, agreeing with
     `α_geom` on `x₂`);
   - Enforces `0 < B x₁ x₁` and `0 < B x₂ x₂` (`0 < √(B x₁ x₁) * √(B x₂ x₂)`) in all cosine and
     product-divisor statements;
   - Uses the exact Bombieri–Mumford–Vojta Theta normalization (`j* Θ ~ g [P₀]` and Poincaré
     pullback `(m* Θ - p₁* Θ - p₂* Θ)|_{C×C} ~ -Δ_norm`, hence `h_{f_i}(x_i) = B(x_i, x_i) / g` and
     `h_{Δ_norm}(x₁, x₂) = -2 B(x₁, x₂)` with `Δ_norm² = -2 g`): for `D = a f₁ + b f₂ + d Δ_norm`
     with `a = g / B(x₁, x₁)`, `b = g / B(x₂, x₂)`, and
     `d = (1 - η) * √(a * b / g) = (1 - η) * √g / (√(B(x₁, x₁)) * √(B(x₂, x₂)))`, both self-intersection
     `D² = 2 a b - 2 g d² = (2 g² / (B(x₁,x₁) B(x₂,x₂))) η (2 - η) > 0` (for `0 < η < 2`) and exact
     height identity `vojtaProductDivisorHeight B g a b d x₁ x₂ =
     vojtaNormalizedHeight g η (pairingCosine B x₁ x₂)` hold identically (giving `2 - 2 √g < 0` on
     the same ray `x₂ = x₁`, `η = 0`, `g ≥ 3`, and `+2 > 0` when `B x₁ x₂ = 0`);
   - Proves `∑ g ∈ G₂, γ_gal g x₂ = 0` and `h_D = +2 > 0` for `n ≥ 4` under `G₂ ∈ {⊤} ∪ {≥ H_Y, H_X, H_Z}`
     and unconditionally for all prime exponents `p ≥ 5` via Kummer annihilator classification.
-/

/-- Mod-4 sign `ε₄(P) ∈ {+1, -1}` in the minimal Weierstrass equation of the distance-16 Frey curve
`E_{P, P+16}` (`STUFENPRUEFUNG_K1_K3_K2_STAGE1_2026-12-07.md` §1 Satz K1-1). -/
def freySign4 (P : ℤ) : ℤ :=
  if P % 4 = 1 then 1 else -1

/-- Mod-8 sign `ε₈(P) ∈ {-1, +1}` giving the `t = 2` Frobenius trace `a₂(E_{P,P+16})` for odd `P`:
`-1` when `P ≡ ±1 (mod 8)` (`P % 8 ∈ {1, 7}`) and `+1` when `P ≡ ±3 (mod 8)` (`P % 8 ∈ {3, 5}`)
(`Satz K1-1 (1)`). -/
def freySign8 (P : ℤ) : ℤ :=
  if P % 8 = 1 ∨ P % 8 = 7 then -1 else 1

/-- Minimal Weierstrass `x²`-coefficient `c₂(P) = (ε₄(P)(P - 16) - 1) / 4` of
`E_{P, P+16} : y² + x y = x³ + c₂(P) x² - P x` (`Satz K1-1`). -/
def freyC2 (P : ℤ) : ℤ :=
  (freySign4 P * (P - 16) - 1) / 4

/-- Affine `𝔽_t`-points (`ZMod t × ZMod t`) on the mod-`t` reduction of the minimal Frey Weierstrass
equation `y² + x y = x³ + c₂(P) x² - P x` (`Satz K1-1`). -/
def freyModAffinePts (P : ℤ) (t : ℕ) [NeZero t] : Finset (ZMod t × ZMod t) :=
  Finset.univ.filter (fun p : ZMod t × ZMod t =>
    p.2 ^ 2 + p.1 * p.2 = p.1 ^ 3 + (freyC2 P : ZMod t) * p.1 ^ 2 - (P : ZMod t) * p.1)

/-- Projective `𝔽_t`-point count `#E_{P,P+16}(𝔽_t) = #E_aff(𝔽_t) + 1` (including `𝒪`). -/
def freyProjCard (P : ℤ) (t : ℕ) [NeZero t] : ℤ :=
  ((freyModAffinePts P t).card : ℤ) + 1

/-- Frobenius trace `a_t(E_{P,P+16}) = t + 1 - #E_{P,P+16}(𝔽_t)` of the minimal Frey Weierstrass
model at a prime `t` (`Satz K1-1`). -/
def freyTrace (P : ℤ) (t : ℕ) [NeZero t] : ℤ :=
  (t : ℤ) + 1 - freyProjCard P t

/-- Affine `𝔽₃`-points (`ZMod 3 × ZMod 3`) on the supersingular completed-square normal form
`Y² = X³ - X` (`Satz K1-1 (2)`). -/
def supersingularMod3AffinePts : Finset (ZMod 3 × ZMod 3) :=
  Finset.univ.filter (fun p : ZMod 3 × ZMod 3 => p.2 ^ 2 = p.1 ^ 3 - p.1)

/-- Genus `g(C_n) = (n - 1)(n - 2) / 2` of the Fermat curve `C_n : X^n + Y^n = Z^n`
(`STUFENPRUEFUNG_K1_K3_K2_STAGE1_2026-12-07.md` §3 Satz K2-1). -/
def fermatGenus (n : ℕ) : ℕ :=
  (n - 1) * (n - 2) / 2

/-- Cosine `cos θ(x₁, x₂) = ⟨x₁, x₂⟩ / (‖x₁‖ · ‖x₂‖)` associated with a symmetric bilinear pairing
`B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ` on non-degenerate vectors `0 < B x₁ x₁`, `0 < B x₂ x₂` (`Satz K2-1 (2)`). -/
noncomputable def pairingCosine {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (x₁ x₂ : V) : ℝ :=
  B x₁ x₂ / (Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂))

/-- Self-intersection number `D² = 2 a b - 2 g d²` of Vojta's product divisor
`D = a f₁ + b f₂ + d Δ_norm` on `C × C` of genus `g` (`f_i² = f_i · Δ_norm = 0`, `f₁ · f₂ = 1`,
`Δ_norm² = -2 g`; `Satz K2-1 (3)`). -/
def vojtaDivisorSelfIntersection (g a b d : ℝ) : ℝ :=
  2 * a * b - 2 * g * d ^ 2

/-- Bombieri–Mumford–Vojta Néron–Tate height
`h_D(x₁, x₂) = a (⟨x₁, x₁⟩_Θ / g) + b (⟨x₂, x₂⟩_Θ / g) - 2 d ⟨x₁, x₂⟩_Θ`
of Vojta's product divisor `D = a f₁ + b f₂ + d Δ_norm` on `C × C` under the canonical Theta
normalization `j* Θ ~ g [P₀]` (`h_{f_i}(x_i) = ⟨x_i, x_i⟩_Θ / g`) and Poincaré identity
`h_{Δ_norm}(x₁, x₂) = -2 ⟨x₁, x₂⟩_Θ` (`Satz K2-1 (3)`). -/
noncomputable def vojtaProductDivisorHeight {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (g a b d : ℝ) (x₁ x₂ : V) : ℝ :=
  a * (B x₁ x₁ / g) + b * (B x₂ x₂ / g) - 2 * d * B x₁ x₂

/-- Scalar cosine representation `2 * (1 - (1 - η) * √g * cos θ)` of Vojta's normalized
product-divisor height on `C_n × C_n` (`Satz K2-1 (3)`). -/
noncomputable def vojtaNormalizedHeight (g η cosTheta : ℝ) : ℝ :=
  2 * (1 - (1 - η) * Real.sqrt g * cosTheta)

/-- Complete formalization of the Universal Frey Small-Trace Law for `P + 16 = Q` (`Satz K1-1`). -/
theorem k1_frey_mod3_trace_zero_and_twotorsion_mod4 :
    (∃ P₁ P₃ P₅ P₇ : ℤ,
      Odd P₁ ∧ P₁ % 8 = 1 ∧ ¬ ((3 : ℤ) ∣ P₁) ∧ ¬ ((3 : ℤ) ∣ (P₁ + 16)) ∧
      Odd P₃ ∧ P₃ % 8 = 3 ∧ ¬ ((3 : ℤ) ∣ P₃) ∧ ¬ ((3 : ℤ) ∣ (P₃ + 16)) ∧
      Odd P₅ ∧ P₅ % 8 = 5 ∧ ¬ ((3 : ℤ) ∣ P₅) ∧ ¬ ((3 : ℤ) ∣ (P₅ + 16)) ∧
      Odd P₇ ∧ P₇ % 8 = 7 ∧ ¬ ((3 : ℤ) ∣ P₇) ∧ ¬ ((3 : ℤ) ∣ (P₇ + 16))) ∧
    (∀ P : ℤ, Odd P →
      IsCoprime P (P + 16) ∧
      4 * freyC2 P = freySign4 P * (P - 16) - 1 ∧
      (1 + 4 * freyC2 P) ^ 2 * P ^ 2 + 64 * P ^ 3 = P ^ 2 * (P + 16) ^ 2 ∧
      Odd (P ^ 2 * (P + 16) ^ 2) ∧
      freyTrace P 2 = freySign8 P ∧
      ((P % 8 = 1 ∨ P % 8 = 7) → freyProjCard P 2 = 4 ∧ freyTrace P 2 = -1) ∧
      ((P % 8 = 3 ∨ P % 8 = 5) → freyProjCard P 2 = 2 ∧ freyTrace P 2 = 1) ∧
      (3 - freyTrace P 2 = 2 ∨ 3 - freyTrace P 2 = 4)) ∧
    (∀ P : ℤ, Odd P → ¬ ((3 : ℤ) ∣ P) → ¬ ((3 : ℤ) ∣ (P + 16)) →
      P % 3 = 1 ∧
      (P + 16) % 3 = 2 ∧
      (P : ZMod 3) = 1 ∧
      ((P + 16 : ℤ) : ZMod 3) = -1 ∧
      (freyC2 P : ZMod 3) = -1 ∧
      (freyModAffinePts P 3).card = 3 ∧
      supersingularMod3AffinePts.card = 3 ∧
      freyProjCard P 3 = 4 ∧
      freyTrace P 3 = 0 ∧
      (3 : ℤ) + 1 - ((supersingularMod3AffinePts.card : ℤ) + 1) = 0) ∧
    (∀ (t : ℕ) [Fact (Nat.Prime t)], t ≠ 2 →
      ∀ P : ℤ, Odd P → ¬ ((t : ℤ) ∣ P) → ¬ ((t : ℤ) ∣ (P + 16)) →
        letI : NeZero t := ⟨(Fact.out : Nat.Prime t).ne_zero⟩
        ((freyModAffinePts P t).filter (fun q => 2 * q.2 + q.1 = 0)).card = 3 ∧
        (4 : ℤ) ∣ freyProjCard P t ∧
        freyTrace P t ≡ (t : ℤ) + 1 [ZMOD 4] ∧
        (4 : ℤ) ∣ ((t : ℤ) + 1 - freyTrace P t)) ∧
    (∀ P : ℤ, Odd P →
      (¬ ((5 : ℤ) ∣ P) → ¬ ((5 : ℤ) ∣ (P + 16)) →
        (freyTrace P 5 = -2 ∨ freyTrace P 5 = 2)) ∧
      (¬ ((7 : ℤ) ∣ P) → ¬ ((7 : ℤ) ∣ (P + 16)) →
        (freyTrace P 7 = -4 ∨ freyTrace P 7 = 0 ∨ freyTrace P 7 = 4)) ∧
      (¬ ((11 : ℤ) ∣ P) → ¬ ((11 : ℤ) ∣ (P + 16)) →
        (freyTrace P 11 = -4 ∨ freyTrace P 11 = 0 ∨ freyTrace P 11 = 4)) ∧
      (¬ ((13 : ℤ) ∣ P) → ¬ ((13 : ℤ) ∣ (P + 16)) →
        (freyTrace P 13 = -6 ∨ freyTrace P 13 = -2 ∨
         freyTrace P 13 = 2 ∨ freyTrace P 13 = 6))) := by
  sorry

/-- Exact Fermat–Kummer–Galois–Schur orthogonality, prime-exponent Kummer subgroup classification,
and Bombieri–Mumford–Vojta product-divisor sign barrier (`Satz K2-1*` / `NG-M13`). -/
theorem k2_kummer_galois_schur_orthogonality :
    (∃ (B₀ : ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ℝ)
       (α_geom₀ γ_gal₀ : ZMod 4 × ZMod 4 → (((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ((ℝ × ℝ) × (ℝ × ℝ))))
       (H_Y H_Z : AddSubgroup (ZMod 4 × ZMod 4))
       (x₁ x₂ : (ℝ × ℝ) × (ℝ × ℝ)),
      (∀ u v, B₀ u v = B₀ v u) ∧
      B₀ x₁ x₁ = 1 ∧ B₀ x₂ x₂ = 1 ∧
      α_geom₀ 0 = LinearMap.id ∧
      (∀ p q, α_geom₀ (p + q) = (α_geom₀ p).comp (α_geom₀ q)) ∧
      (∑ p : ZMod 4 × ZMod 4, α_geom₀ p x₁) = 0 ∧
      (∀ j : ZMod 4, (∑ k : ZMod 4, α_geom₀ (j, k) x₂) = 0) ∧
      (∀ k : ZMod 4, (∑ j : ZMod 4, α_geom₀ (j, k) x₂) = 0) ∧
      (∀ j : ZMod 4, (∑ m : ZMod 4, α_geom₀ (j + m, m) x₂) = 0) ∧
      (∀ p u v, B₀ (γ_gal₀ p u) (γ_gal₀ p v) = B₀ u v) ∧
      (∀ p : ZMod 4 × ZMod 4, γ_gal₀ p x₁ = x₁) ∧
      (∀ p : ZMod 4 × ZMod 4, γ_gal₀ p x₂ = α_geom₀ p x₂) ∧
      (∀ k : ZMod 4, ((0 : ZMod 4), k) ∈ H_Y) ∧ H_Y ≠ ⊤ ∧
      (∀ m : ZMod 4, (m, m) ∈ H_Z) ∧ H_Z ≠ ⊤) ∧
    (∀ {V : Type*} [AddCommGroup V] [Module ℝ V]
       (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ),
      (∀ u v : V, B u v = B v u) →
      ((∀ (σ : V →ₗ[ℝ] V), (∀ u v : V, B (σ u) (σ v) = B u v) →
        (∀ x₁ x₂ : V, σ x₁ = x₁ → σ x₂ = -x₂ → B x₁ x₂ = 0) ∧
        (∀ (x₁ x₂ : V) (μ₁ μ₂ : ℝ),
          σ x₁ = μ₁ • x₁ → σ x₂ = μ₂ • x₂ → μ₁ * μ₂ ≠ 1 → B x₁ x₂ = 0)) ∧
       (∀ {ι : Type} (I : Finset ι) (τ : ι → (V →ₗ[ℝ] V)) (x₁ x₂ : V),
        I.Nonempty →
        (∀ i ∈ I, ∀ u v : V, B (τ i u) (τ i v) = B u v) →
        (∀ i ∈ I, τ i x₁ = x₁) →
        (∑ i ∈ I, τ i x₂) = 0 →
        B x₁ x₂ = 0) ∧
       (∀ (x₁ x₂ : V) (g η : ℝ),
        0 < B x₁ x₁ → 0 < B x₂ x₂ → 0 < g →
        let a : ℝ := g / B x₁ x₁
        let b : ℝ := g / B x₂ x₂
        let d : ℝ := (1 - η) * Real.sqrt g / (Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂))
        0 < Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂) ∧
        (0 < η → η < 2 → 0 < vojtaDivisorSelfIntersection g a b d) ∧
        vojtaProductDivisorHeight B g a b d x₁ x₂ =
          vojtaNormalizedHeight g η (pairingCosine B x₁ x₂) ∧
        (B x₁ x₂ = 0 →
          pairingCosine B x₁ x₂ = 0 ∧
          pairingCosine B x₁ x₂ < 1 / Real.sqrt g ∧
          vojtaProductDivisorHeight B g a b d x₁ x₂ = 2 ∧
          0 < vojtaProductDivisorHeight B g a b d x₁ x₂) ∧
        (x₂ = x₁ → η = 0 → 3 ≤ g →
          pairingCosine B x₁ x₂ = 1 ∧
          vojtaProductDivisorHeight B g a b d x₁ x₂ < 0) ∧
        (B x₁ x₁ = 1 → B x₂ x₂ = 1 → B x₁ x₂ = 0 →
          B (x₁ - x₂) (x₁ - x₂) = 2 ∧ (0 : ℝ) < B (x₁ - x₂) (x₁ - x₂))) ∧
       (∀ (n : ℕ) [NeZero n], 4 ≤ n →
        2 * fermatGenus n = (n - 1) * (n - 2) ∧
        3 ≤ fermatGenus n ∧
        (0 : ℝ) < (fermatGenus n : ℝ) ∧
        ∀ (α_geom γ_gal : ZMod n × ZMod n → (V →ₗ[ℝ] V))
          (G₂ : AddSubgroup (ZMod n × ZMod n))
          [DecidablePred (· ∈ G₂)]
          (x₁ x₂ : V),
          0 < B x₁ x₁ → 0 < B x₂ x₂ →
          α_geom 0 = LinearMap.id →
          (∀ p q : ZMod n × ZMod n, α_geom (p + q) = (α_geom p).comp (α_geom q)) →
          (∀ j : ZMod n, (∑ k : ZMod n, α_geom (j, k) x₂) = 0) →
          (∀ k : ZMod n, (∑ j : ZMod n, α_geom (j, k) x₂) = 0) →
          (∀ j : ZMod n, (∑ m : ZMod n, α_geom (j + m, m) x₂) = 0) →
          (∀ g : ZMod n × ZMod n, g ∈ G₂ → ∀ u v : V, B (γ_gal g u) (γ_gal g v) = B u v) →
          (∀ g : ZMod n × ZMod n, g ∈ G₂ → γ_gal g x₁ = x₁) →
          (∀ g : ZMod n × ZMod n, g ∈ G₂ → γ_gal g x₂ = α_geom g x₂) →
          (G₂ = ⊤ ∨ (∀ k : ZMod n, ((0 : ZMod n), k) ∈ G₂) ∨
            (∀ j : ZMod n, (j, (0 : ZMod n)) ∈ G₂) ∨
            (∀ m : ZMod n, (m, m) ∈ G₂)) →
          (∑ p : ZMod n × ZMod n, α_geom p x₂) = 0 ∧
          (∑ g ∈ (Finset.univ : Finset (ZMod n × ZMod n)).filter (fun p => p ∈ G₂),
            γ_gal g x₂) = 0 ∧
          B x₁ x₂ = 0 ∧
          0 < Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂) ∧
          pairingCosine B x₁ x₂ = 0 ∧
          pairingCosine B x₁ x₂ < 1 / Real.sqrt (fermatGenus n : ℝ) ∧
          ∀ η : ℝ,
            let a : ℝ := (fermatGenus n : ℝ) / B x₁ x₁
            let b : ℝ := (fermatGenus n : ℝ) / B x₂ x₂
            let d : ℝ := (1 - η) * Real.sqrt (fermatGenus n : ℝ) /
              (Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂))
            (0 < η → η < 2 → 0 < vojtaDivisorSelfIntersection (fermatGenus n : ℝ) a b d) ∧
            vojtaProductDivisorHeight B (fermatGenus n : ℝ) a b d x₁ x₂ = 2 ∧
            0 < vojtaProductDivisorHeight B (fermatGenus n : ℝ) a b d x₁ x₂))) ∧
    ((∃ (va vb vc : Fin 2 → ZMod 5),
        (∀ i, (va i = 0 ∧ vb i = 0) ∨ (va i = 0 ∧ vc i = 0) ∨ (vb i = 0 ∧ vc i = 0)) ∧
        (∃ i, va i ≠ 0 ∨ vb i ≠ 0 ∨ vc i ≠ 0)) ∧
     ∀ (p : ℕ) [Fact (Nat.Prime p)], 5 ≤ p →
      ∀ {ι : Type} (va vb vc : ι → ZMod p) (G₂ : AddSubgroup (ZMod p × ZMod p)),
        (∀ i, (va i = 0 ∧ vb i = 0) ∨ (va i = 0 ∧ vc i = 0) ∨ (vb i = 0 ∧ vc i = 0)) →
        (∃ i, va i ≠ 0 ∨ vb i ≠ 0 ∨ vc i ≠ 0) →
        (∀ g : ZMod p × ZMod p, g ∈ G₂ ↔
          ∀ c₁ c₂ : ZMod p,
            (∀ i, c₁ * (va i - vc i) + c₂ * (vb i - vc i) = 0) →
            c₁ * g.1 + c₂ * g.2 = 0) →
        (G₂ = ⊤ ∨ (∀ k : ZMod p, ((0 : ZMod p), k) ∈ G₂) ∨
          (∀ j : ZMod p, (j, (0 : ZMod p)) ∈ G₂) ∨
          (∀ m : ZMod p, (m, m) ∈ G₂))) := by
  sorry

end ResearchProofs.Projects.NoGoCores
