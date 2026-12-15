import ResearchProofs.Projects.ABC39Index.Spec
import ResearchProofs.Projects.ABC39Index.VojtaProof

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ABC39Index
open EffectiveFaltingsCosets.Arithmetic
open EffectiveFaltingsCosets.Arithmetic.BoundConstants
open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm
open EffectiveFaltingsCosets.Arithmetic.VojtaEffective
open ResearchProofs.Projects.ABCForensicLadder
open ResearchProofs.Projects.ABCForensicVojta
open Function

/-- Return the inferred proposition, without pretty-printing it. -/
def inferred {P : Prop} (_ : P) : Prop := P
theorem projectionParity (h : EffectiveFaltingsCosets.Statement) :
    And (inferred h.1.1 = inferred exactAlgorithm)
        (inferred h.1.2.1 = inferred exactPrice) :=
  And.intro rfl rfl

theorem targetRecheck :
    (∀ j : ℕ, Computable (jump^[j] vojtaConst)) ∧
    (∀ j b : ℕ, jump^[j] vojtaConst b ≤ ack (12 + j) (b + 5)) :=
  ⟨exactAlgorithm, exactPrice⟩

theorem jumpFormula (G : ℕ → ℕ) (b : ℕ) :
    EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm.jump G b =
      G^[G^[99] b] b := rfl
theorem initialFormula : vojtaConst = jump^[7] (baseBound constantZero blockSize) := rfl

lemma pow23 (n : ℕ) : 2^(n+4) ≤ 3^(n+3) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n.succ + 4 = n+4+1 by omega, show n.succ+3 = n+3+1 by omega,
        pow_succ _ (n+4), pow_succ _ (n+3)]
    exact Nat.mul_le_mul ih (by decide)

lemma baseAtZero (B u : ℕ → ℕ) : 5 ≤ baseBound B u 0 := by
  simp only [baseBound, zero_add, Finset.sum_range_one]
  have h : 1 ≤ (B (u 0)+1)*(u 0+1) := Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)
  exact Nat.add_le_add_left h 4

lemma initialLower (b : ℕ) : ack 3 b ≤ initial b := by
  rw [ack_three]
  cases b with
  | zero => exact baseAtZero constantZero blockSize
  | succ n =>
    have h : 2^(n.succ+3) ≤ (n.succ+2)^(n.succ+2) :=
      (pow23 n).trans (Nat.pow_le_pow_left (by omega) (n+3))
    exact ((Nat.sub_le _ 3).trans h).trans (Nat.le_add_right _ _)

lemma compareIter {m : ℕ} {G : ℕ → ℕ} (h : ∀ b, ack m b ≤ G b) (b r : ℕ) :
    (ack m)^[r] b ≤ G^[r] b := by
  induction r with
  | zero => exact le_rfl
  | succ r ih =>
    rw [iterate_succ_apply', iterate_succ_apply']
    exact (ack_mono_right m ih).trans (h _)

lemma lowerJump {m : ℕ} {G : ℕ → ℕ} (h : ∀ b, ack m b ≤ G b) (b : ℕ) :
    ack (m+1) (b+5) < jump G b := by
  let N := G^[99] b
  have hn : b+99 ≤ N :=
    le_trans (Nat.add_le_add_left (Nat.le_mul_of_pos_left 99 (Nat.succ_pos m)) b)
      ((iterLower m b 99).trans (compareIter h b 99))
  have hg : 1 ≤ G b := (ack_pos m b).trans_le (h b)
  rw [ackAsIter]
  calc
    (ack m)^[b+5+1] 1 < (ack m)^[N-1] 1 := strictly m 1 (by omega)
    _ ≤ (ack m)^[N-1] (G b) := ((ack_mono_right m).iterate (N-1)) hg
    _ ≤ G^[N-1] (G b) := compareIter h (G b) (N-1)
    _ = G^[N] b := by rw [← iterate_succ_apply, show (N-1).succ=N by omega]
    _ = jump G b := rfl

lemma lowerAll (r b : ℕ) : ack (3+r) b ≤ jump^[r] initial b := by
  induction r generalizing b with
  | zero => exact initialLower b
  | succ r ih =>
    rw [iterate_succ_apply']
    exact (ack_mono_right (3+r+1) (Nat.le_add_right b 5)).trans (lowerJump ih b).le

lemma lower (j b : ℕ) : ack (10+j) (b+5) < jump^[j] vojtaConst b := by
  have h := lowerJump (lowerAll (j+6)) b
  rw [← iterate_succ_apply' jump (j+6), show (j+6).succ=j+7 by omega,
      iterate_add_apply, show 3+(j+6)+1 = 10+j by omega] at h
  exact h

lemma firstLarge (b : ℕ) : baseBound constantZero blockSize b + 10000 ≤
    (fun z : ℕ => 2 ^ z)^[56] (b + 100001) := by
  let f := fun j => (constantZero (blockSize j) + 1) * (blockSize j + 1)
  have z1 := Fits.literal b 1 (by decide)
  have z2 := Fits.literal b 2 (by decide)
  have hsum : ∑ j ∈ Finset.range (b+1), f j ≤ (b+1) * tier b 53 := by
    simpa only [Finset.card_range, smul_eq_mul] using
      Finset.sum_le_card_nsmul (Finset.range (b+1)) f (tier b 53) (by
        intro j hj
        have h := blockLevel b j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
        exact (((zeroLevel h).add z1).mul (h.add z1)).le)
  have hb : Fits b 0 b := ⟨Nat.le_add_right _ _⟩
  have hs : Fits b 54 (∑ j ∈ Finset.range (b+1), f j) :=
    ⟨hsum.trans ((hb.add z1).mul (show Fits b 53 (tier b 53) from ⟨le_rfl⟩)).le⟩
  exact ((((hb.add z2).power (hb.add z2)).add hs).add (Fits.literal b 10000 (by decide))).le

lemma tier57 (b i : ℕ) : tier b i ≤ (ack 3)^[i+1] (b+10000) := by
  induction i with
  | zero =>
    have h : 100001 ≤ ack 3 14 := by rw [ack_three]; decide
    have hh := h.trans (ack_mono_right 3 (show 14 ≤ 10000 by decide))
    exact (Nat.add_le_add_left hh b).trans ((ack_strictMono_right 3).add_le_nat b 10000)
  | succ i ih =>
    rw [tierNext, iterate_succ_apply' _ (i+1)]
    exact (threeLower _).trans (ack_mono_right 3 ih)

def Bound (m c : ℕ) (G : ℕ → ℕ) : Prop :=
  ∀ b : ℕ, G b + 10000 ≤ (ack m)^[c] (b+10000)

lemma start57 : Bound 3 57 initial := fun b => (firstLarge b).trans (tier57 b 56)

lemma fourSteps {m : ℕ} (hm : 3 ≤ m) (r : ℕ) :
    1 + 4*r ≤ (ack m)^[r] 1 :=
  le_trans (Nat.add_le_add_left (Nat.mul_le_mul_right r (show 4 ≤ m+1 by omega)) 1)
    (iterLower m 1 r)

lemma paid57 {m : ℕ} {G : ℕ → ℕ} (h : Bound m 57 G) (r b : ℕ) :
    G^[r] b + 10000 ≤ (ack m)^[57*r] (b+10000) := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [iterate_succ_apply', show 57*r.succ = 57 + 57*r by omega, iterate_add_apply]
    exact (h _).trans (((ack_mono_right m).iterate 57) ih)

lemma pre57 {m : ℕ} {G : ℕ → ℕ} (hm : 3 ≤ m) (h : Bound m 57 G)
    (b : ℕ) : G^[99] b + 10000 ≤ (ack m)^[b+9999] 1 := by
  have ht : b + 10000 ≤ (ack m)^[b+4356] 1 :=
    le_trans (by omega) (fourSteps hm (b+4356))
  have hs := ((ack_mono_right m).iterate (57*99)) ht
  rw [← iterate_add_apply, show 57*99+(b+4356) = b+9999 by omega] at hs
  exact (paid57 h 99 b).trans hs

lemma numerical57 (N b U : ℕ) (hN : N + 10000 ≤ U) (hv : 1 + 4*(b+9999) ≤ U) :
    57*N + (b+10000) ≤ 58*U := by
  have hn : N ≤ U := Nat.le_trans (Nat.le_add_right N 10000) hN
  have hb : b+10000 ≤ U := by
    calc
      b+10000 = 1 + (b+9999) := Nat.add_comm _ 1
      _ ≤ 1 + 4*(b+9999) := Nat.add_le_add_left (Nat.le_mul_of_pos_left _ (by decide)) _
      _ ≤ U := hv
  calc
    _ ≤ 57*U + U := Nat.add_le_add (Nat.mul_le_mul_left 57 hn) hb
    _ = 58*U := (Nat.succ_mul 57 U).symm

lemma charge57 {m : ℕ} {G : ℕ → ℕ} (hm : 3 ≤ m) (h : Bound m 57 G)
    (b : ℕ) : 57 * G^[99] b + (b+10000) ≤ ack (m+1) (b+10000) := by
  let U := (ack m)^[b+9999] 1
  have hN : G^[99] b + 10000 ≤ U := pre57 hm h b
  have hv : 1 + 4*(b+9999) ≤ U := fourSteps hm _
  have hx : 58 * U ≤ U^2 := by
    rw [sq]
    exact Nat.mul_le_mul_right _ (by omega)
  rw [ackAsIter, show b+10000+1 = 2+(b+9999) by omega, iterate_add_apply]
  change 57 * G^[99] b + (b+10000) ≤ ack m (ack m U)
  calc
    _ ≤ 58 * U := numerical57 _ _ _ hN hv
    _ ≤ U^2 := hx
    _ ≤ 2^U := squareCost U (by omega)
    _ ≤ ack 3 U := threeLower _
    _ ≤ ack m U := ack_mono_left _ hm
    _ ≤ ack m (ack m U) := (lt_ack_right _ _).le

lemma step57 (m : ℕ) (G : ℕ → ℕ) (hm : 3 ≤ m) (h : Bound m 57 G) :
    Bound (m+1) 2 (jump G) := by
  intro b
  let N := G^[99] b
  have ht : b+10000 ≤ (ack m)^[b+10000] 1 := le_trans (by omega) (fourSteps hm (b+10000))
  have hs := ((ack_mono_right m).iterate (57*N)) ht
  rw [← iterate_add_apply] at hs
  have hn : 57*N+(b+10000) ≤ ack (m+1) (b+10000) + 1 :=
    (charge57 hm h b).trans (Nat.le_succ _)
  change G^[N] b + 10000 ≤ ack (m+1) (ack (m+1) (b+10000))
  rw [ackAsIter m (ack (m+1) (b+10000))]
  exact ((paid57 h N b).trans hs).trans ((strictly m 1).monotone hn)

lemma seedFourBig : 10000 ≤ ack 4 1 := by
  rw [ack_succ_succ 3 0, ack_succ_zero 3, ack_three, ack_three]
  decide

lemma extract2 {m : ℕ} {G : ℕ → ℕ} (hm : 4 ≤ m) (h : Bound m 2 G)
    (b : ℕ) : G b ≤ ack (m+1) (b+5) := by
  have hm1 : 10000 ≤ ack m 1 := seedFourBig.trans (ack_mono_left 1 hm)
  have hb : b + 10000 ≤ (ack m)^[b+4] 1 := by
    rw [iterate_succ_apply]
    have ht := iterLower m (ack m 1) (b+3)
    have hu := Nat.mul_le_mul_right (b+3) (show 1 ≤ m+1 by omega)
    omega
  have hs := ((ack_mono_right m).iterate 2) hb
  rw [← iterate_add_apply, show 2+(b+4)=b+5+1 by omega, ← ackAsIter] at hs
  exact (Nat.le_add_right _ 10000).trans ((h b).trans hs)

lemma weaken57 {m : ℕ} {G : ℕ → ℕ} (h : Bound m 2 G) : Bound m 57 G :=
  fun b => (h b).trans ((strictly m (b+10000)).monotone (show 2 ≤ 57 by decide))

lemma round57 (r : ℕ) : Bound (3+r) 57 (jump^[r] initial) := by
  induction r with
  | zero => exact start57
  | succ r ih =>
    rw [iterate_succ_apply']
    exact weaken57 (step57 (3+r) _ (by omega) ih)

lemma upper (j b : ℕ) : jump^[j] vojtaConst b ≤ ack (11+j) (b+5) := by
  have h := step57 _ _ (by omega : 3 ≤ 3+(j+6)) (round57 (j+6))
  have hs := extract2 (by omega) h b
  rw [← iterate_succ_apply' jump (j+6), show (j+6).succ=j+7 by omega,
      iterate_add_apply, show 3+(j+6)+1+1 = 11+j by omega] at hs
  exact hs

theorem sharp : ABC39Index.Target := by
  intro j b
  refine ⟨lower j b, upper j b, ?_⟩
  intro m
  constructor
  · intro hm
    have hc : 10+j < m := ack_lt_iff_left.mp (lt_of_lt_of_le (lower j b) hm)
    omega
  · intro hm
    exact (upper j b).trans (ack_mono_left _ hm)

end ABC39Index
end
