import Mathlib

open Finset

local instance alofiDukesDecidableAdj {V W : Type} : DecidableRel (completeBipartiteGraph V W).Adj :=
  fun v w => inferInstanceAs (Decidable (v.isLeft ∧ w.isRight ∨ v.isRight ∧ w.isLeft))

/-- Each edge has one direction. The value O u v = true directs it from u to v. -/
def alofiDukesIsOrientation {V : Type} (G : SimpleGraph V) (O : V → V → Bool) : Prop :=
  ∀ u v, G.Adj u v → (O u v = true ↔ O v u = false)

/-- The number of edges directed into `v`. -/
def alofiDukesIndegree {V : Type} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] (O : V → V → Bool)
    (v : V) : ℕ :=
  (univ.filter fun u => G.Adj u v ∧ O u v = true).card

/-- Stable configurations: `0 ≤ c(v) < d(v)` on the non-sink vertices. -/
abbrev AlofiDukesStable {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (s : V) : Type :=
  (v : {v // v ≠ s}) → Fin (G.degree v)

/-- Stable configurations for which some orientation supplies the required indegree
at every vertex other than the sink. -/
noncomputable def alofiDukesRecurrent {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (s : V) : Finset (AlofiDukesStable G s) := by
  classical
  exact univ.filter fun c => ∃ O : V → V → Bool, alofiDukesIsOrientation G O ∧
    ∀ v : {v // v ≠ s}, G.degree v ≤ alofiDukesIndegree G O v + c v

/-- For the graph in Question 6 of Alofi and Dukes, at most half of the stable
configurations recur stochastically, with equality exactly when m = 2. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, (hm : 2 ≤ m) → 1 ≤ n →
    2 * (alofiDukesRecurrent (completeBipartiteGraph (Fin m) (Fin n)) (Sum.inl ⟨0, by omega⟩)).card ≤
        n ^ (m - 1) * m ^ n ∧
      (2 * (alofiDukesRecurrent (completeBipartiteGraph (Fin m) (Fin n)) (Sum.inl ⟨0, by omega⟩)).card =
        n ^ (m - 1) * m ^ n ↔ m = 2)
