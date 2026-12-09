<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://thsis.org/brand/readme-dark.png">
  <img alt="Thesis" src="https://thsis.org/brand/readme-light.png" width="100%">
</picture>

# ThesisLib

Definitions that Thesis's statements need and that Mathlib does not have yet, maintained by Thesis on the Mathlib the board pins. It is a layer on upstream, not a fork: Mathlib, CSLib, and PhysLib are used as published, and anything here is meant to move upstream and be deleted.

| Module | Defines | Used by |
| --- | --- | --- |
| `ThesisLib.Graph.Connectivity` | `ThesisLib.IsKConnected`, vertex connectivity | Thomassen's chord and line-graph conjectures, Fleischner, Lovász path removal |
| `ThesisLib.Graph.Minor` | `ThesisLib.HasCliqueMinor` | Hadwiger's conjecture |
| `ThesisLib.Graph.Planar` | `ThesisLib.IsPlanar` (a drawing in the plane) | Erdős problems 1018 and 1019 |
| `ThesisLib.Digraph.Cycle` | `ThesisLib.IsDirectedCycle` | Caccetta–Häggkvist, Bermond–Thomassen, Hoàng–Reed, Chudnovsky–Seymour–Sullivan |
| `ThesisLib.Multigraph.Flow` | `cut`, `Bridgeless`, `EdgeConnected`, `HasNowhereZeroFlow` in `ThesisLib.Multigraph` | Tutte's 3-flow and 5-flow conjectures, Jain's unit vector flow conjecture |

## Rules

- A definition belongs here when a statement needs it, Mathlib (and CSLib or PhysLib, where a statement uses them) does not have it, and more than one statement would otherwise define it. A definition only one statement uses may stay in that statement's file.
- A definition is part of every statement that uses it, so it is reviewed the way a statement is: a person checks that it says what the mathematics means before any statement using it is posted. Changing a definition changes those statements; their reviews are redone.
- Everything is in the `ThesisLib` namespace, so a later Mathlib with the same names never clashes.
- Each module's header says where its definitions belong upstream. When upstream has one, the statements switch to it at the next Mathlib pin, and the definition here is deleted.
- Lemmas worth sharing between proofs may be added too, proved without `sorry`, under the same rules the checker applies to proofs.

## Using it

ThesisLib is a Lake package on the Mathlib the board pins (lakefile.toml). The board's statements and the proofs repository (https://github.com/hypothsis/proofs) require it at a fixed commit, so every statement and every proof sees the same definitions, and a proof may `import ThesisLib` or any of its modules: the checker allows those imports. Another project can require it the same way, on the same Mathlib:

```toml
[[require]]
name = "thesislib"
git = "https://git.thsis.org/thsis/thesislib.git"
rev = "<a commit on main>"
```

## Contributing

A new definition, or a change to one, is a pull request to this repository (https://git.thsis.org/thsis/thesislib), with the statement or statements that need it named in the description. It is not a unit submission and earns no points. A person reviews it against the rules above, and once it is merged the board moves its pin to the new commit; a changed definition also sends the statements that use it back for review.

## License

MIT (LICENSE).
