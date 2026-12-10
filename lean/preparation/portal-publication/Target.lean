import Mathlib

/-- Local complementation at `v` complements the edges among the neighbours of `v`. -/
def fuentesMMILocalComplement {V : Type} (G : SimpleGraph V) (v : V) : SimpleGraph V where
  Adj a b := a ≠ b ∧ (G.Adj a b ↔ ¬ (G.Adj v a ∧ G.Adj v b))
  symm := ⟨fun _ _ h => ⟨h.1.symm, by rw [G.adj_comm, and_comm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Local complementation at the vertices of `s`, in order. -/
def fuentesMMILocalComplementSeq {V : Type} (G : SimpleGraph V) (s : List V) : SimpleGraph V :=
  s.foldl fuentesMMILocalComplement G

/-- `c` is adjacent to `i`, `j`, `k`, which are distinct and pairwise non-adjacent. -/
def fuentesMMIIsClaw {V : Type} (G : SimpleGraph V) (c i j k : V) : Prop :=
  G.Adj c i ∧ G.Adj c j ∧ G.Adj c k ∧ i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
    ¬ G.Adj i j ∧ ¬ G.Adj i k ∧ ¬ G.Adj j k

open Classical in
/-- The adjacency block of `G` with rows in `A` and columns outside `A`, over `ZMod 2`. -/
noncomputable def fuentesMMICut {V : Type} [DecidableEq V] (G : SimpleGraph V) (A : Finset V) :
    Matrix {x // x ∈ A} {x // x ∉ A} (ZMod 2) :=
  (G.adjMatrix (ZMod 2)).submatrix Subtype.val Subtype.val

/-- The graph-state entropy of `A` is the rank of the cut matrix (Fuentes et al., Eq. (2.19)). -/
noncomputable def fuentesMMIEntropy {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    (A : Finset V) : ℕ :=
  (fuentesMMICut G A).rank

/-- An MMI violation is a strict reversal of Eq. (2.5) for three pairwise disjoint subsystems. -/
def fuentesMMIViolates {W : Type} [Fintype W] [DecidableEq W] (G : SimpleGraph W) : Prop :=
  ∃ I J K : Finset W, Disjoint I J ∧ Disjoint I K ∧ Disjoint J K ∧
    fuentesMMIEntropy G (I ∪ J) + fuentesMMIEntropy G (I ∪ K) + fuentesMMIEntropy G (J ∪ K) <
      fuentesMMIEntropy G I + fuentesMMIEntropy G J + fuentesMMIEntropy G K +
        fuentesMMIEntropy G (I ∪ J ∪ K)

/-- The generalized-star partition has centre `C` and nonempty, pairwise disjoint outer parts.
The outer parts have no edges between them, and each has an edge to `C`. -/
def fuentesMMIIsGeneralizedStar {V : Type} [Fintype V] [DecidableEq V] (H : SimpleGraph V)
    (C : Finset V) {k : ℕ} (P : Fin k → Finset V) : Prop :=
  (∀ p, (P p).Nonempty) ∧ (∀ p q, p ≠ q → Disjoint (P p) (P q)) ∧ (∀ p, Disjoint C (P p)) ∧
    C ∪ Finset.univ.biUnion P = Finset.univ ∧
      (∀ p q, p ≠ q → ∀ x ∈ P p, ∀ y ∈ P q, ¬ H.Adj x y) ∧
        (∀ p, ∃ x ∈ P p, ∃ c ∈ C, H.Adj x c)

/-- Conjecture 1 of Fuentes, Keeler, Munizzi and Pollack. Every graph state violating MMI admits
a locally equivalent graph with an induced four-star and the associated generalized-star partition.
The leaves form singleton outer parts and the other vertices form the centre. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), fuentesMMIViolates G →
    ∃ (s : List (Fin n)) (c i j k : Fin n),
      fuentesMMIIsClaw (fuentesMMILocalComplementSeq G s) c i j k ∧
        fuentesMMIIsGeneralizedStar (fuentesMMILocalComplementSeq G s)
          (Finset.univ \ {i, j, k}) ![{i}, {j}, {k}]
