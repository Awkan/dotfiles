# Review round: one commit per kind of change

Whenever you commit the fixes for review comments on a merge request, mine or one I took over,
whatever the repository. The first push of an MR is not concerned: it usually goes as one commit.

- **Split by kind, then by subject.** One commit per conventional type (`fix`, `refactor`, `test`,
  `docs`, `style`), and inside a type one commit per subject when two subjects have nothing in
  common. A rename and a behaviour change never share a commit.
- **Order them so each one builds.** A behaviour fix first, then the renames, then the tests and the
  docs that follow them. Every commit passes the code style and the static analysis on its own.
- **Commit as you go.** When the changes touch the same files, commit each group once it is done,
  rather than splitting one big working tree afterwards.
- **Each reply cites the commit that addressed its thread**, so the reviewer opens only what
  concerns them.
- No need to ask me whether to split: "commit + push" on a review round means this.
