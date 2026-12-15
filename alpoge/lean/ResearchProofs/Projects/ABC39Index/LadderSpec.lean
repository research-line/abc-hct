import ResearchProofs.Projects.ABC39Index.F12

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ResearchProofs.Projects.ABCForensicLadder

open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm

def IterationBound (m : ℕ) (G : ℕ → ℕ) : Prop :=
  ∀ b : ℕ, G b + 300 ≤ (ack m)^[2] (b + 300)

def Target : Prop :=
  (∀ m : ℕ, 4 ≤ m → Monotone (ack m) ∧ (∀ b : ℕ, b + 1 ≤ ack m b) ∧
    (∀ b : ℕ, ack m b ≤ ack m (b + 5)) ∧ ack (m+1) (1 + 5) < jump (ack m) 1) ∧
  (∀ (m : ℕ) (G : ℕ → ℕ), 4 ≤ m → IterationBound m G → IterationBound (m + 1) (jump G)) ∧
  (∀ (m : ℕ) (G : ℕ → ℕ), 4 ≤ m → IterationBound m G →
    ∀ j b : ℕ, jump^[j] G b ≤ ack (m + 1 + j) (b + 5))

end ResearchProofs.Projects.ABCForensicLadder
end
