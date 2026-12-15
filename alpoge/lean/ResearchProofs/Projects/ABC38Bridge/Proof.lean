import ResearchProofs.Projects.ABC38Bridge.Spec

set_option autoImplicit false

namespace ABC38Bridge

open AbcInequalityRationals AbcInequalityRationals.AbcStatement

private theorem scale_cases (a : ℕ) : scale a = 1 ∨ scale a = 2 * 2 := by
  unfold scale
  split <;> decide

private theorem odd_support {p a b c x y z : ℕ} (hp : p.Prime) (hp' : p ≠ 2)
    (hx : scale a * x = a ^ 2) (hy : scale a * y = 4 * b * c)
    (hz : scale a * z = (b + c) ^ 2) :
    p ∣ x * y * z ↔ p ∣ a * b * c * (b + c) := by
  have hn : ¬ p ∣ 2 := by rwa [Nat.prime_dvd_prime_iff_eq hp Nat.prime_two]
  have h4 : ¬ p ∣ 4 := by
    rw [show (4 : ℕ) = 2 * 2 by rfl, hp.dvd_mul]
    exact not_or.mpr ⟨hn, hn⟩
  have hd : ¬ p ∣ scale a := by
    rcases scale_cases a with hd | hd
    · rw [hd]
      exact hp.not_dvd_one
    · rw [hd]
      exact h4
  have he (v w : ℕ) (h : scale a * v = w) : p ∣ v ↔ p ∣ w := by
    rw [← h, hp.dvd_mul, or_iff_right hd]
  rw [hp.dvd_mul, hp.dvd_mul, he x _ hx, he y _ hy, he z _ hz]
  simp only [pow_two, hp.dvd_mul, h4, false_or, or_self]
  tauto

private theorem primitive {a b c : ℕ} (ha : 0 < a) (hb : 0 < b)
    (hab : a.Coprime b) (hc : a + b = c) :
    ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ x.Coprime y ∧ x + y = z ∧
       scale a * x = a ^ 2 ∧ scale a * y = 4 * b * c ∧
       scale a * z = (b + c) ^ 2 := by
  have hc' : 0 < c := by omega
  have hac : a.Coprime c := by rwa [← hc, Nat.coprime_self_add_right]
  by_cases he : 2 ∣ a
  · have hs : scale a = 4 := by simp [scale, he]
    obtain ⟨k, hk⟩ := he
    have hk' : 0 < k := by omega
    have hd : k ∣ a := ⟨2, hk.trans (Nat.mul_comm _ _)⟩
    have hkb := Nat.Coprime.of_dvd_left hd hab
    have hkc := Nat.Coprime.of_dvd_left hd hac
    refine ⟨k ^ 2, b * c, (k + b) ^ 2, by positivity, by positivity,
      (hkb.mul_right hkc).pow_left 2, ?_, ?_, ?_, ?_⟩ <;>
      (try rw [hs]) <;> simp only [← hc, hk] <;> ring
  · have hs : scale a = 1 := by simp [scale, he]
    have h2 : a.Coprime 2 := Nat.coprime_two_right.mpr ⟨a / 2, by omega⟩
    have h4 : a.Coprime 4 := h2.mul_right h2
    refine ⟨a ^ 2, 4 * b * c, (b + c) ^ 2, by positivity, by positivity,
      ((h4.mul_right hab).mul_right hac).pow_left 2, ?_, ?_, ?_, ?_⟩
    · rw [← hc]; ring
    all_goals rw [hs, one_mul]

theorem squareTransfer : SquareTransfer := by
  intro a b c ha hb hab hc
  obtain ⟨x, y, z, hx, hy, hxy, hsum, ex, ey, ez⟩ := primitive ha hb hab hc
  have hc' : 0 < c := by omega
  have hz : 0 < z := by omega
  have hs : (x * y * z).primeFactors = (a * b * c * (b + c)).primeFactors := by
    have h1 : x * y * z ≠ 0 := by positivity
    have h2 : a * b * c * (b + c) ≠ 0 := by positivity
    ext p
    rw [Nat.mem_primeFactors, Nat.mem_primeFactors]
    refine and_congr_right (fun hp => and_congr ?_ (iff_of_true h1 h2))
    by_cases h : p = 2
    · subst p
      simp only [Nat.prime_two.dvd_mul]
      omega
    · exact odd_support hp h ex ey ez
  refine ⟨x, y, z, hx, hy, hxy, hsum, ex, ey, ez, hs, ?_⟩
  intro ε K h
  have he : naturalRadical (x * y * z) = naturalRadical (a * b * c * (b + c)) := by
    unfold naturalRadical
    rw [hs]
  have hbound := h x y z hx hy hxy hsum
  rw [he] at hbound
  calc
    ((b + c : ℕ) : ℝ) ^ 2 = (scale a : ℝ) * (z : ℝ) := by exact_mod_cast ez.symm
    _ ≤ _ := mul_le_mul_of_nonneg_left hbound (Nat.cast_nonneg _)

theorem indexedTransfer : IndexedTransfer := by
  intro H n a b c ha hb hab hc
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, h⟩ := squareTransfer a b c ha hb hab hc
  exact h _ _ (H (10 * n + 9))

theorem transfer : Claim := ⟨squareTransfer, indexedTransfer⟩

end ABC38Bridge
