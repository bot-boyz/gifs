/-
Domain colouring (src/art/families/domain-colouring.ts): frame k draws f with its first zero at
z₀ + r·e^{iφ} (once round per loop; the radius is never zero), so no two frames draw the same function.
-/
import RareGifs.Phase

noncomputable section

namespace RareGifs.DomainColouring

/-- Frame `k`'s first zero, as (re, im), circling its rest point (`re`, `im`) at radius `r`. -/
def frameParams (re im r : ℝ) (n : ℕ) (k : Fin n) : ℝ × ℝ := onCircle re im r (phase n k)

theorem frames_injective (re im r : ℝ) (hr : r ≠ 0) (n : ℕ) : Function.Injective (frameParams re im r n) :=
  onCircle_phase_injective re im r hr n

end RareGifs.DomainColouring
