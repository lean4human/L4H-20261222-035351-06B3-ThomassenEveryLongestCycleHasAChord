import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    3 < Fintype.card V →
    (∀ D : Finset V, D.card < 3 → (G.induce {v | v ∉ D}).Connected) →
    ∀ (u : V) (C : G.Walk u u), C.IsCycle →
    (∀ (w : V) (P : G.Walk w w), P.IsCycle → P.length ≤ C.length) →
    ∃ a b : V, a ∈ C.support ∧ b ∈ C.support ∧ G.Adj a b ∧ s(a, b) ∉ C.edges
