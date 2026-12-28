import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image

abbrev ElvPoint := EuclideanSpace ℝ (Fin 2)

def elvVertices {n : ℕ} (p : Fin n → ElvPoint) : Prop :=
  Function.Injective p ∧
    ∀ i, p i ∉ convexHull ℝ (p '' {j | j ≠ i})

def elvPairs (n : ℕ) : Finset (Fin n × Fin n) :=
  Finset.univ.filter (fun e => e.1 < e.2)

noncomputable def elvLengths {n : ℕ} (p : Fin n → ElvPoint) : Finset ℝ :=
  (elvPairs n).image (fun e => dist (p e.1) (p e.2))

noncomputable def elvTop {n : ℕ} (p : Fin n → ElvPoint) (k : ℕ) :
    Finset (Fin n × Fin n) :=
  (elvPairs n).filter (fun e =>
    ((elvLengths p).filter (fun r => dist (p e.1) (p e.2) < r)).card < k)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (p : Fin n → ElvPoint) (k : ℕ),
    elvVertices p → 1 ≤ k → k ≤ (elvLengths p).card →
    (elvTop p k).card ≤ k * n
