/-
Quasicrystals (src/art/families/quasicrystal.ts): every wave cos(s·⟨p, uⱼ⟩ ± φ) is advanced by the frame's phase φ,
so a frame's parameter is φ as an angle; distinct frames have distinct parameters.
-/
import RareGifs.Phase

noncomputable section

namespace RareGifs.Quasicrystal

/-- Frame `k`'s parameter: the shift of its waves. -/
def frameParams (n : ℕ) (k : Fin n) : Real.Angle := phase n k

theorem frames_injective (n : ℕ) : Function.Injective (frameParams n) := phase_angle_injective n

end RareGifs.Quasicrystal
