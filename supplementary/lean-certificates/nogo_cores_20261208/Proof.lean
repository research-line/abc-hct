import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Ring.Parity
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Int.ModEq
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ResearchProofs.Projects.NoGoCores

def freySign4 (P : ℤ) : ℤ :=
  if P % 4 = 1 then 1 else -1

def freySign8 (P : ℤ) : ℤ :=
  if P % 8 = 1 ∨ P % 8 = 7 then -1 else 1

def freyC2 (P : ℤ) : ℤ :=
  (freySign4 P * (P - 16) - 1) / 4

def freyModAffinePts (P : ℤ) (t : ℕ) [NeZero t] : Finset (ZMod t × ZMod t) :=
  Finset.univ.filter (fun p : ZMod t × ZMod t =>
    p.2 ^ 2 + p.1 * p.2 = p.1 ^ 3 + (freyC2 P : ZMod t) * p.1 ^ 2 - (P : ZMod t) * p.1)

def freyProjCard (P : ℤ) (t : ℕ) [NeZero t] : ℤ :=
  ((freyModAffinePts P t).card : ℤ) + 1

def freyTrace (P : ℤ) (t : ℕ) [NeZero t] : ℤ :=
  (t : ℤ) + 1 - freyProjCard P t

def supersingularMod3AffinePts : Finset (ZMod 3 × ZMod 3) :=
  Finset.univ.filter (fun p : ZMod 3 × ZMod 3 => p.2 ^ 2 = p.1 ^ 3 - p.1)

def fermatGenus (n : ℕ) : ℕ :=
  (n - 1) * (n - 2) / 2

noncomputable def pairingCosine {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (x₁ x₂ : V) : ℝ :=
  B x₁ x₂ / (Real.sqrt (B x₁ x₁) * Real.sqrt (B x₂ x₂))

def vojtaDivisorSelfIntersection (g a b d : ℝ) : ℝ :=
  2 * a * b - 2 * g * d ^ 2

noncomputable def vojtaProductDivisorHeight {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (g a b d : ℝ) (x₁ x₂ : V) : ℝ :=
  a * (B x₁ x₁ / g) + b * (B x₂ x₂ / g) - 2 * d * B x₁ x₂

noncomputable def vojtaNormalizedHeight (g η cosTheta : ℝ) : ℝ :=
  2 * (1 - (1 - η) * Real.sqrt g * cosTheta)

/-! ### Private auxiliary lemmas for `K1` -/

private def modelAffinePts (t : ℕ) [NeZero t] (c2 p : ZMod t) : Finset (ZMod t × ZMod t) :=
  Finset.univ.filter (fun q : ZMod t × ZMod t =>
    q.2 ^ 2 + q.1 * q.2 = q.1 ^ 3 + c2 * q.1 ^ 2 - p * q.1)

private theorem freyModAffinePts_eq_model (P : ℤ) (t : ℕ) [NeZero t] :
    freyModAffinePts P t = modelAffinePts t (freyC2 P : ZMod t) (P : ZMod t) := rfl

private theorem check_t2_c0 : (modelAffinePts 2 0 1).card = 3 := by decide
private theorem check_t2_c1 : (modelAffinePts 2 1 1).card = 1 := by decide
private theorem check_t3_card : (modelAffinePts 3 (-1) 1).card = 3 := by decide
private theorem check_ss3_card : supersingularMod3AffinePts.card = 3 := by decide

private theorem check_t5 :
    ∀ p c2 : ZMod 5, p ≠ 0 → p + 16 ≠ 0 →
      (4 * c2 = (p - 16) - 1 ∨ 4 * c2 = -(p - 16) - 1) →
      let tr : ℤ := 5 + 1 - (((modelAffinePts 5 c2 p).card : ℤ) + 1)
      tr = -2 ∨ tr = 2 := by decide

private theorem check_t7 :
    ∀ p c2 : ZMod 7, p ≠ 0 → p + 16 ≠ 0 →
      (4 * c2 = (p - 16) - 1 ∨ 4 * c2 = -(p - 16) - 1) →
      let tr : ℤ := 7 + 1 - (((modelAffinePts 7 c2 p).card : ℤ) + 1)
      tr = -4 ∨ tr = 0 ∨ tr = 4 := by decide

private theorem check_t11 :
    ∀ p c2 : ZMod 11, p ≠ 0 → p + 16 ≠ 0 →
      (4 * c2 = (p - 16) - 1 ∨ 4 * c2 = -(p - 16) - 1) →
      let tr : ℤ := 11 + 1 - (((modelAffinePts 11 c2 p).card : ℤ) + 1)
      tr = -4 ∨ tr = 0 ∨ tr = 4 := by decide

private theorem check_t13 :
    ∀ p c2 : ZMod 13, p ≠ 0 → p + 16 ≠ 0 →
      (4 * c2 = (p - 16) - 1 ∨ 4 * c2 = -(p - 16) - 1) →
      let tr : ℤ := 13 + 1 - (((modelAffinePts 13 c2 p).card : ℤ) + 1)
      tr = -6 ∨ tr = -2 ∨ tr = 2 ∨ tr = 6 := by decide

private theorem four_dvd_card_of_klein_four {S : Type*} [Fintype S] [DecidableEq S]
    (f g : S → S)
    (hf : ∀ x, f (f x) = x) (hg : ∀ x, g (g x) = x)
    (hcomm : ∀ x, f (g x) = g (f x))
    (hfix_f : ∀ x, f x ≠ x) (hfix_g : ∀ x, g x ≠ x)
    (hfix_fg : ∀ x, f (g x) ≠ x) :
    4 ∣ Fintype.card S := by
  let orb : S → Finset S := fun x => {x, f x, g x, f (g x)}
  have hmem : ∀ x y, y ∈ orb x ↔ orb y = orb x := by
    intro x y
    constructor
    · intro hy
      simp only [orb, Finset.mem_insert, Finset.mem_singleton] at hy
      rcases hy with rfl | rfl | rfl | rfl
      · rfl
      · ext z; simp only [orb, Finset.mem_insert, Finset.mem_singleton, hf, hcomm]; tauto
      · ext z; simp only [orb, Finset.mem_insert, Finset.mem_singleton, hg]; tauto
      · ext z
        have h1 : f (f (g x)) = g x := hf (g x)
        have h2 : g (f (g x)) = f x := by rw [hcomm, hg]
        simp only [orb, Finset.mem_insert, Finset.mem_singleton, h1, h2, hf]; tauto
    · intro h
      have hy : y ∈ orb y := by simp [orb]
      rw [h] at hy; exact hy
  have hcard : ∀ x, (orb x).card = 4 := by
    intro x
    have h1 : x ∉ ({f x, g x, f (g x)} : Finset S) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨(hfix_f x).symm, (hfix_g x).symm, (hfix_fg x).symm⟩
    have h2 : f x ∉ ({g x, f (g x)} : Finset S) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      refine ⟨?_, ?_⟩
      · intro h; apply hfix_fg x; rw [← h, hf]
      · intro h; apply hfix_g x; have := congrArg f h; simpa [hf] using this.symm
    have h3 : g x ∉ ({f (g x)} : Finset S) := by
      simp only [Finset.mem_singleton]; exact (hfix_f (g x)).symm
    dsimp only [orb]
    rw [Finset.card_insert_of_notMem h1, Finset.card_insert_of_notMem h2,
        Finset.card_insert_of_notMem h3, Finset.card_singleton]
  let B : Finset (Finset S) := Finset.univ.image orb
  have huniv : (Finset.univ : Finset S) = B.biUnion id := by
    ext x
    simp only [B, Finset.mem_univ, Finset.mem_biUnion, Finset.mem_image, id_eq, true_and, true_iff]
    exact ⟨orb x, ⟨x, rfl⟩, by simp [orb]⟩
  have hdisj : (B : Set (Finset S)).PairwiseDisjoint id := by
    intro b1 hb1 b2 hb2 hne
    change Disjoint b1 b2
    rw [Finset.disjoint_left]
    intro z hz1 hz2
    simp only [B, Finset.mem_coe, Finset.mem_image, Finset.mem_univ, true_and] at hb1 hb2
    rcases hb1 with ⟨x1, rfl⟩
    rcases hb2 with ⟨x2, rfl⟩
    apply hne
    rw [← (hmem x1 z).mp hz1, ← (hmem x2 z).mp hz2]
  have hsum : Fintype.card S = ∑ b ∈ B, b.card := by
    change (Finset.univ : Finset S).card = _
    rw [huniv, Finset.card_biUnion hdisj]; rfl
  have hsum4 : (∑ b ∈ B, b.card) = B.card * 4 := by
    have : ∀ b ∈ B, b.card = 4 := by
      intro b hb
      simp only [B, Finset.mem_image, Finset.mem_univ, true_and] at hb
      rcases hb with ⟨x, rfl⟩; exact hcard x
    rw [Finset.sum_congr rfl this, Finset.sum_const, smul_eq_mul]
  rw [hsum, hsum4]
  exact dvd_mul_left 4 B.card

private def cubicAffinePts {F : Type*} [Field F] [Fintype F] [DecidableEq F] (a b : F) :
    Finset (F × F) :=
  Finset.univ.filter (fun q : F × F => q.2 ^ 2 = q.1 * (q.1 - a) * (q.1 - b))

private def rootTranslate {F : Type*} [Field F] [Fintype F] [DecidableEq F]
    {a b : F} (r1 r2 r3 : F)
    (hpoly : ∀ X : F, X * (X - a) * (X - b) = (X - r1) * (X - r2) * (X - r3)) :
    Option {q : F × F // q ∈ cubicAffinePts a b} →
      Option {q : F × F // q ∈ cubicAffinePts a b}
  | none =>
      some ⟨(r1, 0), by
        simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and]
        rw [hpoly r1]; ring⟩
  | some ⟨(X, Y), hq⟩ =>
      if hX : X = r1 then none
      else
        let d : F := (r1 - r2) * (r1 - r3)
        let u : F := X - r1
        some ⟨(r1 + d / u, -(d * Y) / u ^ 2), by
          simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq ⊢
          have hu : u ≠ 0 := sub_ne_zero.mpr hX
          have hhq : Y ^ 2 = (X - r1) * (X - r2) * (X - r3) := by
            rw [← hpoly X]; exact hq
          rw [hpoly (r1 + d / u)]
          have hstep1 : r1 + d / u - r1 = d / u := by ring
          have hstep2 : r1 + d / u - r2 = (r1 - r2) * (X - r3) / u := by
            dsimp [d, u]; field_simp [hu]; ring
          have hstep3 : r1 + d / u - r3 = (r1 - r3) * (X - r2) / u := by
            dsimp [d, u]; field_simp [hu]; ring
          rw [hstep1, hstep2, hstep3]
          have hgoal : (-(d * Y) / u ^ 2) ^ 2 = d ^ 2 * Y ^ 2 / u ^ 4 := by
            field_simp [hu]
          rw [hgoal, hhq]
          dsimp [d, u]
          field_simp [hu]⟩

private theorem rootTranslate_involutive {F : Type*} [Field F] [Fintype F] [DecidableEq F]
    {a b : F} (r1 r2 r3 : F)
    (h12 : r1 ≠ r2) (h13 : r1 ≠ r3)
    (hpoly : ∀ X : F, X * (X - a) * (X - b) = (X - r1) * (X - r2) * (X - r3)) :
    ∀ z, rootTranslate r1 r2 r3 hpoly (rootTranslate r1 r2 r3 hpoly z) = z := by
  intro z
  cases z with
  | none => simp [rootTranslate]
  | some q =>
      rcases q with ⟨⟨X, Y⟩, hq⟩
      by_cases hX : X = r1
      · subst hX
        have hY0 : Y = 0 := by
          simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
          rw [hpoly X] at hq
          have : Y ^ 2 = 0 := by linear_combination hq
          exact sq_eq_zero_iff.mp this
        subst hY0
        simp [rootTranslate]
      · have hu : X - r1 ≠ 0 := sub_ne_zero.mpr hX
        have hd : (r1 - r2) * (r1 - r3) ≠ 0 :=
          mul_ne_zero (sub_ne_zero.mpr h12) (sub_ne_zero.mpr h13)
        have hX' : r1 + (r1 - r2) * (r1 - r3) / (X - r1) ≠ r1 := by
          intro h
          have : (r1 - r2) * (r1 - r3) / (X - r1) = 0 := by linear_combination h
          exact div_ne_zero hd hu this
        simp only [rootTranslate, hX, hX', ↓reduceDIte]
        congr 1; apply Subtype.ext; apply Prod.ext <;> dsimp only
        · field_simp [hu, hd]; ring
        · field_simp [hu, hd]; ring

private theorem rootTranslate_no_fix {F : Type*} [Field F] [Fintype F] [DecidableEq F]
    (hchar2 : (2 : F) ≠ 0) {a b : F} (r1 r2 r3 : F)
    (h12 : r1 ≠ r2) (h13 : r1 ≠ r3) (h23 : r2 ≠ r3)
    (hpoly : ∀ X : F, X * (X - a) * (X - b) = (X - r1) * (X - r2) * (X - r3)) :
    ∀ z, rootTranslate r1 r2 r3 hpoly z ≠ z := by
  intro z
  cases z with
  | none => simp [rootTranslate]
  | some q =>
      rcases q with ⟨⟨X, Y⟩, hq⟩
      by_cases hX : X = r1
      · simp [rootTranslate, hX]
      · simp only [rootTranslate, hX, ↓reduceDIte]
        intro heq
        injection heq with hsub
        have hpair := congrArg Subtype.val hsub
        dsimp at hpair
        have hXeq : r1 + (r1 - r2) * (r1 - r3) / (X - r1) = X := congrArg Prod.fst hpair
        have hYeq : -((r1 - r2) * (r1 - r3) * Y) / (X - r1) ^ 2 = Y := congrArg Prod.snd hpair
        have hu : X - r1 ≠ 0 := sub_ne_zero.mpr hX
        have hu2 : (X - r1) ^ 2 = (r1 - r2) * (r1 - r3) := by
          have h1 : (r1 - r2) * (r1 - r3) / (X - r1) = X - r1 := by linear_combination hXeq
          have := (div_eq_iff hu).mp h1
          linear_combination -this
        by_cases hY : Y = 0
        · simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
          rw [hpoly X, hY] at hq
          have hprod : (X - r1) * (X - r2) * (X - r3) = 0 := by linear_combination -hq
          rcases mul_eq_zero.mp hprod with h12' | h3
          · rcases mul_eq_zero.mp h12' with h1 | h2
            · exact hu h1
            · have hXr2 : X = r2 := sub_eq_zero.mp h2
              rw [hXr2] at hu2
              have hne : r1 - r2 ≠ 0 := sub_ne_zero.mpr h12
              have : (r1 - r2) * (r2 - r3) = 0 := by linear_combination -hu2
              exact sub_ne_zero.mpr h23 ((mul_eq_zero.mp this).resolve_left hne)
          · have hXr3 : X = r3 := sub_eq_zero.mp h3
            rw [hXr3] at hu2
            have hne : r1 - r3 ≠ 0 := sub_ne_zero.mpr h13
            have : (r1 - r3) * (r3 - r2) = 0 := by linear_combination -hu2
            exact sub_ne_zero.mpr h23.symm ((mul_eq_zero.mp this).resolve_left hne)
        · rw [← hu2] at hYeq
          have hu_sq : (X - r1) ^ 2 ≠ 0 := pow_ne_zero 2 hu
          have hneg : -Y = Y := by
            have : -((X - r1) ^ 2 * Y) / (X - r1) ^ 2 = -Y := by field_simp [hu_sq]
            rw [← this]; exact hYeq
          have h2Y : (2 : F) * Y = 0 := by linear_combination -hneg
          exact (mul_ne_zero hchar2 hY) h2Y

private theorem four_dvd_cubic_proj_card {F : Type*} [Field F] [Fintype F] [DecidableEq F]
    (hchar2 : (2 : F) ≠ 0) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) :
    4 ∣ ((cubicAffinePts a b).card + 1) := by
  have hp0 : ∀ X : F, X * (X - a) * (X - b) = (X - 0) * (X - a) * (X - b) := by intro X; ring
  have hpa : ∀ X : F, X * (X - a) * (X - b) = (X - a) * (X - 0) * (X - b) := by intro X; ring
  have hpb : ∀ X : F, X * (X - a) * (X - b) = (X - b) * (X - 0) * (X - a) := by intro X; ring
  let tau0 : Option {q : F × F // q ∈ cubicAffinePts a b} →
      Option {q : F × F // q ∈ cubicAffinePts a b} :=
    rootTranslate (a := a) (b := b) 0 a b hp0
  let taua : Option {q : F × F // q ∈ cubicAffinePts a b} →
      Option {q : F × F // q ∈ cubicAffinePts a b} :=
    rootTranslate (a := a) (b := b) a 0 b hpa
  let taub : Option {q : F × F // q ∈ cubicAffinePts a b} →
      Option {q : F × F // q ∈ cubicAffinePts a b} :=
    rootTranslate (a := a) (b := b) b 0 a hpb
  have hinv0 : ∀ z, tau0 (tau0 z) = z := rootTranslate_involutive 0 a b ha.symm hb.symm hp0
  have hinva : ∀ z, taua (taua z) = z := rootTranslate_involutive a 0 b ha hab hpa
  have hinvb : ∀ z, taub (taub z) = z := rootTranslate_involutive b 0 a hb hab.symm hpb
  have hfix0 : ∀ z, tau0 z ≠ z := rootTranslate_no_fix hchar2 0 a b ha.symm hb.symm hab hp0
  have hfixa : ∀ z, taua z ≠ z := rootTranslate_no_fix hchar2 a 0 b ha hab hb.symm hpa
  have hfixb : ∀ z, taub z ≠ z := rootTranslate_no_fix hchar2 b 0 a hb hab.symm ha.symm hpb
  have hcomp : ∀ z, tau0 (taua z) = taub z := by
    intro z
    cases z with
    | none =>
        simp only [tau0, taua, taub, rootTranslate, ha, ↓reduceDIte]
        congr 1; apply Subtype.ext; apply Prod.ext <;> dsimp only
        · field_simp [ha]; ring
        · ring
    | some q =>
        rcases q with ⟨⟨X, Y⟩, hq⟩
        by_cases hXa : X = a
        · have hY0 : Y = 0 := by
            simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
            rw [hXa] at hq
            have : Y ^ 2 = 0 := by linear_combination hq
            exact sq_eq_zero_iff.mp this
          have hba : a - b ≠ 0 := sub_ne_zero.mpr hab
          simp only [tau0, taua, taub, rootTranslate, hXa, hY0, hab, ↓reduceDIte]
          congr 1; apply Subtype.ext; apply Prod.ext <;> dsimp only
          · field_simp [hba]; ring
          · ring
        · by_cases hXb : X = b
          · have hY0 : Y = 0 := by
              simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
              rw [hXb] at hq
              have : Y ^ 2 = 0 := by linear_combination hq
              exact sq_eq_zero_iff.mp this
            have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.symm
            have hX1 : a + (a - 0) * (a - b) / (b - a) = 0 := by field_simp [hba]; ring
            simp only [tau0, taua, taub, rootTranslate, hXb, hY0, hab.symm, hX1, ↓reduceDIte]
          · by_cases hX0 : X = 0
            · have hY0 : Y = 0 := by
                simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
                rw [hX0] at hq
                have : Y ^ 2 = 0 := by linear_combination hq
                exact sq_eq_zero_iff.mp this
              have h0a : (0 : F) - a ≠ 0 := sub_ne_zero.mpr ha.symm
              have h0b : (0 : F) - b ≠ 0 := sub_ne_zero.mpr hb.symm
              have hX1_val : a + (a - 0) * (a - b) / ((0 : F) - a) = b := by field_simp [h0a]; ring
              have hX1 : a + (a - 0) * (a - b) / ((0 : F) - a) ≠ 0 := by
                rw [hX1_val]; exact hb
              simp only [tau0, taua, taub, rootTranslate, hX0, hY0, ha.symm, hb.symm, hX1,
                ↓reduceDIte]
              congr 1; apply Subtype.ext; apply Prod.ext <;> dsimp only
              · rw [hX1_val]; field_simp [h0b, hb]; ring
              · ring
            · have hua : X - a ≠ 0 := sub_ne_zero.mpr hXa
              have hub : X - b ≠ 0 := sub_ne_zero.mpr hXb
              have hX1_eq : a + (a - 0) * (a - b) / (X - a) = a * (X - b) / (X - a) := by
                field_simp [hua]; ring
              have hX1_ne0 : a + (a - 0) * (a - b) / (X - a) ≠ 0 := by
                rw [hX1_eq]; exact div_ne_zero (mul_ne_zero ha hub) hua
              simp only [tau0, taua, taub, rootTranslate, hXa, hXb, hX1_ne0, ↓reduceDIte]
              congr 1; apply Subtype.ext; apply Prod.ext <;> dsimp only
              · rw [hX1_eq]; field_simp [hua, hub, ha]; ring
              · rw [hX1_eq]; field_simp [hua, hub, ha]; ring
  have hcomm : ∀ z, tau0 (taua z) = taua (tau0 z) := by
    intro z
    calc tau0 (taua z)
      _ = taub z := hcomp z
      _ = taua (taua (taub z)) := (hinva (taub z)).symm
      _ = taua (tau0 (tau0 (taua (taub z)))) := by rw [hinv0 (taua (taub z))]
      _ = taua (tau0 (taub (taub z))) := by rw [hcomp (taub z)]
      _ = taua (tau0 z) := by rw [hinvb z]
  have hfix0a : ∀ z, tau0 (taua z) ≠ z := by intro z; rw [hcomp z]; exact hfixb z
  have hdvd := four_dvd_card_of_klein_four tau0 taua hinv0 hinva hcomm hfix0 hfixa hfix0a
  have hcardS : Fintype.card (Option {q : F × F // q ∈ cubicAffinePts a b}) =
      (cubicAffinePts a b).card + 1 := by rw [Fintype.card_option, Fintype.card_coe]
  rwa [hcardS] at hdvd

private theorem cubic_two_torsion_card {F : Type*} [Field F] [Fintype F] [DecidableEq F]
    (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b) :
    ((cubicAffinePts a b).filter (fun q => q.2 = 0)).card = 3 := by
  have hset : (cubicAffinePts a b).filter (fun q => q.2 = 0) = {(0, 0), (a, 0), (b, 0)} := by
    ext ⟨X, Y⟩
    simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨hcurve, rfl⟩
      have hprod : X * (X - a) * (X - b) = 0 := by linear_combination -hcurve
      rcases mul_eq_zero.mp hprod with h0a | hXb
      · rcases mul_eq_zero.mp h0a with hX0 | hXa
        · exact Or.inl ⟨hX0, rfl⟩
        · exact Or.inr (Or.inl ⟨sub_eq_zero.mp hXa, rfl⟩)
      · exact Or.inr (Or.inr ⟨sub_eq_zero.mp hXb, rfl⟩)
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by ring, rfl⟩
  rw [hset]
  have h1 : ((0 : F), (0 : F)) ∉ ({(a, (0 : F)), (b, (0 : F))} : Finset (F × F)) := by
    simp [ha.symm, hb.symm]
  have h2 : (a, (0 : F)) ∉ ({(b, (0 : F))} : Finset (F × F)) := by simp [hab]
  rw [Finset.card_insert_of_notMem h1, Finset.card_insert_of_notMem h2, Finset.card_singleton]

private theorem freyC2_equation_of_odd (P : ℤ) (hOdd : Odd P) :
    4 * freyC2 P = freySign4 P * (P - 16) - 1 := by
  have hP2 : P % 2 = 1 := Int.odd_iff.mp hOdd
  unfold freyC2 freySign4
  split_ifs with h4 <;> omega

private theorem freySign4_sq (P : ℤ) : (freySign4 P) ^ 2 = 1 := by
  unfold freySign4; split_ifs <;> norm_num

private theorem intCast_eq_of_mod (x : ℤ) (n : ℕ) (r : ℤ) (h : x % (n : ℤ) = r) :
    (x : ZMod n) = (r : ZMod n) := by
  rw [← h, ZMod.intCast_mod]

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
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨1, 19, 13, 7, ?_⟩
    refine ⟨by decide, by omega, by omega, by omega,
            by decide, by omega, by omega, by omega,
            by decide, by omega, by omega, by omega,
            by decide, by omega, by omega, by omega⟩
  · intro P hOdd
    have hc2eq : 4 * freyC2 P = freySign4 P * (P - 16) - 1 := freyC2_equation_of_odd P hOdd
    have hcop : IsCoprime P (P + 16) := by
      rcases hOdd with ⟨k, rfl⟩
      exact ⟨(1 - 2 * k + 4 * k ^ 2 - 8 * k ^ 3) - k ^ 4, k ^ 4, by ring⟩
    have hdisc : (1 + 4 * freyC2 P) ^ 2 * P ^ 2 + 64 * P ^ 3 = P ^ 2 * (P + 16) ^ 2 := by
      have h1 : 1 + 4 * freyC2 P = freySign4 P * (P - 16) := by linarith
      rw [h1]
      have hs2 : (freySign4 P) ^ 2 = 1 := freySign4_sq P
      linear_combination (P - 16) ^ 2 * P ^ 2 * hs2
    have hodd_disc : Odd (P ^ 2 * (P + 16) ^ 2) := by
      have hQ : Odd (P + 16) := hOdd.add_even (by decide)
      exact (hOdd.pow).mul (hQ.pow)
    have hP2 : P % 2 = 1 := Int.odd_iff.mp hOdd
    have hP_zmod2 : (P : ZMod 2) = 1 := by simpa using intCast_eq_of_mod P 2 1 hP2
    have ht2_17 : (P % 8 = 1 ∨ P % 8 = 7) → freyProjCard P 2 = 4 ∧ freyTrace P 2 = -1 := by
      intro h8
      have hc2_mod2 : (freyC2 P) % 2 = 0 := by
        unfold freySign4 at hc2eq; split_ifs at hc2eq <;> omega
      have hc2_z2 : (freyC2 P : ZMod 2) = 0 := by
        simpa using intCast_eq_of_mod (freyC2 P) 2 0 hc2_mod2
      have hcard : (freyModAffinePts P 2).card = 3 := by
        rw [freyModAffinePts_eq_model, hc2_z2, hP_zmod2]; exact check_t2_c0
      unfold freyTrace freyProjCard; rw [hcard]; omega
    have ht2_35 : (P % 8 = 3 ∨ P % 8 = 5) → freyProjCard P 2 = 2 ∧ freyTrace P 2 = 1 := by
      intro h8
      have hc2_mod2 : (freyC2 P) % 2 = 1 := by
        unfold freySign4 at hc2eq; split_ifs at hc2eq <;> omega
      have hc2_z2 : (freyC2 P : ZMod 2) = 1 := by
        simpa using intCast_eq_of_mod (freyC2 P) 2 1 hc2_mod2
      have hcard : (freyModAffinePts P 2).card = 1 := by
        rw [freyModAffinePts_eq_model, hc2_z2, hP_zmod2]; exact check_t2_c1
      unfold freyTrace freyProjCard; rw [hcard]; omega
    have htr2 : freyTrace P 2 = freySign8 P := by
      have hcases : (P % 8 = 1 ∨ P % 8 = 7) ∨ (P % 8 = 3 ∨ P % 8 = 5) := by omega
      unfold freySign8
      rcases hcases with h17 | h35
      · simp only [h17, ↓reduceIte]; exact (ht2_17 h17).2
      · have hnot : ¬ (P % 8 = 1 ∨ P % 8 = 7) := by omega
        simp only [hnot, ↓reduceIte]; exact (ht2_35 h35).2
    have heis : 3 - freyTrace P 2 = 2 ∨ 3 - freyTrace P 2 = 4 := by
      rw [htr2]; unfold freySign8; split_ifs <;> omega
    exact ⟨hcop, hc2eq, hdisc, hodd_disc, htr2, ht2_17, ht2_35, heis⟩
  · intro P hOdd h3P h3Q
    have hc2eq : 4 * freyC2 P = freySign4 P * (P - 16) - 1 := freyC2_equation_of_odd P hOdd
    have hP3 : P % 3 = 1 := by omega
    have hQ3 : (P + 16) % 3 = 2 := by omega
    have hc2_3 : (freyC2 P) % 3 = 2 := by
      unfold freySign4 at hc2eq; split_ifs at hc2eq <;> omega
    have hPz : (P : ZMod 3) = 1 := by simpa using intCast_eq_of_mod P 3 1 hP3
    have hQz : ((P + 16 : ℤ) : ZMod 3) = -1 := by
      have h2eq : ((2 : ℤ) : ZMod 3) = -1 := by decide
      rw [intCast_eq_of_mod (P + 16) 3 2 hQ3, h2eq]
    have hc2z : (freyC2 P : ZMod 3) = -1 := by
      have h2eq : ((2 : ℤ) : ZMod 3) = -1 := by decide
      rw [intCast_eq_of_mod (freyC2 P) 3 2 hc2_3, h2eq]
    have hcard_f : (freyModAffinePts P 3).card = 3 := by
      rw [freyModAffinePts_eq_model, hc2z, hPz]; exact check_t3_card
    have hcard_s : supersingularMod3AffinePts.card = 3 := check_ss3_card
    have hproj3 : freyProjCard P 3 = 4 := by unfold freyProjCard; rw [hcard_f]; norm_num
    have htr3 : freyTrace P 3 = 0 := by unfold freyTrace; rw [hproj3]; norm_num
    have htrs : (3 : ℤ) + 1 - ((supersingularMod3AffinePts.card : ℤ) + 1) = 0 := by
      rw [hcard_s]; norm_num
    exact ⟨hP3, hQ3, hPz, hQz, hc2z, hcard_f, hcard_s, hproj3, htr3, htrs⟩
  · intro t hprime ht2 P hOdd htP htQ
    let _ : NeZero t := ⟨(Fact.out : Nat.Prime t).ne_zero⟩
    have hc2eq : 4 * freyC2 P = freySign4 P * (P - 16) - 1 := freyC2_equation_of_odd P hOdd
    have h2 : (2 : ZMod t) ≠ 0 := by
      intro h
      have hdvd : t ∣ 2 := (ZMod.natCast_eq_zero_iff 2 t).mp (by simpa using h)
      have hge2 : 2 ≤ t := (Fact.out : Nat.Prime t).two_le
      have hle2 : t ≤ 2 := Nat.le_of_dvd (by decide) hdvd
      omega
    have h4 : (4 : ZMod t) ≠ 0 := by
      have : (4 : ZMod t) = 2 * 2 := by norm_num
      rw [this]; exact mul_ne_zero h2 h2
    have h8 : (8 : ZMod t) ≠ 0 := by
      have : (8 : ZMod t) = 4 * 2 := by norm_num
      rw [this]; exact mul_ne_zero h4 h2
    have h16 : (16 : ZMod t) ≠ 0 := by
      have : (16 : ZMod t) = 4 * 4 := by norm_num
      rw [this]; exact mul_ne_zero h4 h4
    have h64 : (64 : ZMod t) ≠ 0 := by
      have : (64 : ZMod t) = 8 * 8 := by norm_num
      rw [this]; exact mul_ne_zero h8 h8
    let p : ZMod t := (P : ZMod t)
    let c2 : ZMod t := (freyC2 P : ZMod t)
    let s : ZMod t := (freySign4 P : ZMod t)
    have hp0 : p ≠ 0 := fun h => htP ((ZMod.intCast_zmod_eq_zero_iff_dvd P t).mp h)
    have hp16 : p + 16 ≠ 0 := by
      intro h
      have hcast : ((P + 16 : ℤ) : ZMod t) = 0 := by push_cast; exact h
      exact htQ ((ZMod.intCast_zmod_eq_zero_iff_dvd (P + 16) t).mp hcast)
    have hs2 : s ^ 2 = 1 := by
      have := congrArg (Int.cast : ℤ → ZMod t) (freySign4_sq P)
      simpa [s] using this
    have hs0 : s ≠ 0 := by intro h; rw [h] at hs2; norm_num at hs2
    have hc2_zmod : 4 * c2 = s * (p - 16) - 1 := by
      have := congrArg (Int.cast : ℤ → ZMod t) hc2eq
      push_cast at this; exact this
    let a : ZMod t := -(s * p)
    let b : ZMod t := 16 * s
    have ha : a ≠ 0 := neg_ne_zero.mpr (mul_ne_zero hs0 hp0)
    have hb : b ≠ 0 := mul_ne_zero h16 hs0
    have hab : a ≠ b := by
      intro h
      have hsum : s * (p + 16) = 0 := by dsimp [a, b] at h; linear_combination -h
      exact mul_ne_zero hs0 hp16 hsum
    have hcurve_iff : ∀ x y : ZMod t,
        (y ^ 2 + x * y = x ^ 3 + c2 * x ^ 2 - p * x) ↔
        ((8 * y + 4 * x) ^ 2 = (4 * x) * (4 * x - a) * (4 * x - b)) := by
      intro x y
      have hid : ((8 * y + 4 * x) ^ 2 - (4 * x) * (4 * x - a) * (4 * x - b)) -
          64 * (y ^ 2 + x * y - (x ^ 3 + c2 * x ^ 2 - p * x)) = 0 := by
        dsimp [a, b]
        linear_combination 16 * x ^ 2 * hc2_zmod + 64 * p * x * hs2
      constructor
      · intro h
        have h0 : y ^ 2 + x * y - (x ^ 3 + c2 * x ^ 2 - p * x) = 0 := sub_eq_zero.mpr h
        rw [h0] at hid; linear_combination hid
      · intro h
        have h0 : (8 * y + 4 * x) ^ 2 - (4 * x) * (4 * x - a) * (4 * x - b) = 0 :=
          sub_eq_zero.mpr h
        rw [h0] at hid
        have hmul : 64 * (y ^ 2 + x * y - (x ^ 3 + c2 * x ^ 2 - p * x)) = 0 := by
          linear_combination -hid
        exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left h64)
    have hcard_eq : (freyModAffinePts P t).card = (cubicAffinePts a b).card := by
      refine Finset.card_bij (fun q _ => (4 * q.1, 8 * q.2 + 4 * q.1)) ?_ ?_ ?_
      · intro ⟨x, y⟩ hq
        simp only [freyModAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hq
        simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and]
        exact (hcurve_iff x y).mp hq
      · intro ⟨x1, y1⟩ _ ⟨x2, y2⟩ _ heq
        have hx' : x1 = x2 := mul_left_cancel₀ h4 (congrArg Prod.fst heq)
        have hy : 8 * y1 + 4 * x1 = 8 * y2 + 4 * x2 := congrArg Prod.snd heq
        rw [hx'] at hy
        exact Prod.ext hx' (mul_left_cancel₀ h8 (by linear_combination hy))
      · intro ⟨X, Y⟩ hQ
        refine ⟨(4⁻¹ * X, 8⁻¹ * (Y - X)), ?_, ?_⟩
        · simp only [cubicAffinePts, Finset.mem_filter, Finset.mem_univ, true_and] at hQ
          simp only [freyModAffinePts, Finset.mem_filter, Finset.mem_univ, true_and]
          rw [hcurve_iff]
          have hX : 4 * (4⁻¹ * X) = X := mul_inv_cancel_left₀ h4 X
          have hY : 8 * (8⁻¹ * (Y - X)) + 4 * (4⁻¹ * X) = Y := by
            rw [mul_inv_cancel_left₀ h8 (Y - X), hX]; ring
          rw [hY, hX]; exact hQ
        · apply Prod.ext
          · exact mul_inv_cancel_left₀ h4 X
          · rw [mul_inv_cancel_left₀ h8 (Y - X), mul_inv_cancel_left₀ h4 X]; ring
    have htors_eq : ((freyModAffinePts P t).filter (fun q => 2 * q.2 + q.1 = 0)).card =
        ((cubicAffinePts a b).filter (fun Q => Q.2 = 0)).card := by
      refine Finset.card_bij (fun q _ => (4 * q.1, 8 * q.2 + 4 * q.1)) ?_ ?_ ?_
      · intro ⟨x, y⟩ hq
        simp only [Finset.mem_filter, freyModAffinePts, Finset.mem_univ, true_and] at hq
        simp only [Finset.mem_filter, cubicAffinePts, Finset.mem_univ, true_and]
        refine ⟨(hcurve_iff x y).mp hq.1, ?_⟩
        linear_combination 4 * hq.2
      · intro ⟨x1, y1⟩ _ ⟨x2, y2⟩ _ heq
        have hx : x1 = x2 := mul_left_cancel₀ h4 (congrArg Prod.fst heq)
        have hy : 8 * y1 + 4 * x1 = 8 * y2 + 4 * x2 := congrArg Prod.snd heq
        rw [hx] at hy
        exact Prod.ext hx (mul_left_cancel₀ h8 (by linear_combination hy))
      · intro ⟨X, Y⟩ hQ
        simp only [Finset.mem_filter, cubicAffinePts, Finset.mem_univ, true_and] at hQ
        refine ⟨(4⁻¹ * X, 8⁻¹ * (Y - X)), ?_, ?_⟩
        · simp only [Finset.mem_filter, freyModAffinePts, Finset.mem_univ, true_and]
          rw [hcurve_iff]
          have hX : 4 * (4⁻¹ * X) = X := mul_inv_cancel_left₀ h4 X
          have hY : 8 * (8⁻¹ * (Y - X)) + 4 * (4⁻¹ * X) = Y := by
            rw [mul_inv_cancel_left₀ h8 (Y - X), hX]; ring
          refine ⟨by rw [hY, hX]; exact hQ.1, ?_⟩
          have hlin : 4 * (2 * (8⁻¹ * (Y - X)) + 4⁻¹ * X) = Y := by field_simp [h4, h8]; ring
          rw [hQ.2]
          rw [hQ.2] at hlin
          exact (mul_eq_zero.mp hlin).resolve_left h4
        · apply Prod.ext
          · exact mul_inv_cancel_left₀ h4 X
          · rw [mul_inv_cancel_left₀ h8 (Y - X), mul_inv_cancel_left₀ h4 X]; ring
    have htors3 : ((freyModAffinePts P t).filter (fun q => 2 * q.2 + q.1 = 0)).card = 3 := by
      rw [htors_eq]; exact cubic_two_torsion_card a b ha hb hab
    have hdvd_nat : 4 ∣ ((freyModAffinePts P t).card + 1) := by
      rw [hcard_eq]; exact four_dvd_cubic_proj_card h2 a b ha hb hab
    have hdvd_proj : (4 : ℤ) ∣ freyProjCard P t := by
      unfold freyProjCard; exact_mod_cast hdvd_nat
    have hdiff : (t : ℤ) + 1 - freyTrace P t = freyProjCard P t := by unfold freyTrace; ring
    have hdvd_diff : (4 : ℤ) ∣ ((t : ℤ) + 1 - freyTrace P t) := by rw [hdiff]; exact hdvd_proj
    have hmodeq : freyTrace P t ≡ (t : ℤ) + 1 [ZMOD 4] := (Int.modEq_iff_dvd).mpr hdvd_diff
    exact ⟨htors3, hdvd_proj, hmodeq, hdvd_diff⟩
  · intro P hOdd
    have hc2eq : 4 * freyC2 P = freySign4 P * (P - 16) - 1 := freyC2_equation_of_odd P hOdd
    have hs_cases : freySign4 P = 1 ∨ freySign4 P = -1 := by unfold freySign4; split_ifs <;> omega
    have hrel : ∀ (t : ℕ) [NeZero t],
        4 * (freyC2 P : ZMod t) = ((P : ZMod t) - 16) - 1 ∨
        4 * (freyC2 P : ZMod t) = -((P : ZMod t) - 16) - 1 := by
      intro t _
      rcases hs_cases with hs1 | hsm1
      · left; have := congrArg (Int.cast : ℤ → ZMod t) hc2eq
        rw [hs1] at this; push_cast at this; linear_combination this
      · right; have := congrArg (Int.cast : ℤ → ZMod t) hc2eq
        rw [hsm1] at this; push_cast at this; linear_combination this
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro h5P h5Q
      exact check_t5 (P : ZMod 5) (freyC2 P : ZMod 5)
        (fun h => h5P ((ZMod.intCast_zmod_eq_zero_iff_dvd P 5).mp h))
        (fun h => h5Q ((ZMod.intCast_zmod_eq_zero_iff_dvd (P + 16) 5).mp (by push_cast; exact h)))
        (hrel 5)
    · intro h7P h7Q
      exact check_t7 (P : ZMod 7) (freyC2 P : ZMod 7)
        (fun h => h7P ((ZMod.intCast_zmod_eq_zero_iff_dvd P 7).mp h))
        (fun h => h7Q ((ZMod.intCast_zmod_eq_zero_iff_dvd (P + 16) 7).mp (by push_cast; exact h)))
        (hrel 7)
    · intro h11P h11Q
      exact check_t11 (P : ZMod 11) (freyC2 P : ZMod 11)
        (fun h => h11P ((ZMod.intCast_zmod_eq_zero_iff_dvd P 11).mp h))
        (fun h => h11Q ((ZMod.intCast_zmod_eq_zero_iff_dvd (P + 16) 11).mp (by push_cast; exact h)))
        (hrel 11)
    · intro h13P h13Q
      exact check_t13 (P : ZMod 13) (freyC2 P : ZMod 13)
        (fun h => h13P ((ZMod.intCast_zmod_eq_zero_iff_dvd P 13).mp h))
        (fun h => h13Q ((ZMod.intCast_zmod_eq_zero_iff_dvd (P + 16) 13).mp (by push_cast; exact h)))
        (hrel 13)

/-! ### Private auxiliary lemmas for `K2` (v4 — exact Bombieri–Mumford scaling) -/

private def dotR4 : ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (fun u v => u.1.1 * v.1.1 + u.1.2 * v.1.2 + u.2.1 * v.2.1 + u.2.2 * v.2.2)
    (by intro u1 u2 v; simp; ring)
    (by intro c u v; simp; ring)
    (by intro u v1 v2; simp; ring)
    (by intro c u v; simp; ring)

private def cosZ4Int : ZMod 4 → ℤ
  | 0 => 1
  | 1 => 0
  | 2 => -1
  | 3 => 0

private def sinZ4Int : ZMod 4 → ℤ
  | 0 => 0
  | 1 => 1
  | 2 => 0
  | 3 => -1

private def cosZ4 (a : ZMod 4) : ℝ := (cosZ4Int a : ℝ)
private def sinZ4 (a : ZMod 4) : ℝ := (sinZ4Int a : ℝ)

private def rotZ4 (a : ZMod 4) : (ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ) where
  toFun u := (cosZ4 a * u.1 - sinZ4 a * u.2, sinZ4 a * u.1 + cosZ4 a * u.2)
  map_add' u v := by ext <;> simp <;> ring
  map_smul' c u := by ext <;> simp <;> ring

private theorem rotZ4_zero : rotZ4 0 = LinearMap.id := by
  have hc0 : cosZ4Int 0 = 1 := by decide
  have hs0 : sinZ4Int 0 = 0 := by decide
  ext ⟨u1, u2⟩ <;> simp [rotZ4, cosZ4, sinZ4, hc0, hs0]

private theorem cosZ4Int_add : ∀ a b : ZMod 4,
    cosZ4Int (a + b) = cosZ4Int a * cosZ4Int b - sinZ4Int a * sinZ4Int b := by decide

private theorem sinZ4Int_add : ∀ a b : ZMod 4,
    sinZ4Int (a + b) = sinZ4Int a * cosZ4Int b + cosZ4Int a * sinZ4Int b := by decide

private theorem cossinZ4Int_sq : ∀ a : ZMod 4,
    cosZ4Int a ^ 2 + sinZ4Int a ^ 2 = 1 := by decide

private theorem cosZ4_add (a b : ZMod 4) :
    cosZ4 (a + b) = cosZ4 a * cosZ4 b - sinZ4 a * sinZ4 b := by
  unfold cosZ4 sinZ4
  exact_mod_cast cosZ4Int_add a b

private theorem sinZ4_add (a b : ZMod 4) :
    sinZ4 (a + b) = sinZ4 a * cosZ4 b + cosZ4 a * sinZ4 b := by
  unfold cosZ4 sinZ4
  exact_mod_cast sinZ4Int_add a b

private theorem cossinZ4_sq (a : ZMod 4) : cosZ4 a ^ 2 + sinZ4 a ^ 2 = 1 := by
  unfold cosZ4 sinZ4
  exact_mod_cast cossinZ4Int_sq a

private theorem rotZ4_add (a b : ZMod 4) : rotZ4 (a + b) = (rotZ4 a).comp (rotZ4 b) := by
  ext ⟨u1, u2⟩ <;>
    (simp only [rotZ4, LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk,
       cosZ4_add, sinZ4_add]; ring)

private theorem rotZ4_dot (a : ZMod 4) (u v : ℝ × ℝ) :
    (rotZ4 a u).1 * (rotZ4 a v).1 + (rotZ4 a u).2 * (rotZ4 a v).2 = u.1 * v.1 + u.2 * v.2 := by
  simp only [rotZ4, LinearMap.coe_mk, AddHom.coe_mk]
  have hsq := cossinZ4_sq a
  linear_combination (u.1 * v.1 + u.2 * v.2) * hsq

private theorem zmod4_sum_univ {M : Type*} [AddCommMonoid M] (f : ZMod 4 → M) :
    (∑ k : ZMod 4, f k) = f 0 + (f 1 + (f 2 + f 3)) := by
  have huniv : (Finset.univ : Finset (ZMod 4)) = {0, 1, 2, 3} := by decide
  rw [huniv]
  rw [Finset.sum_insert (by decide : (0 : ZMod 4) ∉ ({1, 2, 3} : Finset (ZMod 4)))]
  rw [Finset.sum_insert (by decide : (1 : ZMod 4) ∉ ({2, 3} : Finset (ZMod 4)))]
  rw [Finset.sum_insert (by decide : (2 : ZMod 4) ∉ ({3} : Finset (ZMod 4)))]
  rw [Finset.sum_singleton]

private theorem cosZ4Int_sum_shift : ∀ j : ZMod 4, (∑ k : ZMod 4, cosZ4Int (j + k)) = 0 := by decide
private theorem sinZ4Int_sum_shift : ∀ j : ZMod 4, (∑ k : ZMod 4, sinZ4Int (j + k)) = 0 := by decide
private theorem cosZ4Int_sum_diag : ∀ j : ZMod 4, (∑ m : ZMod 4, cosZ4Int (j + m + m)) = 0 := by decide
private theorem sinZ4Int_sum_diag : ∀ j : ZMod 4, (∑ m : ZMod 4, sinZ4Int (j + m + m)) = 0 := by decide

private theorem cosZ4_sum_shift (j : ZMod 4) : (∑ k : ZMod 4, cosZ4 (j + k)) = 0 := by
  unfold cosZ4
  exact_mod_cast cosZ4Int_sum_shift j

private theorem sinZ4_sum_shift (j : ZMod 4) : (∑ k : ZMod 4, sinZ4 (j + k)) = 0 := by
  unfold sinZ4
  exact_mod_cast sinZ4Int_sum_shift j

private theorem cosZ4_sum_diag (j : ZMod 4) : (∑ m : ZMod 4, cosZ4 (j + m + m)) = 0 := by
  unfold cosZ4
  exact_mod_cast cosZ4Int_sum_diag j

private theorem sinZ4_sum_diag (j : ZMod 4) : (∑ m : ZMod 4, sinZ4 (j + m + m)) = 0 := by
  unfold sinZ4
  exact_mod_cast sinZ4Int_sum_diag j

private theorem rotZ4_sum_shift (j : ZMod 4) (u : ℝ × ℝ) :
    (∑ k : ZMod 4, rotZ4 (j + k) u) = 0 := by
  rw [zmod4_sum_univ]
  have hc := cosZ4_sum_shift j
  have hs := sinZ4_sum_shift j
  rw [zmod4_sum_univ] at hc hs
  apply Prod.ext
  · simp only [Prod.fst_add, Prod.fst_zero, rotZ4, LinearMap.coe_mk, AddHom.coe_mk]
    linear_combination u.1 * hc - u.2 * hs
  · simp only [Prod.snd_add, Prod.snd_zero, rotZ4, LinearMap.coe_mk, AddHom.coe_mk]
    linear_combination u.1 * hs + u.2 * hc

private theorem rotZ4_sum_diag (j : ZMod 4) (u : ℝ × ℝ) :
    (∑ m : ZMod 4, rotZ4 (j + m + m) u) = 0 := by
  rw [zmod4_sum_univ]
  have hc := cosZ4_sum_diag j
  have hs := sinZ4_sum_diag j
  rw [zmod4_sum_univ] at hc hs
  apply Prod.ext
  · simp only [Prod.fst_add, Prod.fst_zero, rotZ4, LinearMap.coe_mk, AddHom.coe_mk]
    linear_combination u.1 * hc - u.2 * hs
  · simp only [Prod.snd_add, Prod.snd_zero, rotZ4, LinearMap.coe_mk, AddHom.coe_mk]
    linear_combination u.1 * hs + u.2 * hc

private def alphaGeom0 (p : ZMod 4 × ZMod 4) :
    ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ((ℝ × ℝ) × (ℝ × ℝ)) where
  toFun w := (rotZ4 (p.1 + p.2) w.1, rotZ4 (p.1 + p.2) w.2)
  map_add' w1 w2 := by ext <;> simp [map_add]
  map_smul' c w := by ext <;> simp [map_smul]

private def gammaGal0 (p : ZMod 4 × ZMod 4) :
    ((ℝ × ℝ) × (ℝ × ℝ)) →ₗ[ℝ] ((ℝ × ℝ) × (ℝ × ℝ)) where
  toFun w := (w.1, rotZ4 (p.1 + p.2) w.2)
  map_add' w1 w2 := by ext <;> simp [map_add]
  map_smul' c w := by ext <;> simp [map_smul]

private def fiberHY4 : AddSubgroup (ZMod 4 × ZMod 4) where
  carrier := {p | p.1 = 0}
  add_mem' {a b} ha hb := by change a.1 + b.1 = 0; rw [ha, hb, add_zero]
  zero_mem' := rfl
  neg_mem' {a} ha := by change -a.1 = 0; rw [ha, neg_zero]

private def fiberHZ4 : AddSubgroup (ZMod 4 × ZMod 4) where
  carrier := {p | p.1 = p.2}
  add_mem' {a b} ha hb := by change a.1 + b.1 = a.2 + b.2; rw [ha, hb]
  zero_mem' := rfl
  neg_mem' {a} ha := by change -a.1 = -a.2; rw [ha]

private theorem averaging_orthogonality
    {V : Type*} [AddCommGroup V] [Module ℝ V]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    {ι : Type} (I : Finset ι) (τ : ι → (V →ₗ[ℝ] V)) (x₁ x₂ : V)
    (hI : I.Nonempty)
    (hinv : ∀ i ∈ I, ∀ u v : V, B (τ i u) (τ i v) = B u v)
    (hfix : ∀ i ∈ I, τ i x₁ = x₁)
    (htr : (∑ i ∈ I, τ i x₂) = 0) :
    B x₁ x₂ = 0 := by
  have hterm : ∀ i ∈ I, B x₁ (τ i x₂) = B x₁ x₂ := by
    intro i hi
    calc B x₁ (τ i x₂)
      _ = B (τ i x₁) (τ i x₂) := by rw [hfix i hi]
      _ = B x₁ x₂ := hinv i hi x₁ x₂
  have hsum : (∑ i ∈ I, B x₁ (τ i x₂)) = (I.card : ℝ) * B x₁ x₂ := by
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
  have hsum0 : (∑ i ∈ I, B x₁ (τ i x₂)) = 0 := by
    rw [← map_sum (B x₁), htr, map_zero]
  rw [hsum0] at hsum
  have hcard_pos : 0 < I.card := Finset.Nonempty.card_pos hI
  have hcard_ne : (I.card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  exact (mul_eq_zero.mp hsum.symm).resolve_left hcard_ne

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
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨dotR4, alphaGeom0, gammaGal0, fiberHY4, fiberHZ4, ((1, 0), (0, 0)), ((0, 0), (1, 0)), ?_⟩
    have hsumY_x1 : ∀ j : ZMod 4, (∑ k : ZMod 4, alphaGeom0 (j, k) ((1, 0), (0, 0))) = 0 := by
      intro j
      apply Prod.ext
      · simpa [Prod.fst_sum, alphaGeom0] using rotZ4_sum_shift j (1, 0)
      · simpa [Prod.snd_sum, alphaGeom0] using rotZ4_sum_shift j (0, 0)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro u v; simp [dotR4]; ring
    · simp [dotR4]
    · simp [dotR4]
    · ext w <;> simp [alphaGeom0, rotZ4_zero]
    · intro p q
      ext w
      all_goals
        simp only [alphaGeom0, LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk]
        have hadd : (p + q).1 + (p + q).2 = (p.1 + p.2) + (q.1 + q.2) := by
          change p.1 + q.1 + (p.2 + q.2) = (p.1 + p.2) + (q.1 + q.2)
          ring
        rw [hadd, rotZ4_add, LinearMap.comp_apply]
    · rw [Fintype.sum_prod_type]; simp [hsumY_x1]
    · intro j
      apply Prod.ext
      · simpa [Prod.fst_sum, alphaGeom0] using rotZ4_sum_shift j (0, 0)
      · simpa [Prod.snd_sum, alphaGeom0] using rotZ4_sum_shift j (1, 0)
    · intro k
      apply Prod.ext
      · have : (∑ j : ZMod 4, rotZ4 (j + k) (0, 0)) = (∑ j : ZMod 4, rotZ4 (k + j) (0, 0)) :=
          Finset.sum_congr rfl (fun j _ => by rw [add_comm])
        simpa [Prod.fst_sum, alphaGeom0, this] using rotZ4_sum_shift k (0, 0)
      · have : (∑ j : ZMod 4, rotZ4 (j + k) (1, 0)) = (∑ j : ZMod 4, rotZ4 (k + j) (1, 0)) :=
          Finset.sum_congr rfl (fun j _ => by rw [add_comm])
        simpa [Prod.snd_sum, alphaGeom0, this] using rotZ4_sum_shift k (1, 0)
    · intro j
      apply Prod.ext
      · simpa [Prod.fst_sum, alphaGeom0] using rotZ4_sum_diag j (0, 0)
      · simpa [Prod.snd_sum, alphaGeom0] using rotZ4_sum_diag j (1, 0)
    · intro p u v
      simp only [dotR4, gammaGal0, LinearMap.mk₂_apply, LinearMap.coe_mk, AddHom.coe_mk]
      have hd := rotZ4_dot (p.1 + p.2) u.2 v.2
      linarith
    · intro p
      apply Prod.ext
      · rfl
      · change rotZ4 (p.1 + p.2) (0 : ℝ × ℝ) = 0
        exact map_zero _
    · intro p
      apply Prod.ext
      · change (0 : ℝ × ℝ) = rotZ4 (p.1 + p.2) (0 : ℝ × ℝ)
        exact (map_zero _).symm
      · rfl
    · intro k; rfl
    · intro htop
      have hmem : ((1 : ZMod 4), (0 : ZMod 4)) ∈ fiberHY4 := by rw [htop]; trivial
      change (1 : ZMod 4) = 0 at hmem
      exact absurd hmem (by decide)
    · intro m; rfl
    · intro htop
      have hmem : ((1 : ZMod 4), (0 : ZMod 4)) ∈ fiberHZ4 := by rw [htop]; trivial
      change (1 : ZMod 4) = 0 at hmem
      exact absurd hmem (by decide)
  · intro V _ _ B hB_symm
    have hvojta : ∀ (x₁ x₂ : V) (g η : ℝ),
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
          B (x₁ - x₂) (x₁ - x₂) = 2 ∧ (0 : ℝ) < B (x₁ - x₂) (x₁ - x₂)) := by
      intro x₁ x₂ g η hx1_pos hx2_pos hg_pos
      dsimp only
      set s1 : ℝ := Real.sqrt (B x₁ x₁)
      set s2 : ℝ := Real.sqrt (B x₂ x₂)
      set sg : ℝ := Real.sqrt g
      have hs1 : 0 < s1 := Real.sqrt_pos.mpr hx1_pos
      have hs2 : 0 < s2 := Real.sqrt_pos.mpr hx2_pos
      have hsg : 0 < sg := Real.sqrt_pos.mpr hg_pos
      have hden_pos : 0 < s1 * s2 := mul_pos hs1 hs2
      have hs1_sq : s1 ^ 2 = B x₁ x₁ := Real.sq_sqrt (le_of_lt hx1_pos)
      have hs2_sq : s2 ^ 2 = B x₂ x₂ := Real.sq_sqrt (le_of_lt hx2_pos)
      have hsg_sq : sg ^ 2 = g := Real.sq_sqrt (le_of_lt hg_pos)
      have hx1_ne : B x₁ x₁ ≠ 0 := ne_of_gt hx1_pos
      have hx2_ne : B x₂ x₂ ≠ 0 := ne_of_gt hx2_pos
      have hg_ne : g ≠ 0 := ne_of_gt hg_pos
      have hs1_ne : s1 ≠ 0 := ne_of_gt hs1
      have hs2_ne : s2 ≠ 0 := ne_of_gt hs2
      have hsg_ne : sg ≠ 0 := ne_of_gt hsg
      have hid_height : vojtaProductDivisorHeight B g (g / B x₁ x₁) (g / B x₂ x₂)
          ((1 - η) * sg / (s1 * s2)) x₁ x₂ =
          vojtaNormalizedHeight g η (pairingCosine B x₁ x₂) := by
        unfold vojtaProductDivisorHeight vojtaNormalizedHeight pairingCosine
        change (g / B x₁ x₁) * (B x₁ x₁ / g) + (g / B x₂ x₂) * (B x₂ x₂ / g) -
            2 * ((1 - η) * sg / (s1 * s2)) * B x₁ x₂ =
          2 * (1 - (1 - η) * sg * (B x₁ x₂ / (s1 * s2)))
        field_simp [hx1_ne, hx2_ne, hg_ne, hs1_ne, hs2_ne]
        ring
      refine ⟨hden_pos, ?_, hid_height, ?_, ?_, ?_⟩
      · intro hη0 hη2
        unfold vojtaDivisorSelfIntersection
        have hself : 2 * (g / B x₁ x₁) * (g / B x₂ x₂) -
            2 * g * ((1 - η) * sg / (s1 * s2)) ^ 2 =
            2 * g ^ 2 / (B x₁ x₁ * B x₂ x₂) * (η * (2 - η)) := by
          field_simp [hx1_ne, hx2_ne, hs1_ne, hs2_ne]
          rw [hsg_sq, hs1_sq, hs2_sq]
          ring
        rw [hself]
        have hpos1 : 0 < 2 * g ^ 2 / (B x₁ x₁ * B x₂ x₂) := by positivity
        have hpos2 : 0 < η * (2 - η) := mul_pos hη0 (by linarith)
        exact mul_pos hpos1 hpos2
      · intro hB0
        have hcos0 : pairingCosine B x₁ x₂ = 0 := by
          unfold pairingCosine; rw [hB0, zero_div]
        have hval2 : vojtaProductDivisorHeight B g (g / B x₁ x₁) (g / B x₂ x₂)
            ((1 - η) * sg / (s1 * s2)) x₁ x₂ = 2 := by
          rw [hid_height, hcos0]; unfold vojtaNormalizedHeight; ring
        refine ⟨hcos0, ?_, hval2, by rw [hval2]; norm_num⟩
        rw [hcos0]; exact one_div_pos.mpr hsg
      · intro hxeq hη0 hg3
        have hcos1 : pairingCosine B x₁ x₁ = 1 := by
          unfold pairingCosine
          have hss : Real.sqrt (B x₁ x₁) * Real.sqrt (B x₁ x₁) = B x₁ x₁ :=
            Real.mul_self_sqrt (le_of_lt hx1_pos)
          rw [hss]
          exact div_self hx1_ne
        refine ⟨by rw [hxeq]; exact hcos1, ?_⟩
        rw [hid_height, hxeq, hcos1, hη0]
        unfold vojtaNormalizedHeight
        change 2 * (1 - (1 - 0) * sg * 1) < 0
        have hsg_gt1 : 1 < sg := by
          have h1 : (1 : ℝ) ^ 2 < sg ^ 2 := by rw [hsg_sq]; linarith
          nlinarith
        linarith
      · intro h1 h2 hB0
        have hdiag : B (x₁ - x₂) (x₁ - x₂) = 2 := by
          rw [map_sub (B (x₁ - x₂)), B.map_sub, LinearMap.sub_apply, LinearMap.sub_apply,
              hB_symm x₂ x₁, h1, h2, hB0]
          ring
        exact ⟨hdiag, by rw [hdiag]; norm_num⟩
    refine ⟨?_, ?_, hvojta, ?_⟩
    · intro σ hinv
      refine ⟨?_, ?_⟩
      · intro x₁ x₂ hx1 hx2
        have h1 : B x₁ x₂ = -B x₁ x₂ := by
          calc B x₁ x₂
            _ = B (σ x₁) (σ x₂) := (hinv x₁ x₂).symm
            _ = B x₁ (-x₂) := by rw [hx1, hx2]
            _ = -B x₁ x₂ := map_neg (B x₁) x₂
        linarith
      · intro x₁ x₂ μ₁ μ₂ hx1 hx2 hμ
        have h1 : B x₁ x₂ = (μ₁ * μ₂) * B x₁ x₂ := by
          calc B x₁ x₂
            _ = B (σ x₁) (σ x₂) := (hinv x₁ x₂).symm
            _ = B (μ₁ • x₁) (μ₂ • x₂) := by rw [hx1, hx2]
            _ = μ₁ * (μ₂ * B x₁ x₂) := by
                rw [map_smul (B (μ₁ • x₁)), B.map_smul, LinearMap.smul_apply,
                    smul_eq_mul, smul_eq_mul]
                ring
            _ = (μ₁ * μ₂) * B x₁ x₂ := by ring
        have h2 : (1 - μ₁ * μ₂) * B x₁ x₂ = 0 := by linear_combination h1
        have hne : 1 - μ₁ * μ₂ ≠ 0 := sub_ne_zero.mpr hμ.symm
        exact (mul_eq_zero.mp h2).resolve_left hne
    · intro ι I τ x₁ x₂ hI hinv hfix htr
      exact averaging_orthogonality B I τ x₁ x₂ hI hinv hfix htr
    · intro n hn_nz hn4
      have h2g : 2 * fermatGenus n = (n - 1) * (n - 2) := by
        unfold fermatGenus
        rcases Nat.even_or_odd (n - 2) with ⟨k, hk⟩ | ⟨k, hk⟩
        · have hprod : (n - 1) * (n - 2) = 2 * ((n - 1) * k) := by rw [hk]; ring
          rw [hprod, Nat.mul_div_cancel_left _ (by decide)]
        · have hn1 : n - 1 = 2 * (k + 1) := by omega
          have hprod : (n - 1) * (n - 2) = 2 * ((k + 1) * (n - 2)) := by rw [hn1]; ring
          rw [hprod, Nat.mul_div_cancel_left _ (by decide)]
      have hg3 : 3 ≤ fermatGenus n := by
        have hge6 : 6 ≤ (n - 1) * (n - 2) :=
          Nat.mul_le_mul (by omega : 3 ≤ n - 1) (by omega : 2 ≤ n - 2)
        omega
      have hg_pos : (0 : ℝ) < (fermatGenus n : ℝ) := by
        exact_mod_cast (by omega : 0 < fermatGenus n)
      refine ⟨h2g, hg3, hg_pos, ?_⟩
      intro α_geom γ_gal G₂ _ x₁ x₂ hx1_pos hx2_pos hα0 hαadd hfibY hfibX hfibZ hγinv hγfix hγeq hGcases
      have hfull_belyi : (∑ p : ZMod n × ZMod n, α_geom p x₂) = 0 := by
        rw [Fintype.sum_prod_type]; simp [hfibY]
      let SG : Finset (ZMod n × ZMod n) :=
        (Finset.univ : Finset (ZMod n × ZMod n)).filter (fun p => p ∈ G₂)
      have hSG_geom : (∑ g ∈ SG, α_geom g x₂) = 0 := by
        have hn_real : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        have hsub_zero : ∀ (φ : ZMod n → ZMod n × ZMod n),
            (∀ m : ZMod n, φ m ∈ G₂) →
            ((∑ m : ZMod n, α_geom (φ m) x₂) = 0) →
            (∑ g ∈ SG, α_geom g x₂) = 0 := by
          intro φ hφ_mem hφ_sum
          set S : V := ∑ g ∈ SG, α_geom g x₂
          have hshift : ∀ m : ZMod n, S = ∑ g ∈ SG, α_geom (g + φ m) x₂ := by
            intro m
            refine Finset.sum_bij (fun g _ => g - φ m) ?_ ?_ ?_ ?_
            · intro g hg
              simp only [SG, Finset.mem_filter, Finset.mem_univ, true_and] at hg ⊢
              exact G₂.sub_mem hg (hφ_mem m)
            · intro g1 _ g2 _ h; exact sub_left_inj.mp h
            · intro g hg
              refine ⟨g + φ m, ?_, by abel⟩
              simp only [SG, Finset.mem_filter, Finset.mem_univ, true_and] at hg ⊢
              exact G₂.add_mem hg (hφ_mem m)
            · intro g _; have : g - φ m + φ m = g := by abel
              rw [this]
          have hnsum : (∑ m : ZMod n, S) = 0 := by
            calc (∑ m : ZMod n, S)
              _ = ∑ m : ZMod n, ∑ g ∈ SG, α_geom (g + φ m) x₂ :=
                  Finset.sum_congr rfl (fun m _ => hshift m)
              _ = ∑ g ∈ SG, ∑ m : ZMod n, α_geom (g + φ m) x₂ := Finset.sum_comm
              _ = ∑ g ∈ SG, (α_geom g) (∑ m : ZMod n, α_geom (φ m) x₂) := by
                  refine Finset.sum_congr rfl (fun g _ => ?_)
                  rw [map_sum]
                  refine Finset.sum_congr rfl (fun m _ => ?_)
                  rw [hαadd g (φ m), LinearMap.comp_apply]
              _ = ∑ g ∈ SG, (α_geom g) 0 :=
                  Finset.sum_congr rfl (fun g _ => by rw [hφ_sum])
              _ = 0 := by simp
          have hconst : (∑ m : ZMod n, S) = (n : ℝ) • S := by
            rw [Finset.sum_const, Finset.card_univ, ZMod.card n, ← Nat.cast_smul_eq_nsmul ℝ n S]
          rw [hconst] at hnsum
          exact (smul_eq_zero.mp hnsum).resolve_left hn_real
        rcases hGcases with htop | hY | hX | hZ
        · have hSG_univ : SG = Finset.univ := by ext p; simp [SG, htop]
          rw [hSG_univ]; exact hfull_belyi
        · exact hsub_zero (fun k => (0, k)) hY (hfibY 0)
        · exact hsub_zero (fun j => (j, 0)) hX (hfibX 0)
        · refine hsub_zero (fun m => (m, m)) hZ ?_
          simpa using hfibZ 0
      have hSG_gal : (∑ g ∈ SG, γ_gal g x₂) = 0 := by
        have hcongr : (∑ g ∈ SG, γ_gal g x₂) = ∑ g ∈ SG, α_geom g x₂ :=
          Finset.sum_congr rfl (fun g hg => hγeq g ((Finset.mem_filter.mp hg).2))
        rw [hcongr, hSG_geom]
      have hSG_ne : SG.Nonempty := ⟨0, by simp [SG, G₂.zero_mem]⟩
      have hB0 : B x₁ x₂ = 0 :=
        averaging_orthogonality B SG γ_gal x₁ x₂ hSG_ne
          (fun g hg u v => hγinv g ((Finset.mem_filter.mp hg).2) u v)
          (fun g hg => hγfix g ((Finset.mem_filter.mp hg).2))
          hSG_gal
      have hv0 := hvojta x₁ x₂ (fermatGenus n : ℝ) 0 hx1_pos hx2_pos hg_pos
      refine ⟨hfull_belyi, hSG_gal, hB0, hv0.1, (hv0.2.2.2.1 hB0).1, (hv0.2.2.2.1 hB0).2.1, ?_⟩
      intro η
      have hv := hvojta x₁ x₂ (fermatGenus n : ℝ) η hx1_pos hx2_pos hg_pos
      exact ⟨hv.2.1, (hv.2.2.2.1 hB0).2.2.1, (hv.2.2.2.1 hB0).2.2.2⟩
  · refine ⟨?_, ?_⟩
    · refine ⟨fun i => if i = 0 then 1 else 0,
              fun _ => 0,
              fun i => if i = 0 then 0 else 1, ?_, ?_⟩
      · intro i
        fin_cases i
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        · exact Or.inl ⟨rfl, rfl⟩
      · exact ⟨0, Or.inl (by decide)⟩
    · intro p hprime hp5 ι va vb vc G₂ hcop hne hG
      have hp_a : ∀ i, va i ≠ 0 → vb i = 0 ∧ vc i = 0 := by
        intro i h
        rcases hcop i with ⟨h1, _⟩ | ⟨h1, _⟩ | ⟨h1, h2⟩
        · exact absurd h1 h
        · exact absurd h1 h
        · exact ⟨h1, h2⟩
      have hp_b : ∀ i, vb i ≠ 0 → va i = 0 ∧ vc i = 0 := by
        intro i h
        rcases hcop i with ⟨_, h2⟩ | ⟨h1, h2⟩ | ⟨h1, _⟩
        · exact absurd h2 h
        · exact ⟨h1, h2⟩
        · exact absurd h1 h
      have hp_c : ∀ i, vc i ≠ 0 → va i = 0 ∧ vb i = 0 := by
        intro i h
        rcases hcop i with ⟨h1, h2⟩ | ⟨_, h2⟩ | ⟨_, h2⟩
        · exact ⟨h1, h2⟩
        · exact absurd h2 h
        · exact absurd h2 h
      have hrel_a : (∃ i, va i ≠ 0) →
          ∀ c₁ c₂ : ZMod p, (∀ i, c₁ * (va i - vc i) + c₂ * (vb i - vc i) = 0) → c₁ = 0 := by
        rintro ⟨i, hi⟩ c₁ c₂ hrel
        have ⟨hb0, hc0⟩ := hp_a i hi
        have h := hrel i
        rw [hb0, hc0, sub_zero, sub_zero, mul_zero, add_zero] at h
        exact (mul_eq_zero.mp h).resolve_right hi
      have hrel_b : (∃ i, vb i ≠ 0) →
          ∀ c₁ c₂ : ZMod p, (∀ i, c₁ * (va i - vc i) + c₂ * (vb i - vc i) = 0) → c₂ = 0 := by
        rintro ⟨i, hi⟩ c₁ c₂ hrel
        have ⟨ha0, hc0⟩ := hp_b i hi
        have h := hrel i
        rw [ha0, hc0, sub_zero, sub_zero, mul_zero, zero_add] at h
        exact (mul_eq_zero.mp h).resolve_right hi
      have hrel_c : (∃ i, vc i ≠ 0) →
          ∀ c₁ c₂ : ZMod p, (∀ i, c₁ * (va i - vc i) + c₂ * (vb i - vc i) = 0) → c₁ + c₂ = 0 := by
        rintro ⟨i, hi⟩ c₁ c₂ hrel
        have ⟨ha0, hb0⟩ := hp_c i hi
        have h := hrel i
        have h2 : (c₁ + c₂) * vc i = 0 := by
          rw [ha0, hb0] at h
          linear_combination -h
        exact (mul_eq_zero.mp h2).resolve_right hi
      by_cases hA : ∃ i, va i ≠ 0
      · by_cases hB : ∃ i, vb i ≠ 0
        · left; ext g; simp only [AddSubgroup.mem_top, iff_true]; rw [hG]
          intro c₁ c₂ hrel
          rw [hrel_a hA c₁ c₂ hrel, hrel_b hB c₁ c₂ hrel]; ring
        · by_cases hC : ∃ i, vc i ≠ 0
          · left; ext g; simp only [AddSubgroup.mem_top, iff_true]; rw [hG]
            intro c₁ c₂ hrel
            have hc1 : c₁ = 0 := hrel_a hA c₁ c₂ hrel
            have hc12 : c₁ + c₂ = 0 := hrel_c hC c₁ c₂ hrel
            have hc2 : c₂ = 0 := by linear_combination hc12 - hc1
            rw [hc1, hc2]; ring
          · right; right; left; intro j; rw [hG]; intro c₁ c₂ hrel
            rw [hrel_a hA c₁ c₂ hrel]; ring
      · by_cases hB : ∃ i, vb i ≠ 0
        · by_cases hC : ∃ i, vc i ≠ 0
          · left; ext g; simp only [AddSubgroup.mem_top, iff_true]; rw [hG]
            intro c₁ c₂ hrel
            have hc2 : c₂ = 0 := hrel_b hB c₁ c₂ hrel
            have hc12 : c₁ + c₂ = 0 := hrel_c hC c₁ c₂ hrel
            have hc1 : c₁ = 0 := by linear_combination hc12 - hc2
            rw [hc1, hc2]; ring
          · right; left; intro k; rw [hG]; intro c₁ c₂ hrel
            rw [hrel_b hB c₁ c₂ hrel]; ring
        · have hC : ∃ i, vc i ≠ 0 := by
            rcases hne with ⟨i, ha | hb | hc⟩
            · exact absurd ⟨i, ha⟩ hA
            · exact absurd ⟨i, hb⟩ hB
            · exact ⟨i, hc⟩
          right; right; right; intro m; rw [hG]; intro c₁ c₂ hrel
          have hc12 : c₁ + c₂ = 0 := hrel_c hC c₁ c₂ hrel
          linear_combination m * hc12


end ResearchProofs.Projects.NoGoCores
