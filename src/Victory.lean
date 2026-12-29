module
public import EndCase
public import ExactValue
/-!
# The covering number C(16,7,3)

Rade Belic supplied the construction. Eric Dwares proved the equality
by computer-assisted methods, https://hexagonmath.org/pdf/2612.05611v1.

The lower bound here uses a direct exclusion on a maximal ordinary pair.
It does not require an enumeration hypothesis about abstract pools.
-/
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000
@[expose] public section
namespace Cover24
open Two Global Junction Mark Seam Residual LeapsInBounds.CoveringDesign

/-- No positive ordinary pair can occur in a 23-block cover.
The chosen pair used in the proof may differ from the input pair. -/
theorem noPositive {B : Family} {h : Pt} (T : Trial B h)
    (P : Pair) (o : Ordinary B P) (p : 5 ≤ k B P) : False := by
  obtain ⟨x,y⟩ := P
  obtain ⟨u,v,q⟩ := Junction.select T (fiveAtMost T) o p
  obtain ⟨f,a,z,m,_,e,l,_,b⟩ := Funnel.located T q
  exact endsHere Passage.routes allClosed z m e l a (hidden B f) b

/-- The requested transfer, proved pointwise before using the host reduction. -/
theorem transfer : Two.Transfer := by
  intro B c n h d P o p
  exact (noPositive ⟨c,n,d,caps _ c n⟩ P o p).elim

theorem lower : LeapsInBounds.CoveringDesign.LowerBound 16 7 3 24 :=
  Two.reduceTen.mpr transfer

/-- The corresponding statement for charts attached to actual covers. -/
theorem charts : Two.Enumerated := Two.reduceCharts.mp lower

theorem sharpBounds : LowerBound 16 7 3 24 ∧ UpperBound 16 7 3 24 :=
  ⟨lower,Belic.upper⟩

theorem minimum :
    IsLeast {n : ℕ | ∃ B : Finset (Finset (Fin 16)), IsCovering 16 7 3 B ∧ B.card = n} 24 :=
  least_of_bounds lower Belic.upper

theorem equality : coveringNumber 16 7 3 existsCover = 24 :=
  value_of_bounds lower Belic.upper existsCover

#check @Cover24.noPositive
#check @Cover24.transfer
#check @Cover24.lower
#check @Cover24.charts
#check @Cover24.sharpBounds
#check @Cover24.minimum
#check @Cover24.equality
#print axioms Cover24.Frame.exhaustive
#print axioms Cover24.Frame.markedAll
#print axioms Cover24.noPositive
#print axioms Cover24.transfer
#print axioms Cover24.lower
#print axioms Cover24.charts
#print axioms Cover24.Belic.upper
#print axioms Cover24.sharpBounds
#print axioms Cover24.minimum
#print axioms Cover24.equality
end Cover24
