module
public import Review24
public import Named24
public import ChangedJoins
public import ChangedSearch
public import ChangedEnd
/-!
# C(16,7,3) = 24, combined verification root

The construction is due to Rade Belic and the computer-assisted equality
to Eric Dwares, https://hexagonmath.org/pdf/2612.05611v1.
Andre N., research direction at Pan Arabica Systems.
Ada Folio, AI research assistant.

The marked counts and the controls are independent of the proof of
the lower bound. See Final24 for the direct host statement.
-/
set_option Elab.async false
set_option maxHeartbeats 6000000
@[expose] public section

namespace Cover24
open LeapsInBounds.CoveringDesign

/-- The original, unmodified lower and upper predicates with equality
    of the attained minimum, followed by the two local class counts. -/
theorem formal24 :
    LowerBound 16 7 3 24 ∧ UpperBound 16 7 3 24 ∧
    coveringNumber 16 7 3 existsCover = 24 ∧
    Fintype.card Frame.Orbit = 109341 ∧ Fintype.card Frame.Partners.Classes = 140057 :=
  ⟨lowerDirect,Belic.upper,equality,Frame.numberOfOrbits,Frame.Partners.countPartners⟩

namespace Junction
open Residual Finish

/-- Completeness with sizes for the three residual dictionaries. -/
theorem dictionarySizes :
    (Full 2 Basis2.database ∧ Full 3 Basis3.database ∧ Full 4 Basis4.database) ∧
    (Basis2.database.count = 1 ∧ Basis3.database.count = 13842 ∧ Basis4.database.count = 288) ∧
    (Basis2.database.answers.size = 1 ∧ Basis3.database.answers.size = 73195 ∧
     Basis4.database.answers.size = 1063) :=
  ⟨⟨Basis2.all,Basis3.all,Basis4.all⟩,by decide +kernel,by decide +kernel⟩

end Junction

#check Cover24.formal24
#check Cover24.Frame.markedFamily
#check Cover24.Frame.markedFamilyBound
#check Cover24.Frame.localSizes
#check Cover24.explicitMinimum
#check Cover24.transfer
#check Cover24.Seam.exactMarkedJoins
#check Cover24.Frame.Partners.counts
#check Cover24.Frame.leastInventory
#check Cover24.Frame.tiedOmission
#check Cover24.Frame.Partners.serves_iff
#check Cover24.Frame.Partners.leastMarked
#print axioms Cover24.lowerDirect
#print axioms Cover24.lower
#print axioms Cover24.transfer
#print axioms Cover24.minimum
#print axioms Cover24.equality
#print axioms Cover24.explicitMinimum
#print axioms Cover24.Frame.Partners.counts
#print axioms Cover24.Junction.dictionarySizes
#print axioms Cover24.formal24
#print axioms Cover24.Frame.localSizes
end Cover24
