import P.M42316

/-
  A one-step extension of the two binary-form lemmas of Project 11.
  Build with its original P.M42316 (Alpöge, Anonymous, Claude) and pinned Mathlib.
  The hypotheses in the final lemmas change δ+L ≤ 2t to δ+L ≤ 2t+1.
  No substitution in the remainder of Project 11 is assumed.
-/
noncomputable section
namespace ABCBinary
open MvPolynomial w357961.w560388.w846893.w360855
variable {K : Type} [Field K]

/-- At the boundary L=M+1, the quotient by the last power of Y has degree δ-1.
    If Y divides the input form, cancel it and use the original lemma. Otherwise
    eliminate the leading term of the degree-δ remainder with one scalar. -/
theorem extra_term {δ M : ℕ} {f F : MvPolynomial (Fin 2) K}
    (hf : f ≠ 0) (hd : f.IsHomogeneous δ) (hF : F.IsHomogeneous M)
    {L : ℕ} (hL : L ≤ M + 1) :
    ∃ a b : MvPolynomial (Fin 2) K, a.IsHomogeneous M ∧ b.IsHomogeneous (M + δ - L) ∧
      X 1 ^ δ * F = f * a + X 1 ^ L * b := by
  by_cases old : L ≤ M
  · exact w556696 hf hd hF old
  have bound : L = M + 1 := by omega
  subst L
  obtain ⟨c, r, hr, hr0, splitf⟩ := w810712 hd
  by_cases hz : c = 0
  · have fact : f = X 1 * r := by simpa [hz] using splitf
    have rne : r ≠ 0 := by
      intro h
      exact hf (by simp [fact, h])
    have pos : 0 < δ := Nat.pos_of_ne_zero (fun e => rne (hr0 e))
    obtain ⟨a,b,ha,hb,h⟩ := w556696 rne hr hF (G := M) le_rfl
    refine ⟨a,b,ha,by convert hb using 1; omega,?_⟩
    have inc : (X 1 : MvPolynomial (Fin 2) K)^δ = X 1 * X 1^(δ-1) := by
      rw [← pow_succ', Nat.sub_add_cancel pos]
    rw [inc, mul_assoc, h, fact, pow_succ']
    ring
  · have prod := (isHomogeneous_X_pow (R := K) (1 : Fin 2) δ).mul hF
    obtain ⟨a,b,ha,hb,h⟩ := w466492 hz hr hr0 prod M le_rfl
    rw [← splitf] at h
    have remn : b.IsHomogeneous δ := by convert hb using 1; omega
    obtain ⟨d,s,hs,_,splitb⟩ := w810712 remn
    have lead : (C d : MvPolynomial (Fin 2) K) = C c * C (d/c) := by
      rw [← map_mul, mul_div_cancel₀ _ hz]
    have aux := (isHomogeneous_C (Fin 2) (d/c)).mul (isHomogeneous_X_pow (1 : Fin 2) M)
    refine ⟨a + C (d/c) * X 1 ^ M, s - C (d/c) * r, ?_, ?_, ?_⟩
    · exact (show a.IsHomogeneous M by convert ha using 1; omega).add (by simpa using aux)
    · have hsr := hs.sub (show (C (d/c) * r).IsHomogeneous (δ-1) by
        simpa using (isHomogeneous_C (Fin 2) (d/c)).mul hr)
      convert hsr using 1
      omega
    · rw [h, splitb, splitf, lead, pow_succ]
      ring

/-- Reduction modulo Y^L with the sharp uniform degree condition. -/
theorem first_axis {δ L t : ℕ} {f : MvPolynomial (Fin 2) K}
    (hf : f ≠ 0) (hd : f.IsHomogeneous δ) (ht : δ ≤ t) (hL : δ + L ≤ 2*t+1) :
    ∃ A B : MvPolynomial (Fin 2) K, A.IsHomogeneous (2*t-δ) ∧ B.IsHomogeneous (2*t-L) ∧
      (X 1 * (X 0 + X 1)) ^ t = f * A + X 1 ^ L * B := by
  have p := ((isHomogeneous_X K (0 : Fin 2)).add (isHomogeneous_X K 1)).pow t
  have p' := (isHomogeneous_X_pow (R := K) (1 : Fin 2) (t-δ)).mul p
  obtain ⟨A,B,hA,hB,repr⟩ := extra_term hf hd p' (L := L) (by omega)
  refine ⟨A,B,by convert hA using 1; omega,by convert hB using 1; omega,?_⟩
  rw [← repr, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' ht, mul_pow]

/-- Reduction modulo (X+Y)^L. The involution and its invariance of degree are
    the original ones in M42316. -/
theorem other_axis {δ L t : ℕ} {f : MvPolynomial (Fin 2) K}
    (hf : f ≠ 0) (hd : f.IsHomogeneous δ) (ht : δ ≤ t) (hL : δ + L ≤ 2*t+1) :
    ∃ A B : MvPolynomial (Fin 2) K, A.IsHomogeneous (2*t-δ) ∧ B.IsHomogeneous (2*t-L) ∧
      (X 1 * (X 0 + X 1)) ^ t = f * A + (X 0 + X 1) ^ L * B := by
  let σ := w662225 K
  have hinv : ∀ F, σ (σ F) = F := w384539
  have ne : σ f ≠ 0 := fun h => hf (by rw [← hinv f, h, map_zero])
  obtain ⟨A,B,hA,hB,repr⟩ := first_axis ne (w876998 hd) ht hL
  refine ⟨σ A,σ B,w876998 hA,w876998 hB,?_⟩
  have swap : σ (X 1) = X 0 + X 1 := by simp [σ, w662225]
  have rev : σ (X 0 + X 1) = X 1 := by rw [← swap, hinv]
  have e := congrArg σ repr
  rw [map_pow, map_mul, rev, swap, map_add, map_mul, map_mul, map_pow, swap, hinv] at e
  rw [mul_comm (X 1 : MvPolynomial (Fin 2) K) (X 0 + X 1)]
  exact e

/-- A common power with separate quotients for the two active tests. -/
theorem reduced_pair {δ κ : ℕ} {f : MvPolynomial (Fin 2) K}
    (hf : f ≠ 0) (hd : f.IsHomogeneous δ) (hκ : δ ≤ κ) :
    ∀ ℓ ∈ ({X 1, X 0 + X 1} : Set (MvPolynomial (Fin 2) K)),
    ∃ A B : MvPolynomial (Fin 2) K, A.IsHomogeneous (2*κ-δ) ∧ B.IsHomogeneous (2*κ-(κ+1)) ∧
      (X 1 * (X 0 + X 1)) ^ κ = f * A + ℓ ^ (κ+1) * B := by
  intro ℓ hℓ
  rcases hℓ with rfl | rfl
  · exact first_axis hf hd hκ (by omega)
  · exact other_axis hf hd hκ (by omega)


/-- The arithmetic condition used to pay for the first weighted test. -/
theorem first_budget (j d u : ℝ) (hj : 0 < j) (hu : 10 ≤ u)
    (hd : (43/11 : ℝ)*j-2 ≤ d) :
    let D := 10*u*(2*d+5)
    let S := 2*D+77*u
    S + 3*u/10 + 1 + 6*D/(600*j) ≤ D/j + 2*D := by
  dsimp only
  have hu0 : 0 ≤ u := by linarith
  let D := 10*u*(2*d+5)
  have lower : (860/11 : ℝ)*u ≤ D / j := by
    rw [le_div_iff₀ hj]
    dsimp [D]
    nlinarith [mul_le_mul_of_nonneg_left hd hu0]
  have part : 6*D/(600*j) = (D/j)/100 := by field_simp; ring
  dsimp [D] at part lower
  rw [part]
  linarith

/-- The original choice of exponents for the second weighted test. -/
theorem second_budget (κ k h β : ℝ) (hk : 4 ≤ k) (hc : 0 ≤ κ) (hh : 0 < h)
    (hb : h/2 ≤ β) :
    (2*κ+1)/2 + 1/k ≤ (3*κ+2)*(β+h)/(4*h) := by
  have hq : (1 : ℝ)/k ≤ 1/4 := one_div_le_one_div_of_le (by norm_num) hk
  calc
    _ ≤ 3*(3*κ+2)/8 := by linarith
    _ ≤ _ := by
      rw [le_div_iff₀ (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_left hb (show 0 ≤ 3*κ+2 by linarith)]

#print axioms first_budget
#print axioms second_budget

#print axioms extra_term
#print axioms first_axis
#print axioms other_axis
#print axioms reduced_pair
end ABCBinary
