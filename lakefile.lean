import Lake
open Lake DSL

package "QueryPaper" where
  version := v!"0.1.0"

lean_lib «QueryPaper» where
  -- add library configuration options here

@[default_target]
lean_exe "querypaper" where
  root := `Main
