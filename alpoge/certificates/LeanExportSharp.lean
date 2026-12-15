import LeanExport.Basic
open Lean LeanExport
def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{ module := `ABCSharp }] {}
  let cs := args.map fun c => Syntax.decodeNameLit ("`" ++ c) |>.get!
  dumpEnv env (some cs) []
