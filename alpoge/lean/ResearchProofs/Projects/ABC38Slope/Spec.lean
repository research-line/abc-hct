import Mathlib

set_option autoImplicit false

noncomputable section

namespace ABC38Slope

def gap (e : ℕ) : ℝ := 1 / 2 - 1 / (e : ℝ)

def volume (a b c d : ℕ) : ℝ :=
  gap a + gap b + gap c + gap d

def degree (a b c d : ℕ) : ℝ :=
  1 - (1 / (a : ℝ)^2 + 1 / (b : ℝ)^2 + 1 / (c : ℝ)^2 + 1 / (d : ℝ)^2)

def edge (a b c d : ℕ) : ℝ :=
  if (a = 2 ∧ b = 2) ∨ (c = 2 ∧ d = 2) then 1 / 4 else 1

def price (A B y : ℝ) : ℝ := A * (1 - y) + 3 * B * y^2

def mean (a b c d : ℕ) (u v w : ℝ) : ℝ :=
  let A := volume a b c d
  (price A (edge a b c d) u + price A (edge a c b d) v +
    price A (edge a d b c) w) / 3

def LowerBound : Prop :=
  ∀ a b c d : ℕ, 2 ≤ a → 2 ≤ b → 2 ≤ c → 2 ≤ d →
    ∀ u v w : ℝ, (17 : ℝ) / 15 * degree a b c d ≤ mean a b c d u v w

def Optimal : Prop :=
  ∀ k : ℝ, (∀ a b c d : ℕ, 2 ≤ a → 2 ≤ b → 2 ≤ c → 2 ≤ d →
    ∀ u v w : ℝ, k * degree a b c d ≤ mean a b c d u v w) → k ≤ 17 / 15

def Claim : Prop := LowerBound ∧ Optimal

end ABC38Slope

end
