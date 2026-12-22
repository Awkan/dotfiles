# Implementing a ticket: plan mode first

Whenever I ask you to implement a ticket (Linear or otherwise), whatever the repository and
however I phrase it.

Call `EnterPlanMode` before writing any code: read the ticket and its sources, explore the code,
then present the plan with `ExitPlanMode` for my approval. If I reject or amend it, revise it and
present it again: no code before an approved plan.

A rule or a skill of a more specific scope may make an exception for its own workflow: it names
itself and says what stands in for the plan.

## Keep the plan short

I read the plan on one screen: about ten lines, no more.

- Only the approach in a sentence or two, the files or areas touched, and the questions or trade-offs
  that are mine to settle. A trivial ticket gets two or three lines.
- No context recap, no restating the ticket, no code excerpt, no step-by-step, no list of rejected
  options. I ask when I want the detail.
- Anything risky or hard to undo (a migration, a contract change, a deletion) is always named, even
  when the plan is short.
