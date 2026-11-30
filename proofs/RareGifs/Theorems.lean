/-
The theorems a receipt may cite, one per family but cellular automata (which can cycle; the runtime duplicate check
covers them). The e2e reads the names below and checks each family's `theorem` is one of them; `#print axioms`
shows each rests on Lean's standard axioms alone (no `sorryAx`).
-/
import RareGifs.Attractor
import RareGifs.DomainColouring
import RareGifs.Harmonograph
import RareGifs.Quasicrystal
import RareGifs.ReactionDiffusion

-- theorem: RareGifs.Attractor.frames_injective
#print axioms RareGifs.Attractor.frames_injective
-- theorem: RareGifs.ReactionDiffusion.frames_injective
#print axioms RareGifs.ReactionDiffusion.frames_injective
-- theorem: RareGifs.Quasicrystal.frames_injective
#print axioms RareGifs.Quasicrystal.frames_injective
-- theorem: RareGifs.DomainColouring.frames_injective
#print axioms RareGifs.DomainColouring.frames_injective
-- theorem: RareGifs.Harmonograph.frames_injective
#print axioms RareGifs.Harmonograph.frames_injective
