import ResearchProofs.Projects.ABC38Bridge.Spec

set_option autoImplicit false

noncomputable section

namespace ABC38Price

open AbcInequalityRationals.AbcStatement

def rho (g : ℕ) (s : ℝ) : ℝ := if 3 * s ≤ g - 1 then 3 * s else 2 * g - 2 - (g - 1) ^ 2 / (3 * s)

def price (t : ℝ) : ℝ := rho 2 (3 / t)

def old (i e m : ℝ) : ℝ :=
  2 * (1 - 1 / e) + price (e * m / (2 * i)) / e

def Prices : Prop :=
  (∀ i e m : ℝ, 0 < i → 0 < e → e ≤ 6 * i → 1 ≤ m →
      old i e m ≤ 2 - 1 / (18 * i)) ∧
  (∀ e f m : ℝ, 0 < e → e ≤ 6 → 0 < f → f ≤ 18 → 1 ≤ m →
      (old 1 e m + 3 * old 3 f m) / 4 ≤ 71 / 36) ∧
  (∀ m n : ℝ, 1 ≤ m → 1 ≤ n →
      (price (12 * m) + price (3 * n)) / 8 ≤ 29 / 96)

def Comparison (h R A : ℝ) : Prop :=
  ∃ (B X : ℝ), 0 ≤ B ∧ B ≤ 2 * h ∧
    5 / 2 * h - 63 - 2 * Real.log (1 + h) ≤ X ∧
    X ≤ 71 / 36 * R + 29 / 96 * B + 18 +
      (R + 1 / 4 * B + 9) / 2048 + A

def Input (A : ℝ) : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
    Comparison (Real.log c) (Real.log (naturalRadical (a * b * c))) A

def PaidPrefix : Prop :=
  ∀ A : ℝ, 0 ≤ A →
    A + 90 + 2 * Real.log 4096 ≤ Real.log (tower 3 90 : ℕ) →
    Input A →
    ∀ n : ℕ, n ≤ 23 →
      NaturalInequalityAt (1 / (n + 1)) (tower 3 (12 * n + 90) : ℕ)

def Claim : Prop := Prices ∧ PaidPrefix

end ABC38Price

end
