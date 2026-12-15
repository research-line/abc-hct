import ResearchProofs.Projects.ABC39Index.LadderSpec

set_option autoImplicit false
set_option relaxedAutoImplicit false

noncomputable section
namespace ResearchProofs.Projects.ABCForensicLadder
open EffectiveFaltingsCosets.Arithmetic.VojtaInequality.EffectiveForm
open Function

lemma ackAsIter (m n : ℕ) : ack (m+1) n = (ack m)^[n+1] 1 := by
  induction n with
  | zero => rw [ack_succ_zero]; rfl
  | succ n ih => rw [ack_succ_succ, ih, iterate_succ_apply' _ (n+1)]

lemma iterLower (m x r : ℕ) : x + (m+1)*r ≤ (ack m)^[r] x := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [iterate_succ_apply', Nat.mul_succ]
    have h := add_add_one_le_ack m ((ack m)^[r] x)
    omega

lemma strictly (m x : ℕ) : StrictMono (fun r : ℕ => (ack m)^[r] x) := by
  apply strictMono_nat_of_lt_succ
  intro r
  change (ack m)^[r] x < (ack m)^[r+1] x
  rw [iterate_succ_apply']
  exact lt_ack_right _ _

lemma counterexample (m : ℕ) (_hm : 4 ≤ m) :
    Monotone (ack m) ∧ (∀ b : ℕ, b + 1 ≤ ack m b) ∧
    (∀ b : ℕ, ack m b ≤ ack m (b+5)) ∧ ack (m+1) (1+5) < jump (ack m) 1 := by
  refine ⟨ack_mono_right m, fun b => lt_ack_right m b,
    fun b => ack_mono_right m (by omega), ?_⟩
  rw [ackAsIter, jump]
  apply (strictly m 1)
  have := iterLower m 1 99
  omega

lemma stepLower {m : ℕ} (hm : 4 ≤ m) (r : ℕ) :
    1 + 4*r ≤ (ack m)^[r] 1 := by
  exact le_trans (Nat.add_le_add_left (Nat.mul_le_mul_right r (show 4 ≤ m+1 by omega)) 1)
    (iterLower m 1 r)

lemma twice {m : ℕ} (hm : 4 ≤ m) (v : ℕ) : 2*v+3 ≤ ack m v := by
  rw [← ack_two]
  exact ack_mono_left _ (by omega)

lemma iterPaid {m : ℕ} {G : ℕ → ℕ} (h : IterationBound m G) (r b : ℕ) :
    G^[r] b + 300 ≤ (ack m)^[2*r] (b+300) := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [iterate_succ_apply', show 2*r.succ = 2 + 2*r by omega, iterate_add_apply]
    exact (h _).trans (((ack_mono_right m).iterate 2) ih)

lemma preiteration {m : ℕ} {G : ℕ → ℕ} (hm : 4 ≤ m) (h : IterationBound m G)
    (b : ℕ) : G^[99] b + 300 ≤ (ack m)^[b+299] 1 := by
  have ht : b + 300 ≤ (ack m)^[b+101] 1 :=
    le_trans (by omega) (stepLower hm (b+101))
  have hs := ((ack_mono_right m).iterate (2*99)) ht
  rw [← iterate_add_apply, show 2*99+(b+101) = b+299 by omega] at hs
  exact (iterPaid h 99 b).trans hs

lemma chargeNat (N b U x y : ℕ) (hN : N + 300 ≤ U) (hv : 1 + 4*(b+299) ≤ U)
    (hx : 2*U+3 ≤ x) (hy : 2*x+3 ≤ y) : 2*N+(b+300) ≤ y := by
  linarith only [hN,hv,hx,hy,Nat.zero_le b]

lemma charge {m : ℕ} {G : ℕ → ℕ} (hm : 4 ≤ m) (h : IterationBound m G)
    (b : ℕ) : 2 * G^[99] b + (b+300) ≤ ack (m+1) (b+300) := by
  let U := (ack m)^[b+299] 1
  have hN : G^[99] b + 300 ≤ U := preiteration hm h b
  have hv : 1 + 4 * (b+299) ≤ U := stepLower hm _
  have hx := twice hm U
  have hy := twice hm (ack m U)
  rw [ackAsIter, show b+300+1 = 2+(b+299) by omega, iterate_add_apply]
  change 2 * G^[99] b + (b+300) ≤ ack m (ack m U)
  exact chargeNat _ _ _ _ _ hN hv hx hy

lemma jumpBound (m : ℕ) (G : ℕ → ℕ) (hm : 4 ≤ m) (h : IterationBound m G) :
    IterationBound (m+1) (jump G) := by
  intro b
  let N := G^[99] b
  have ht : b+300 ≤ (ack m)^[b+300] 1 := le_trans (by omega) (stepLower hm (b+300))
  have hs := ((ack_mono_right m).iterate (2*N)) ht
  rw [← iterate_add_apply] at hs
  have hn : 2*N+(b+300) ≤ ack (m+1) (b+300) + 1 :=
    (charge hm h b).trans (Nat.le_succ _)
  change G^[N] b + 300 ≤ ack (m+1) (ack (m+1) (b+300))
  rw [ackAsIter m (ack (m+1) (b+300))]
  exact ((iterPaid h N b).trans hs).trans ((strictly m 1).monotone hn)

lemma seedFour : 300 ≤ ack 4 1 := by
  rw [ack_succ_succ 3 0, ack_succ_zero 3, ack_three, ack_three]
  decide

lemma extractBound {m : ℕ} {G : ℕ → ℕ} (hm : 4 ≤ m) (h : IterationBound m G)
    (b : ℕ) : G b ≤ ack (m+1) (b+5) := by
  have hm1 : 300 ≤ ack m 1 := seedFour.trans (ack_mono_left 1 hm)
  have hb : b + 300 ≤ (ack m)^[b+4] 1 := by
    rw [iterate_succ_apply]
    have ht := iterLower m (ack m 1) (b+3)
    have hu := Nat.mul_le_mul_right (b+3) (show 1 ≤ m+1 by omega)
    omega
  have hs := ((ack_mono_right m).iterate 2) hb
  rw [← iterate_add_apply, show 2+(b+4)=b+5+1 by omega, ← ackAsIter] at hs
  exact (Nat.le_add_right _ 300).trans ((h b).trans hs)

lemma repeatBound {m : ℕ} {G : ℕ → ℕ} (hm : 4 ≤ m) (h : IterationBound m G)
    (j : ℕ) : IterationBound (m+j) (jump^[j] G) := by
  induction j with
  | zero => exact h
  | succ j ih =>
    rw [iterate_succ_apply']
    exact jumpBound (m+j) _ (by omega) ih

lemma price (m : ℕ) (G : ℕ → ℕ) (hm : 4 ≤ m) (h : IterationBound m G)
    (j b : ℕ) : jump^[j] G b ≤ ack (m+1+j) (b+5) := by
  rw [show m+1+j=m+j+1 by omega]
  exact extractBound (by omega) (repeatBound hm h j) b

theorem ladder : Target := ⟨counterexample, jumpBound, price⟩

end ResearchProofs.Projects.ABCForensicLadder
end
