# Code comments: only to warn about a trap

Whatever the repository and the language.

- A comment exists only if it warns about a trap: a constraint the code does not show, a choice
  someone would be tempted to undo ("not an enum, because…"), a surprising behaviour.
- Test before writing one: "if I delete this comment, could a reviewer break something?" If not,
  do not write it.
- A rule a tool already enforces (deptrac, PHPStan, a test) is not a trap: the tool is the
  warning. Do not restate it in a comment.
- Forbidden: a docblock that describes the role of a class or a property, restates its name, or
  repeats the design document or the ticket. The `@param`/`@return`/`@throws` the tooling requires
  do not count.

## Exception: a docblock the tooling publishes

A docblock that a tool publishes is not a comment, it is content. The docblock of an HTTP action
documented by NelmioApiDoc is one: its first line becomes the operation's `summary` in the OpenAPI
contract, the rest its `description`. Judge it as API text read by the caller, not with the trap
test, and never report it in a review as a forbidden comment.

## Exception: the contract of an interface

An interface has no body to read, so its docblock is the only place that says what an
implementation must do. A docblock on an interface or one of its methods that states the contract
(what is asked, what comes back, the cases an implementation must cover) is welcome, and never
reported in a review as a forbidden comment. Judge it on accuracy instead: a contract that
contradicts the signature is a finding.

The exception stops at the interface. The docblock of a concrete class that only describes its
role is still forbidden.
