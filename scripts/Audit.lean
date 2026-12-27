import Obstructions
import Lean.Elab.Command
import Lean.DeclarationRange
import Lean.ProjFns
import Lean.Util.CollectAxioms
import Lean.PrettyPrinter

/- Check the project's compiled constants, regardless of the namespaces or syntax
   used to introduce them. Run from the repository root after building Obstructions. -/
open Lean

private def projectModules : IO NameSet := do
  let mut modules : NameSet := {}
  for file in ← System.FilePath.walkDir "." (fun dir =>
      pure (!([".git", ".lake"].contains (dir.fileName.getD "")))) do
    unless file.extension == some "lean" do continue
    let parts := (file.withExtension "").components.dropWhile (· == ".")
    if parts == ["scripts", "Audit"] then continue
    modules := modules.insert (parts.foldl Name.str .anonymous)
  return modules

run_cmd do
  let env ← getEnv
  let modules ← projectModules
  unless modules.contains `Obstructions do
    throwError "Missing Obstructions.lean in the working directory"
  for mod in env.header.moduleNames do
    if (`Obstructions).isPrefixOf mod && !modules.contains mod then
      throwError "Imported project module {mod} has no source file"
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut declared : NameSet := {}
  let mut rows : Array Json := #[]
  let mut checked := 0
  let mut proofs := 0
  for mod in modules do
    let some idx := env.getModuleIdx? mod
      | throwError "Module {mod} is missing from the imports of Obstructions.lean"
    let data := env.header.moduleData[idx.toNat]!
    for ci in data.constants do
      let n := ci.name
      unless (env.find? n).isSome do
        throwError "Missing compiled declaration {n} in {mod}"
      let axioms ← collectAxioms n
      let extra := axioms.filter (!allowed.contains ·)
      unless extra.isEmpty do
        throwError "Unexpected axioms in {mod}, declaration {n}: {extra}"
      checked := checked + 1
      -- This classification affects only the public source theorem count.
      -- Generated lemmas, private proofs and non-theorems were all checked above.
      if let .thmInfo _ := ci then
        proofs := proofs + 1
        if !isPrivateName n && !env.isProjectionFn n && (← findDeclarationRangesCore? n).isSome then
          declared := declared.insert n
          let ty ← Lean.Elab.Command.liftTermElabM do
            withOptions (fun o => (o.setBool `pp.fullNames true).setBool `pp.piBinderTypes true) do
              return (← Lean.PrettyPrinter.ppExpr ci.type).pretty 115
          rows := rows.push (Json.mkObj [("name", toJson n.toString),
            ("module", toJson mod.toString), ("type", toJson ty),
            ("axioms", toJson (axioms.map Name.toString))])
  unless declared.size >= 334 do
    throwError "Found {declared.size} public source theorems, below the v2 coverage floor"
  if let some path ← IO.getEnv "OBSTRUCTIONS_TYPES" then
    IO.FS.writeFile path (String.join (rows.toList.map fun row => row.compress ++ "\n"))
  IO.println s!"Checked {checked} declarations from {modules.size} project modules, including {proofs} theorem constants."
  IO.println s!"Found {declared.size} public source theorems."
