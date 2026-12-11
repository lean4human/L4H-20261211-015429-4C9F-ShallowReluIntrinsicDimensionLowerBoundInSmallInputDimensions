import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (D R M : ℕ), 1 ≤ D → D ≤ 3 → 1 ≤ R → R ≤ M →
    ∀ (teacherA teacherB : Fin R → ℝ) (teacherW : Fin R → Fin D → ℝ),
      (∀ r, teacherA r ≠ 0) →
      (∀ r, teacherW r ≠ 0) →
      (∀ r s : Fin R, r ≠ s → ∀ t : ℝ, teacherW r ≠ t • teacherW s) →
      let I := Fin M × (Fin 2 ⊕ Fin D)
      let E := EuclideanSpace ℝ I
      let p := Fintype.card I
      let relu : ℝ → ℝ := fun t => max 0 t
      let solutions : Set E :=
        {params | ∀ x : Fin D → ℝ,
          Finset.univ.sum (fun m : Fin M =>
            params (m, Sum.inl 0) *
              relu (Finset.univ.sum (fun j : Fin D => params (m, Sum.inr j) * x j) +
                params (m, Sum.inl 1))) =
          Finset.univ.sum (fun r : Fin R =>
            teacherA r *
              relu (Finset.univ.sum (fun j : Fin D => teacherW r j * x j) + teacherB r))}
      let qualifying : Set ENat :=
        {n | ∃ d : ℕ, d ≤ p ∧ n = (d : ENat) ∧
          ((MeasureTheory.Measure.pi (fun _ : Fin d => ProbabilityTheory.stdGaussian E)).prod
            (ProbabilityTheory.stdGaussian E))
            {z | ∃ u : E, u ∈ solutions ∧
              (d = p ∨ u - z.2 ∈ Submodule.span ℝ (Set.range z.1))} = 1}
      ((R * D + M - 2 * R : ℕ) : ENat) ≤ sInf qualifying
