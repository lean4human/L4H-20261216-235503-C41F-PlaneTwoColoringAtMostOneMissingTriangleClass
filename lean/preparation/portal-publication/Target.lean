import Mathlib

open scoped Congruent

def wishpool_target_prop : Prop :=
  let hasMonochromaticCopy
      (color : EuclideanSpace ℝ (Fin 2) → Fin 2)
      (triangle : Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))) : Prop :=
    ∃ copy : Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2)),
      (copy.points ≅ triangle.points) ∧ ∃ hue, ∀ vertex, color (copy.points vertex) = hue
  ∀ (color : EuclideanSpace ℝ (Fin 2) → Fin 2)
    (first second : Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))),
    ¬ hasMonochromaticCopy color first →
    ¬ hasMonochromaticCopy color second →
      ∃ relabel : Equiv.Perm (Fin 3), first.points ∘ relabel ≅ second.points
