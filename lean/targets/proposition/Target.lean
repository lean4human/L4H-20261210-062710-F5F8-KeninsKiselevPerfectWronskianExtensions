import Mathlib

open MvPolynomial

/-- Multi-indices of total order at most `k`, including the zero multi-index. -/
noncomputable def PerfectWronskianExtension.indices (d k : ℕ) : Finset (Fin d →₀ ℕ) :=
  (Finsupp.finite_of_degree_le (σ := Fin d) k).toFinset

/-- Ordinary iterated partial differentiation in coordinate order. -/
noncomputable def PerfectWronskianExtension.pderivMulti {K : Type*} [Field K] {d : ℕ}
    (α : Fin d →₀ ℕ) : MvPolynomial (Fin d) K →ₗ[K] MvPolynomial (Fin d) K :=
  ((List.finRange d).map fun i => (pderiv i).toLinearMap ^ α i).prod

/-- Differential multi-indices label the rows and input polynomials label the columns. -/
noncomputable def PerfectWronskianExtension.wronskian {K : Type*} [Field K] {d k : ℕ}
    (f : PerfectWronskianExtension.indices d k → MvPolynomial (Fin d) K) :
    MvPolynomial (Fin d) K :=
  Matrix.det (fun α β => PerfectWronskianExtension.pderivMulti α.val (f β))

/-- Polynomials of total degree at most `k` together with the line spanned by `p`. -/
noncomputable def PerfectWronskianExtension.space {K : Type*} [Field K] {d k : ℕ}
    (p : MvPolynomial (Fin d) K) : Submodule K (MvPolynomial (Fin d) K) :=
  restrictTotalDegree (Fin d) K k ⊔ K ∙ p

/-- The bracket values on the polynomial subspace span exactly that subspace. -/
def PerfectWronskianExtension.perfect {K : Type*} [Field K] {d k : ℕ}
    (p : MvPolynomial (Fin d) K) : Prop :=
  Submodule.span K {w | ∃ f : PerfectWronskianExtension.indices d k → MvPolynomial (Fin d) K,
    (∀ β, f β ∈ PerfectWronskianExtension.space (k := k) p) ∧
      PerfectWronskianExtension.wronskian f = w} = PerfectWronskianExtension.space (k := k) p

def PerfectWronskianExtension.existsPerfect (K : Type) [Field K] (d k : ℕ) : Prop :=
  ∃ p : MvPolynomial (Fin d) K,
    p ≠ 0 ∧ p.IsHomogeneous (k + 1) ∧ PerfectWronskianExtension.perfect (k := k) p

/-- Open Problem 1 of arXiv:2605.27305v2, for the two fields of Notation 1. -/
def wishpool_target_prop : Prop :=
  ∀ d k : ℕ, 2 ≤ d → 1 ≤ k →
    (PerfectWronskianExtension.existsPerfect ℝ d k ↔ k = 1) ∧
    (PerfectWronskianExtension.existsPerfect ℂ d k ↔ k = 1)
