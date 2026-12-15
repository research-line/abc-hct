import ResearchProofs.Projects.ABC39Index.LadderProof

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ResearchProofs.Projects.ABCForensicVojta

open ResearchProofs.Projects.ABCForensicLadder
open EffectiveFaltingsCosets.Arithmetic
open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm
open EffectiveFaltingsCosets.Arithmetic.VojtaEffective

def Target : Prop :=
  (∀ b : ℕ, baseBound BoundConstants.constantZero blockSize b + 300 ≤
    (fun z : ℕ => 2 ^ z)^[56] (b + 100001)) ∧
  (∀ b : ℕ, (fun z : ℕ => 2 ^ z)^[56] (b + 100001) < ack 4 (b + 300)) ∧
  IterationBound 4 (baseBound BoundConstants.constantZero blockSize) ∧
  (∀ b : ℕ, baseBound BoundConstants.constantZero blockSize b ≤ ack 5 (b + 5)) ∧
  (∀ j : ℕ, Computable (jump^[j] vojtaConst)) ∧
  (∀ j b : ℕ, jump^[j] vojtaConst b ≤ ack (12 + j) (b + 5))

end ResearchProofs.Projects.ABCForensicVojta
end
