import Lean.Replay

/-!
An optional kernel replay after `lake build`. Read the most complete part
of each project module, including its private declarations. Import only the
external dependencies into the base environment, then ask Lean's kernel to
replay the project declarations. This uses the same replay routine as
`leanchecker`, sharing one import of the mathlib dependencies.
-/

open Lean

private def readFullModule (mod : Name) : IO ModuleData := do
  let path ← findOLean mod
  let mut paths := #[path]
  for lvl in [OLeanLevel.server, OLeanLevel.private] do
    let p := lvl.adjustFileName path
    if ← p.pathExists then paths := paths.push p
  let parts ← readModuleDataParts paths
  let some (data, _) := parts.back? | throw <| IO.userError s!"Missing data for {mod}"
  return data

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let root ← readFullModule `LPP
  let mut mods : NameSet := {}
  for imp in root.imports do
    if (`LPP).isPrefixOf imp.module then mods := mods.insert imp.module
  if mods.isEmpty then throw <| IO.userError "Empty project import list"
  let mut deps : NameSet := {}
  let mut pending : Array (Name × ModuleData) := #[]
  let mut count := 0
  let mut generated := 0
  let mut files := 0
  for mod in mods.insert `LPP do
    let data ← if mod == `LPP then pure root else readFullModule mod
    files := files + 1
    for imp in data.imports do
      if (`LPP).isPrefixOf imp.module then
        unless mods.contains imp.module do throw <| IO.userError s!"Missing import {imp.module}"
      else
        deps := deps.insert imp.module
    for ci in data.constants do
      -- Only allow the two kinds of compiler-generated implementation
      -- declarations observed in this project. They are never proof inputs.
      if ci.isUnsafe || ci.isPartial then
        let name := ci.name.toString
        unless name.endsWith "._unsafe_rec" || name.endsWith ".ctorIdx._impl" do
          throw <| IO.userError s!"Unexpected declaration excluded by kernel replay: {ci.name}"
        IO.println s!"Skipped by Kernel.Environment.replay: {ci.name}"
        generated := generated + 1
        continue
      if let .axiomInfo _ := ci then throw <| IO.userError s!"Project axiom {ci.name}"
      count := count + 1
    pending := pending.push (mod,data)
  let mut imports := #[]
  for dep in deps do imports := imports.push ({ module := dep } : Import)
  -- LPP uses ordinary imports. Match that visibility for external
  -- dependencies, so the kernel does not unfold private implementations.
  let base ← importModules imports {} (level := .exported)
  for mod in base.header.moduleNames do
    if (`LPP).isPrefixOf mod then throw <| IO.userError s!"Unexpected project dependency {mod}"
  IO.println s!"Replaying {count} declarations from {files} modules ({generated} unsafe or partial declarations excluded)"
  (← IO.getStdout).flush
  let mut env := base.toKernelEnv
  let mut done : NameSet := {}
  while !pending.isEmpty do
    let mut next := #[]
    for (mod, data) in pending do
      if data.imports.any (fun imp => mods.contains imp.module && !done.contains imp.module) then
        next := next.push (mod, data)
        continue
      let mut decls : Std.HashMap Name ConstantInfo := {}
      for ci in data.constants do decls := decls.insert ci.name ci
      if (← IO.getEnv "LPP_REPLAY_VERBOSE") == some "1" then
        IO.println s!"Checking {mod}"
        (← IO.getStdout).flush
      try
        env ← env.replay decls
      catch e =>
        throw <| IO.userError s!"Replay failed in {mod}: {e}"
      done := done.insert mod
    if next.size == pending.size then throw <| IO.userError "Cycle in the project imports"
    IO.println s!"{files - next.size}/{files} modules checked"
    (← IO.getStdout).flush
    pending := next
  IO.println "Kernel replay passed."
