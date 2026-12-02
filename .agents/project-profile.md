# Project profile: Scree

Rules and facts for agents working in this repository.
See also `docs/HANDOFF.md` for decisions and context.

## AI attribution

Commits carry a `Co-Authored-By:` trailer naming the model that wrote them, taken from the harness at the time of the commit.
Amelia, 2026-12-01: asked "should Scree commits carry a line crediting Claude?", answered "y".
Pull request footers follow the same decision.

## Commit identity

Agent commits use the Claude identity (`Claude <noreply@anthropic.com>`) as author and committer.
Amelia, 2026-12-02: asked "should they use the Claude identity by default, or keep your address unless you ask?", answered "claude".
Cloud sessions set Amelia's name and address through `GIT_AUTHOR_*` and `GIT_COMMITTER_*` environment variables, which override git config, so set those four variables on each commit command.
Commits made before 2026-12-02 stay under Amelia's address (her decision the same day: "leave them").

## Pushing

Delegated.
Amelia, 2026-12-02: "on this project you can push without checking with me".
Per the global rules, a push still follows a clean local review of what is being pushed (for documentation and notes, at least reading the diff; for code, the review skill that fits).
This covers pushing only: force-pushing, rewriting history, deleting unmerged branches or tags, and merging still need her yes each time.
