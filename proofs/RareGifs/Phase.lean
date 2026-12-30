/-
The loop's phase, as every TypeScript family computes it (src/art/family.ts `phase`): frame k of n is drawn at
2πk/n. Read as an angle (every family's maths is 2π-periodic in it), no two frames of a loop share a phase, and a point
carried once round a circle of nonzero radius by it never comes back to the same place within the loop.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle

noncomputable section

namespace RareGifs

/-- The phase of frame `k` of `n`: 2πk/n. -/
def phase (n : ℕ) (k : Fin n) : ℝ := 2 * Real.pi * k / n

/-- Distinct frames have distinct phases, as angles (mod 2π). -/
theorem phase_angle_injective (n : ℕ) :
    Function.Injective (fun k : Fin n => (phase n k : Real.Angle)) := by
  intro a b h
  have hn : (0 : ℝ) < n := by exact_mod_cast a.pos
  simp only [phase] at h
  rw [Real.Angle.angle_eq_iff_two_pi_dvd_sub] at h
  obtain ⟨m, hm⟩ := h
  have hpi : (0 : ℝ) < 2 * Real.pi := by positivity
  -- 2πa/n − 2πb/n = 2πm, so a − b = m·n.
  have key : ((a : ℕ) : ℝ) - (b : ℕ) = m * n := by
    have h2 : 2 * Real.pi * ((a : ℕ) - (b : ℕ)) / n = 2 * Real.pi * m := by
      rw [mul_sub, sub_div]; exact hm
    field_simp at h2
    nlinarith [h2]
  have keyZ : ((a : ℕ) : ℤ) - (b : ℕ) = m * n := by exact_mod_cast key
  have ha := a.isLt
  have hb := b.isLt
  have hm0 : m = 0 := by
    rcases lt_trichotomy m 0 with hneg | hzero | hpos
    · have : m * (n : ℤ) ≤ -(n : ℤ) := by nlinarith
      omega
    · exact hzero
    · have : (n : ℤ) ≤ m * (n : ℤ) := by nlinarith
      omega
  subst hm0
  exact Fin.ext (by omega)

/-- The point at angle θ on the circle of radius `r` about (`cx`, `cy`). -/
def onCircle (cx cy r θ : ℝ) : ℝ × ℝ := (cx + r * Real.cos θ, cy + r * Real.sin θ)

/-- On a circle of nonzero radius, distinct frames are at distinct points. -/
theorem onCircle_phase_injective (cx cy r : ℝ) (hr : r ≠ 0) (n : ℕ) :
    Function.Injective (fun k : Fin n => onCircle cx cy r (phase n k)) := by
  intro a b h
  simp only [onCircle, Prod.mk.injEq] at h
  obtain ⟨hc, hs⟩ := h
  have hcos : Real.cos (phase n a) = Real.cos (phase n b) := by
    have := mul_left_cancel₀ hr (add_left_cancel hc); exact this
  have hsin : Real.sin (phase n a) = Real.sin (phase n b) := by
    have := mul_left_cancel₀ hr (add_left_cancel hs); exact this
  apply phase_angle_injective n
  simp only
  rw [← Real.Angle.cos_coe, ← Real.Angle.cos_coe] at hcos
  rw [← Real.Angle.sin_coe, ← Real.Angle.sin_coe] at hsin
  exact Real.Angle.cos_sin_inj hcos hsin

end RareGifs
