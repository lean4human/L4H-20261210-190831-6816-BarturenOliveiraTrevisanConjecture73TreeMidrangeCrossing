import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.LapMatrix

variable {V : Type} [Fintype V] [DecidableEq V]
variable (T : SimpleGraph V) [DecidableRel T.Adj]

/-- One-based increasing rank of the midrange eigenvalue. -/
def BarturenOliveiraTrevisan.midrank (n : ℕ) : ℕ := (n + 1) / 2

def BarturenOliveiraTrevisan.leaves : ℕ :=
  (Finset.univ.filter fun v : V => T.degree v = 1).card

/-- The induced graph on every vertex of degree two in the original tree. -/
abbrev BarturenOliveiraTrevisan.degreeTwoForest : SimpleGraph {v : V // T.degree v = 2} :=
  T.induce {v | T.degree v = 2}

def BarturenOliveiraTrevisan.alphaMatrix (α : ℝ) : Matrix V V ℝ :=
  (1 - α) • T.adjMatrix ℝ + α • T.degMatrix ℝ

private theorem alphaMatrix_hermitian (α : ℝ) :
    (BarturenOliveiraTrevisan.alphaMatrix T α).IsHermitian :=
  ((T.isHermitian_adjMatrix ℝ).smul (by simp [IsSelfAdjoint])).add
    ((T.isHermitian_degMatrix ℝ).smul (by simp [IsSelfAdjoint]))

/-- Mathlib indexes the spectrum in decreasing order, starting at zero. -/
noncomputable def BarturenOliveiraTrevisan.forestEigenvalue (j : ℕ) (hj : 0 < j)
    (hcard : j ≤ Fintype.card {v : V // T.degree v = 2}) : ℝ :=
  ((BarturenOliveiraTrevisan.degreeTwoForest T).isHermitian_adjMatrix ℝ).eigenvalues₀
    ⟨Fintype.card {v : V // T.degree v = 2} - j, by omega⟩

noncomputable def BarturenOliveiraTrevisan.successSet (hn : 0 < Fintype.card V) : Set ℝ :=
  {α | α ∈ Set.Icc (1 / 2 : ℝ) 1 ∧
    (alphaMatrix_hermitian T α).eigenvalues₀
      ⟨Fintype.card V - BarturenOliveiraTrevisan.midrank (Fintype.card V), by
        unfold BarturenOliveiraTrevisan.midrank
        omega⟩ ≤
      (BarturenOliveiraTrevisan.alphaMatrix T α).trace / (Fintype.card V : ℝ)}

/-- Barturén, Oliveira and Trevisan, arXiv:2611.36281v1, §7, Conjecture 7.3. -/
def wishpool_target_prop : Prop :=
  ∀ δ ε : ℝ, 0 < δ → 0 < ε →
    ∃ N : ℕ, ∀ {W : Type} [Fintype W] [DecidableEq W]
      (T : SimpleGraph W) [DecidableRel T.Adj], T.IsTree →
      N ≤ Fintype.card W →
      BarturenOliveiraTrevisan.leaves T < BarturenOliveiraTrevisan.midrank (Fintype.card W) →
      let j := BarturenOliveiraTrevisan.midrank (Fintype.card W) - BarturenOliveiraTrevisan.leaves T
      ∃ (hj : 0 < j) (hcard : j ≤ Fintype.card {v : W // T.degree v = 2}),
        let n := (Fintype.card W : ℝ)
        let θ := BarturenOliveiraTrevisan.forestEigenvalue T j hj hcard
        θ ≤ -δ →
        ∃ (hn : 0 < Fintype.card W) (α₀ : ℝ),
          IsGreatest (BarturenOliveiraTrevisan.successSet T hn) α₀ ∧
          |(1 - α₀) - 2 / (2 - n * θ)| ≤ ε / n
