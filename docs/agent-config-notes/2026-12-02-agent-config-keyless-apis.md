# Note for agent-config: keyless and demo-key API calls in research

Drafted: 2026-12-02, by Claude Code (Claude Opus 5.5) in a Scree session, for Amelia to carry to agent-config.
Status: agent-config's copy records it as received 2026-12-02 (read 2026-12-09); Amelia to confirm (see `TODO.md`).

## What happened

On 2026-12-01, a research agent dispatched from the Scree repository (car-shopping cairn, topic "running costs and data feeds") made two calls to the US Energy Information Administration API using `DEMO_KEY`, the public placeholder key that needs no account.
The first call worked; the second returned HTTP 429 (too many requests) and the agent stopped.
Its task contract said "No sign-ups, accounts, API keys, purchases or form submissions", so the calls sat at the edge of that line.
The agent disclosed them in its output, and the integrating session flagged them to Amelia.

## Amelia's decision

Amelia, 2026-12-02: "I think limited calls to no acct/emo apis should be fine though".
Read as: limited calls to APIs that need no account, or that accept a public demo key, are fine ("emo" taken as "demo"; confirm when adding).

## Proposed wording

For the task-contract skill's default constraints (step 5, the list of usual constraints), and the matching line in any research brief:

> Calls to public APIs that need no account are allowed in research, and so is a provider's documented public demo key (such as api.data.gov's `DEMO_KEY`), within these limits (Amelia, 2026-12-02):
> - a handful of calls per endpoint, only as many as the question needs (proposed: at most 10 per endpoint per task);
> - no sign-ups, registered keys, logins or form submissions, and nothing that sends Amelia's details;
> - the first 429 or other refusal is a stop for that API, as for any blocked fetch: no retry, no other key, no other tool;
> - every such call is listed in the agent's output: the endpoint, how many calls, and what came back.

Possibly also one sentence in the global rules under "A blocked fetch is a stop", since the 429 case belongs there too.

## Open points for Amelia

- Whether "limited" should be a number (the draft proposes at most 10 calls per endpoint per task) or left to judgement.
- Whether the exception covers personal and tool-building projects only, or work projects too when the API serves public data.
  Work-project rules (data classification, EM 48) are untouched by this; the draft assumes public data only.
- Where it lives: the task-contract skill only, or also the global rules.
