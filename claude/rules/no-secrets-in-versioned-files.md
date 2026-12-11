# Nothing sensitive in a file about to be versioned

Before any file is staged, committed or pushed — in any repository, `~/.claude` included — read
what is about to go in and check that it holds **no sensitive data**:

- a password, token, API key, private key, session cookie, connection string with credentials;
- a secret's value copied from a vault, a `.env`, SOPS output or a terminal;
- personal or HR data (well-being scores, perf-review content, health, salary), customer or
  production data (ids, e-mails, documents, log excerpts with personal data);
- internal infrastructure detail that maps an attack path (account ids, secret file paths,
  internal hostnames) when the repository is not private.

Check the **staged content** (`git diff --cached`), not only the files you edited: a whole-folder
`git add` brings in what you never opened.

## When something matches

Stop before the commit. Tell me which file, which line, what kind of data — **never repeat the
secret's value**, mask it (`DB_PASSWORD=***`) — and ask for my explicit go. Propose the safer
option with it: remove the line, move the value to an env var or the vault, add the path to
`.gitignore`.

Without my answer, nothing is committed or pushed. A secret already pushed is compromised: say so
and tell me to rotate it, rewriting the history does not unleak it.
