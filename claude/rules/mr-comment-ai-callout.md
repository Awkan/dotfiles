# Comments I post through you on a merge request or a pull request

Every comment you post on my behalf on a GitLab merge request or a GitHub pull request: a general
note, an inline diff comment, a reply in a thread.

- **Mark it as written by Claude.** When the workflow you follow already adds its own AI marker,
  keep that marker and do not add a second one. Otherwise start with
  `🤖 _Auto-generated reply from Claude Code._`, then a blank line. The reader must know the
  comment was written by Claude, even though it is posted from my account.
- **Answer an existing thread inside it.** When the subject already has a thread, post a reply in that
  thread, never a new thread or a general note. On GitLab, a draft reply takes
  `in_reply_to_discussion_id` and no `position`. Check afterwards that it landed in the thread.
- **Language: a reply is in the language of the thread's first comment.** A new comment or thread
  follows the workflow you use, English when none says.
- **Plain, natural English** (`plain-natural-english.md`). Before you show me a comment, read it
  back as a fluent English speaker would: rewrite any sentence that sounds translated from French,
  or that packs several facts into one line.
- **Space it out only when it helps the reader**: a blank line between distinct points, a list for
  several places or options. Never as a habit.
- **A rewrite changes the form, not the content.** When you rework a comment's English or its
  layout, never add a sentence (a summary, a "why it matters") and never drop a fact.
- It applies to the comments a review skill drafts (`review-mr`), whatever its own template says:
  the template sets the bold label and the order, not the wording.
- It does not apply to the description I ask you to write when opening an MR or a PR.
