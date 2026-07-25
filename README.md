# baskerville-mycroft

The SMT-backed oracle for [Baskerville](https://github.com/afcondon/purescript-baskerville):
Baskerville's ⊨ seam extended past enumerable world spaces. The claim universe
stays finite; an SMT solver ([mycroft](https://github.com/afcondon/purescript-mycroft))
replaces world enumeration; unsat cores answer *"which observations force this claim?"*

`Baskerville.Conformance.Smt` mirrors the counting oracle in
`Baskerville.Conformance` one instrument for one — `entailed`, `unsound`, `gap`,
`explainOr` — each claim asked with a single query inside a push/pop scope, plus
one the counting oracle can't offer: `whyEntailed`, the unsat core over the named
observations (the ⊨-side twin of ⊢'s `axiomsBehind`).

## Dependencies

- [`baskerville-core`](https://github.com/afcondon/purescript-baskerville) — the inference kernel and the conformance seam
- [`mycroft`](https://github.com/afcondon/purescript-mycroft) — the SMT solver wrapper (needs a `z3` binary on `PATH` at runtime)

## Build

```bash
spago build
spago test    # requires z3 installed
```
