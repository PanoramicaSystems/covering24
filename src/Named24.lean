module
public import Local24
public import TurnSummary
public import TurnProfile
public import TurnExample
/-!
# Direct tests on an arbitrary family with three prescribed names

The entry is unique up to the marks. The displaying bijections need not
be unique. No further point has to be given a name in advance.
-/
set_option Elab.async false
set_option maxHeartbeats 4500000
set_option maxRecDepth 22000
@[expose] public section
namespace Cover24.Frame
open Two Turns
variable {x y h : Pt}

/-- Exact local classification at a high partner, stated on actual families. -/
theorem markedFamily (d : x ≠ y) (a : h ≠ x) (b : h ≠ y) (L : Family) :
    LocalLink x L ∧ 5 ≤ (atPoint L y).card ↔
      ∃! k, Accepted chosen k ∧ Draws x y h L k :=
  direct allReach separatedChoices d a b

/-- The actual fixed exception, as opposed to a freely chosen exception. -/
theorem markedFamilyBound (d : x ≠ y) (a : h ≠ x) (b : h ≠ y) (L : Family) :
    LocalLink x L ∧ 5 ≤ (atPoint L y).card ∧
      (∀ z : Pt, z ≠ x → z ≠ h → (atPoint L z).card ≤ 5) ↔
      ∃! k, Accepted afterBound k ∧ Draws x y h L k :=
  directBound allReach separatedChoices exactFilter d a b

/-- These are all counts of actual quotients. -/
theorem localSizes :
    Fintype.card Orbit = 109341 ∧ Fintype.card Census.Remaining = 109335 ∧
    Fintype.card Partners.Classes = 140057 ∧ Fintype.card Turns.Orbits = 1629265 ∧
    Fintype.card Turns.Remaining = 1581293 :=
  ⟨numberOfOrbits,afterOrdinaryCeiling,Partners.countPartners,namedCount,namedCeiling⟩

#check markedFamily
#check markedFamilyBound
#check localSizes
#check leastNamed
#check leastWithCeiling
#print axioms markedFamily
#print axioms markedFamilyBound
#print axioms localSizes
end Cover24.Frame
