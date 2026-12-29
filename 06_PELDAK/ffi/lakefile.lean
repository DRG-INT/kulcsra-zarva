import Lake
open Lake DSL System

package ffi

target gyok.o pkg : FilePath := do
  let forras ← inputTextFile (pkg.dir / "gyok.c")
  buildO (pkg.buildDir / "gyok.o") forras #["-I", (← getLeanIncludeDir).toString] #["-O2", "-fPIC"] "cc"

extern_lib gyok pkg := do
  let o ← gyok.o.fetch
  buildStaticLib (pkg.staticLibDir / nameToStaticLib "gyok") #[o]

@[default_target]
lean_exe ffi where
  root := `Ffi
