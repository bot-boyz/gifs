/-
Harmonographs (src/art/families/harmonograph.ts): frame k adds φ to the first pendulum's phase, sin(f·t + p + φ),
so a frame's parameter is φ as an angle.
-/
import RareGifs.Phase

noncomputable section

namespace RareGifs.Harmonograph

/-- Frame `k`'s parameter: the first pendulum's phase offset. -/
def frameParams (n : ℕ) (k : Fin n) : Real.Angle := phase n k

theorem frames_injective (n : ℕ) : Function.Injective (frameParams n) := phase_angle_injective n

end RareGifs.Harmonograph
