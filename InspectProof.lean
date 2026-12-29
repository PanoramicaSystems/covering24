/- Separate diagnostic. Walk raw constant references without consulting the
   cached axiom extension. It has no role in elaborating any proof. -/
import Lean.Environment
import Lean.Util.FoldConsts
import Lean.Util.Path
open Lean

structure Reach where
  seen : NameSet := {}
  modules : NameSet := {}
  axioms : NameSet := {}
  unsafeNames : NameSet := {}

partial def walk (env : Environment) (n : Name) : StateT Reach IO Unit := do
  if (← get).seen.contains n then return
  let some c := env.checked.get.find? n
    | throw <| IO.userError s!"missing declaration {n}"
  let some midx := env.getModuleIdxFor? n
    | throw <| IO.userError s!"unattributed declaration {n}"
  let mod := env.header.moduleNames[midx.toNat]!
  modify fun s => {s with seen := s.seen.insert n, modules := s.modules.insert mod}
  if let .axiomInfo _ := c then
    modify fun s => {s with axioms := s.axioms.insert n}
  if c.isPartial then throw <| IO.userError s!"partial dependency {n}"
  if c.isUnsafe then
    modify fun s => {s with unsafeNames := s.unsafeNames.insert n}
  for a in c.getUsedConstantsAsSet do walk env a

def showNames (ns : NameSet) := String.intercalate "," (ns.toList.map toString)

unsafe def main (args : List String) : IO Unit := do
  let root :: targets := args | throw <| IO.userError "expected root and targets"
  if targets.isEmpty then throw <| IO.userError "provide target names"
  initSearchPath (← findSysroot)
  withImportModules #[{module := root.toName}] {} fun env => do
    IO.println s!"ROOT\t{root}\t{env.header.moduleNames.size}"
    for m in env.header.moduleNames do IO.println s!"IMPORT\t{m}"
    for t in targets do
      let n := t.toName
      let ((),r) ← (walk env n).run {}
      IO.println s!"DECL\t{t}\t{r.seen.toList.length}\t{r.modules.toList.length}\t{showNames r.axioms}"
      for a in r.axioms do
        unless a == `propext || a == `Quot.sound || a == `Classical.choice do
          throw <| IO.userError s!"unexpected axiom {a}"
      unless r.unsafeNames.isEmpty do throw <| IO.userError s!"unsafe declaration in {t}"
      for m in r.modules do IO.println s!"USES\t{t}\t{m}"
    IO.println "PASS"
