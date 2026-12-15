import ResearchProofs.Projects.ABC38Price.Spec

set_option autoImplicit false

noncomputable section

namespace ABC38Checks

def weight (m : ℕ) : ℝ :=
  (if 2 ∣ m then (2 : ℝ) else 1) * (if 3 ∣ m then (3 : ℝ) else 1) / 9

def mean (m : ℕ) : ℝ :=
  (weight m + 3 * (if 3 ∣ m then weight (m / 3) else weight m / 3)) / 4

def cost (e : ℝ) (m : ℕ) : ℝ :=
  2 * (1 - 1/e) + ABC38Price.price (e * (m : ℝ)) / e

def FourClasses : Prop :=
  (∀ m : ℕ, 0 < m →
    weight (6*m) = 2/3 ∧ weight m / 2 ≤ mean m ∧
    cost 1 m ≤ 2 - weight m ∧ (¬ 3 ∣ m → cost 3 m ≤ 2 - weight m)) ∧
  (∀ U : ℕ → ℝ,
    (∀ m n : ℕ, 0 < m → 0 < n → (2 ∣ m ↔ 2 ∣ n) → (3 ∣ m ↔ 3 ∣ n) → U m = U n) →
    (∀ m : ℕ, 0 < m → cost 1 m ≤ 2 - U m) →
    ∀ m : ℕ, 0 < m → U m ≤ weight m)

def X (b t : ℝ) := b * (1-b) + t^2
def Y (b t : ℝ) := t * (1-2*b)

def Covers (Z : ℝ → ℝ → Prop) (q : ℝ) : Prop :=
  ∀ b t : ℝ, Z b t → ∃ d u : ℝ, Z d u ∧ X b t = X d u ∧ Y b t = q * Y d u

def Criterion : Prop :=
  ∀ (Z : ℝ → ℝ → Prop) (q : ℝ), 0 < q → q < 1 →
    (∀ b t : ℝ, Z b t → 0 ≤ b ∧ b ≤ 1 ∧ t ≠ 0) →
    (Covers Z q ↔ ∀ b t : ℝ, Z b t → b = 1/2)

def Claim : Prop := FourClasses ∧ Criterion

end ABC38Checks

end