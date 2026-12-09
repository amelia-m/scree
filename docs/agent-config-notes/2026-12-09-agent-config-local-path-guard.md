# Note for agent-config: a check that keeps local paths out of commits

Drafted: 2026-12-09, by Claude Code (Claude Opus 5.5) in a Scree session, for Amelia to carry to agent-config.
Status: sent to agent-config by Amelia on 2026-12-09; nothing in agent-config has been read or changed from here, so names below that refer to agent-config (scripts, folders) are guesses to check there.

## What happened

The path came from an agent-drafted handoff.
The claude.ai session (Claude) that named and set up Scree wrote `docs/HANDOFF.md` into Amelia's local clone as its handoff to the next session, and its "Repo state" section gave the clone's full Windows path, which names her user account.
That session could not push (GitHub returned 403), so the file went into Scree's first commit (2026-12-01), made by Amelia from the files the agent had left.
The repository is public, and the line stayed in every commit until a repository review found it on 2026-12-09 (finding D1).
It was removed by a history rewrite and force-push of `main` and the working branch on 2026-12-09 (Amelia: "y", then "fine, double check everything").
GitHub still serves the old commits by ID until it garbage-collects them, and anyone who cloned before then keeps them.

The global rule "Keep infrastructure identifiers out of instruction and notes files" already forbids this ("the full local path of a confidential project"), but nothing enforced it: the session that wrote the file could not see the rule's intent applied to its own handoff, and no check ran at commit time.

## Amelia's decision

Amelia, 2026-12-09, on the suggestion of "a pre-commit or CI check that rejects Windows user-folder paths in tracked files ... in this repository or in agent-config for all your repositories": "y draft note for agent-config".

## Proposal

A small checker script, deployed by agent-config to every repository Amelia owns, run in two places:

1. **Locally, as a pre-commit hook**, on the staged changes only (added lines), so it is fast and only blames new text.
2. **On GitHub, as a CI step** on push and pull request, over the changed lines, because a hook is local: it does not run in cloud sessions, on another machine, or when a commit is made with `--no-verify`.

It fails (exit non-zero) when an added line matches a local-path pattern, and names the file, line number and which pattern matched, without printing the matched text in CI logs (a public repository's logs are public too).

### Patterns (first draft)

- Windows user folders: `[A-Za-z]:[\\/]+Users[\\/]+` followed by a name that is not a placeholder.
- The same through OneDrive or synced folders: `OneDrive - `, `[\\/]AppData[\\/]`.
- macOS and Linux home folders with a real name: `/Users/<name>/`, `/home/<name>/`.
- UNC and mapped shares: `\\\\<server>\\`.

### Allowed (so the check does not fire on correct work)

- Placeholders: `<user>`, `<you>`, `%USERPROFILE%`, `$HOME`, `~`, `$env:USERPROFILE`, `/home/user/` (the cloud container's generic path).
- Paths in a repository's own documentation of the check itself, through an allowlist file (for example `.agents/path-guard-allow.txt`) listing exact file and line patterns.
- Amelia's commit identities, which the global rules already allow.

### Handoffs written by agents

Since the leak came from an agent writing a handoff, the check alone treats the symptom.
Proposed addition to agent-config's rules or handoff guidance: a handoff, status or notes file says where something lives indirectly ("Amelia's local clone", "the repository root"), never by a full local path, and an agent re-reads its own handoff for paths, hostnames and account names before leaving it for a commit.
The global rule on infrastructure identifiers already lists "the full local path of a confidential project"; this would name handoffs explicitly and cover any local path, not only confidential ones.

## How to test it (per the global rule on checks)

- **Known-good first:** run it over the current history of a few of Amelia's repositories before switching it on; any hit is either a real leak to report or a pattern to narrow. A pattern that cannot tell the two apart is dropped, not tuned forever.
- **Make it fail on purpose:** a test that stages a line with a made-up path of the right shape (invented user name) and checks that the hook refuses it and names the file and line; and one with each placeholder, checking it passes.
- **Test data is made up:** no real user names or paths in the tests.

## Open points for Amelia

1. Scope: every repository she owns, or only public ones? Work repositories (NSWERS, NEAR and others) have their own rules and may need their own variant.
2. Repositories contributed to by fork: the hook could run locally (through `.git/hooks`, never committed); the CI step should not be added there, since upstream never asked for it.
3. Whether the CI step also scans the whole history once (to find any older leak), or only changed lines from now on.
4. Where the patterns live: in agent-config only, or with a per-repository addition file.
5. Whether a hit in a cloud session should stop the commit (hook installed by the setup script) or only be caught later by CI.
6. Whether to add the handoff wording above to the global rules, a handoff template, or both.

## What this note does not cover

- Credentials and tokens: GitHub's secret scanning and push protection already cover many token formats; whether to add a general secret scanner (for example gitleaks) is a separate decision.
- Other identifiers in the same global rule (hostnames, database names, internal URLs): the same checker could take more patterns later, but each needs its own known-good test first.
