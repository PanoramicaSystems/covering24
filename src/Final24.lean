module
public import Victory
public import OrbitCount
public import ExactJoins
/-!
# C(16,7,3) = 24

Rade Belic gave the 24-block construction in 1998. Eric Dwares proved the
equality by computer-assisted methods, https://hexagonmath.org/pdf/2612.05611v1.
Research direction by Andre N. at Pan Arabica Systems.
Ada Folio, AI research assistant.

Victory provides the unmodified host lower bound, matching upper bound,
Transfer, and the least cardinality. OrbitCount separately proves the
classification of actual rooted links, including marked classes.
-/
set_option Elab.async false
set_option maxHeartbeats 3000000
@[expose] public section
namespace Cover24
open LeapsInBounds.CoveringDesign

/-- The direct closure of the selected-pair argument, without Transfer as an intermediate. -/
theorem lowerDirect : LeapsInBounds.CoveringDesign.LowerBound 16 7 3 24 :=
  Junction.Funnel.reduces Junction.allClosed

/-- For every budget m, a cover exists within that budget exactly when m ≥ 24. -/
theorem atMost_iff (m : ℕ) : LeapsInBounds.CoveringDesign.UpperBound 16 7 3 m ↔ 24 ≤ m := by
  refine ⟨lowerDirect.le_of_upperBound,fun h => ?_⟩
  obtain ⟨B,c,b⟩ := Belic.upper
  exact ⟨B,c,b.trans h⟩

/-- Independent reading of the statement, expanded to ordinary finite subsets. -/
theorem explicitMinimum :
    IsLeast {m : ℕ | ∃ B : Finset (Finset (Fin 16)),
      ((∀ b ∈ B, b.card = 7) ∧
        ∀ T : Finset (Fin 16), T.card = 3 → ∃ b ∈ B, T ⊆ b) ∧ B.card = m} 24 :=
  minimum

example : LeapsInBounds.CoveringDesign.LowerBound 16 7 3 24 := Cover24.lower
example : LeapsInBounds.CoveringDesign.UpperBound 16 7 3 24 := Cover24.Belic.upper
example : ∀ B : Finset (Finset (Fin 16)),
    (∀ b ∈ B, b.card = 7) →
    (∀ T : Finset (Fin 16), T.card = 3 → ∃ b ∈ B, T ⊆ b) →
    24 ≤ B.card := fun B uniform triples => lower B ⟨uniform,triples⟩

#print LeapsInBounds.CoveringDesign.IsCovering
#print LeapsInBounds.CoveringDesign.LowerBound
#print LeapsInBounds.CoveringDesign.UpperBound
#check Cover24.lower
#check Cover24.lowerDirect
#check Cover24.Belic.upper
#check Cover24.atMost_iff
#check Cover24.explicitMinimum
#check Cover24.equality
#check Cover24.Frame.numberOfOrbits
#check Cover24.Frame.twoMarks
#check Cover24.Seam.realizesJoin
#check Cover24.Seam.exactMarkedJoins
#check Cover24.Frame.afterOrdinaryCeiling
#print axioms Cover24.Frame.exactInventory
#print axioms Cover24.Seam.exactJoins
#print axioms Cover24.Seam.exactMarkedJoins
#print axioms Cover24.Seam.realizesJoin
#print axioms Cover24.Frame.numberOfOrbits
#print axioms Cover24.Frame.twoMarks
#print axioms Cover24.Frame.afterOrdinaryCeiling
#print axioms Cover24.transfer
#print axioms Cover24.lower
#print axioms Cover24.lowerDirect
#print axioms Cover24.Belic.upper
#print axioms Cover24.atMost_iff
#print axioms Cover24.explicitMinimum
#print axioms Cover24.equality
end Cover24
