/-
Strange attractors (src/art/families/attractor.ts): frame k iterates the Clifford map at
(a + r·cos φ, b + r·sin φ, c, d), and the gate's radius r is never zero, so no two frames iterate the same map.
-/
import RareGifs.Phase

noncomputable section

namespace RareGifs.Attractor

/-- Frame `k`'s parameters: the map's (a, b), circling (a₀, b₀) at radius `r`. -/
def frameParams (a b r : ℝ) (n : ℕ) (k : Fin n) : ℝ × ℝ := onCircle a b r (phase n k)

theorem frames_injective (a b r : ℝ) (hr : r ≠ 0) (n : ℕ) : Function.Injective (frameParams a b r n) :=
  onCircle_phase_injective a b r hr n

end RareGifs.Attractor
