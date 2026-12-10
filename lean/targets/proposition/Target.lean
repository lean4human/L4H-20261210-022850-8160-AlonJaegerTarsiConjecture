import Mathlib

/-- Alon–Jaeger–Tarsi conjecture, restated as Conjecture 27 in arXiv:2501.00157v2, p. 19. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] (n : ℕ) (A : Matrix (Fin n) (Fin n) F),
    (4 : Cardinal) ≤ Cardinal.mk F →
    A.det ≠ 0 →
    ∃ x : Fin n → F, ∀ i : Fin n, x i ≠ 0 ∧ (A.mulVec x) i ≠ 0
