/-
Reaction-diffusion (src/art/families/reaction-diffusion.ts): the settled field is shared by every frame, and frame k
colours its level sets shifted by φ/2π, wrapped (the palette is periodic), so a frame's parameter is φ as an angle.
-/
import RareGifs.Phase

noncomputable section

namespace RareGifs.ReactionDiffusion

/-- Frame `k`'s parameter: the shift of its level sets, as an angle. -/
def frameParams (n : ℕ) (k : Fin n) : Real.Angle := phase n k

theorem frames_injective (n : ℕ) : Function.Injective (frameParams n) := phase_angle_injective n

end RareGifs.ReactionDiffusion
