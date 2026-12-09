import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

/-- Probability of one rank-one projective measurement outcome. -/
noncomputable def BodorKoniorczykFidelityROC.readout {X : Type*} [Fintype X]
    (Q : Matrix X X ℂ) (v : X → ℂ) : ℝ :=
  (star v ⬝ᵥ (Q *ᵥ v)).re

/-- The optimal ROC boundary at a fixed false-positive coordinate. -/
def BodorKoniorczykFidelityROC.onOptimalROC {d : ℕ} (ρ σ : Matrix (Fin d) (Fin d) ℂ)
    (x y : ℝ) : Prop :=
  ∀ f, f ∈ Set.Icc 0 1 → (f * ρ).trace.re = x → (f * σ).trace.re ≤ y

/-- The Fuchs–Caves fidelity observable from Eq. (44). -/
noncomputable def BodorKoniorczykFidelityROC.fidelityObservable {d : ℕ}
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  (CFC.sqrt ρ)⁻¹ * CFC.sqrt (CFC.sqrt ρ * σ * CFC.sqrt ρ) * (CFC.sqrt ρ)⁻¹

/-- The cumulative probability of the first k measurement outcomes. -/
noncomputable def BodorKoniorczykFidelityROC.cumulative {d : ℕ} (a : Fin d → Fin d → ℂ)
    (m : Matrix (Fin d) (Fin d) ℂ) (k : Fin (d + 1)) : ℝ :=
  Finset.sum (Finset.univ.filter (fun i : Fin d => i.val < k.val))
    (fun i => BodorKoniorczykFidelityROC.readout m (a i))

/-- An orthonormal fidelity eigenbasis in nonincreasing likelihood-ratio order. -/
def BodorKoniorczykFidelityROC.isOrderedFidelityEigenbasis {d : ℕ}
    (ρ σ : Matrix (Fin d) (Fin d) ℂ) (a : Fin d → Fin d → ℂ) : Prop :=
  (∀ i, ∑ j, star (a i j) * a i j = 1) ∧
  (∀ i j, i ≠ j → ∑ k, star (a i k) * a j k = 0) ∧
  (∀ i, ∃ r : ℝ, BodorKoniorczykFidelityROC.fidelityObservable ρ σ *ᵥ a i = (r : ℂ) • a i) ∧
  (∀ i j, i ≤ j →
    BodorKoniorczykFidelityROC.readout σ (a i) * BodorKoniorczykFidelityROC.readout ρ (a j) ≥
      BodorKoniorczykFidelityROC.readout σ (a j) * BodorKoniorczykFidelityROC.readout ρ (a i))

/-- Bodor and Koniorczyk's optimality question for positive-definite states. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ρ σ : Matrix (Fin d) (Fin d) ℂ),
    ρ.PosDef → ρ.trace = 1 → σ.PosDef → σ.trace = 1 →
    ∀ a : Fin d → Fin d → ℂ,
      BodorKoniorczykFidelityROC.isOrderedFidelityEigenbasis ρ σ a →
      ∀ k : Fin (d + 1),
        BodorKoniorczykFidelityROC.onOptimalROC ρ σ
          (BodorKoniorczykFidelityROC.cumulative a ρ k)
          (BodorKoniorczykFidelityROC.cumulative a σ k)
