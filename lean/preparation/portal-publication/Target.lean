import Mathlib

def wishpool_target_prop : Prop := (
∀ {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V),
  G.Connected →
  (∀ u v : V, ∃ φ : SimpleGraph.Iso G G, φ u = v) →
  ∃ (a b : V) (p : G.Walk a b), p.IsHamiltonian
)
