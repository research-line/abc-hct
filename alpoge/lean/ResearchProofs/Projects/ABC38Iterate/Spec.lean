import ResearchProofs.Projects.ABC38Bridge.Spec

set_option autoImplicit false

noncomputable section

namespace ABC38Iterate

open AbcInequalityRationals.AbcStatement

def Diagram (h R : ℝ) (j : ℕ) (H D L J : ℕ → ℝ) : Prop :=
  H 0 = h ∧ D 0 ≤ R ∧ 0 ≤ L 0 ∧
  ∀ r : ℕ, r < j →
    3 / 2 * H r - 16 ≤ H (r+1) ∧ H (r+1) ≤ 3 / 2 * H r + 16 ∧
    0 ≤ J r ∧ J r ≤ H r / 2 + 1 ∧ D (r+1) = D r + J r ∧
    L r / 2 + 2 / 3 * J r ≤ L (r+1)

def Y (H D L : ℕ → ℝ) (j : ℕ) : ℝ := 5 / 3 * H j - 2 * D j + L j

def Iteration : Prop :=
  ∀ h R : ℝ, ∀ (j : ℕ) (H D L J : ℕ → ℝ),
    Diagram h R j H D L J →
    h - R - 17 * j ≤ H j - D j ∧
    2 * (h - R) - h / (3 * 2 ^ j) - 34 * j ≤ Y H D L j ∧
    (0 ≤ h → H j + 32 ≤ (2 : ℝ) ^ j * (h + 32))

def Slice (n : ℕ) (A h R : ℝ) : Prop :=
  ∃ (j : ℕ) (H D L J : ℕ → ℝ), j ≤ n ∧
    (n : ℝ) + 1 ≤ (2 : ℝ) ^ j ∧ (2 : ℝ) ^ j ≤ 2 * (n + 1 : ℝ) ∧
    Diagram h R j H D L J ∧
    Y H D L j ≤ A + 54 + 8 * j + 2 * Real.log (1+h) +
      (D j + 6 + 3 * j) / (16 * (n + 1 : ℝ) ^ 2)

def Input (A : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, 0 ≤ A n ∧
    ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
      32 < Real.log c → Slice n (A n) (Real.log c)
        (Real.log (naturalRadical (a*b*c)))

def Bound (A : ℕ → ℝ) : Prop :=
  ∀ (n a b c : ℕ), 0 < a → 0 < b → a.Coprime b → a + b = c →
    Real.log c ≤ (1 + 1 / (n + 1 : ℝ)) * Real.log (naturalRadical (a*b*c)) +
      A n + 100 * (n + 1 : ℝ)

def Budget (A : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, A n + 100 * (n + 1 : ℝ) ≤ Real.log (tower 3 (12*n+90) : ℕ)

def Claim : Prop := Iteration ∧
  (∀ A : ℕ → ℝ, Input A → Bound A) ∧
  (∀ A : ℕ → ℝ, Input A → Budget A → AbcInequalityRationals.Statement)

end ABC38Iterate

end