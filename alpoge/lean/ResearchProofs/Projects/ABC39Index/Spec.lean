import ResearchProofs.Projects.ABC39Index.F12

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ABC39Index
open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm
open EffectiveFaltingsCosets.Arithmetic.VojtaEffective

def Target : Prop :=
  ∀ j b : ℕ,
    ack (10 + j) (b + 5) < jump^[j] vojtaConst b ∧
    jump^[j] vojtaConst b ≤ ack (11 + j) (b + 5) ∧
    (∀ m : ℕ, jump^[j] vojtaConst b ≤ ack m (b + 5) ↔ 11 + j ≤ m)

end ABC39Index
end
