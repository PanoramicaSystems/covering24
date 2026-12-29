module
public import Final24
public import Work24
public import ThreeControls
public import DetectMissing
public import Mismatch
public import NarrowB20
public import RollA2Plan
/-!
# Combined replay root
The extra controls do not enter the proof of the bound. Two earlier
finite tables are kept for negative tests BadCompact and BadRoll.
-/
set_option Elab.async false
@[expose] public section

#check Cover24.Frame.exactInventory
#check Cover24.Frame.numberOfOrbits
#check Cover24.Frame.twoMarks
#check Cover24.Frame.afterOrdinaryCeiling
#check Cover24.Controls.nearMiss
#check Cover24.lower
#check Cover24.minimum
#check Cover24.equality
#print axioms Cover24.Frame.exactInventory
#print axioms Cover24.Frame.numberOfOrbits
#print axioms Cover24.Frame.twoMarks
#print axioms Cover24.Frame.afterOrdinaryCeiling
#print axioms Cover24.Controls.nearMiss
#print axioms Cover24.lower
#print axioms Cover24.minimum
#print axioms Cover24.equality
#print axioms Cover24.Quantities.firstPass
#print axioms Cover24.Quantities.intervalCount
#print axioms Cover24.Quantities.packetCount
#print axioms Cover24.Quantities.sizes
#print axioms Cover24.Seam.Mismatch.incompatible
