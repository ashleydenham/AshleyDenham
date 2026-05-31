# Ashley Agent v1 — Control / Ops Repo

> **Staging note.** This folder was authored in a remote Claude Code web session,
> which can only write to the `ashleydenham/ashleydenham` repo. The plan calls for
> these files to live in a **new private repo `Ashley-Agent-V1`**. Run
> [`scripts/bootstrap-repo.sh`](scripts/bootstrap-repo.sh) locally (or follow
> [`BOOTSTRAP.md`](BOOTSTRAP.md)) to create that repo and transplant this folder
> as its root. After transplanting, this folder can be deleted from the portfolio repo.

This is the **operating manual** for **Ashley Agent v1** — the Hermes personal
chief-of-staff agent running on the Mac Studio. It holds the charter, the
build-out roadmap, runbooks, the capability spec, and **redacted** config
snapshots. It is **not** a copy of Hermes source (that lives on the Studio at
`~/.hermes`), and it contains **no secrets, tokens, or databases**.

## Map

| Path | What |
|---|---|
| [`PROJECT.md`](PROJECT.md) | Mission, system topology, current state |
| [`decisions.md`](decisions.md) | Decision log (the locked calls + rationale) |
| [`docs/capability-spec.md`](docs/capability-spec.md) | What the agent should be able to do (target behavior) |
| [`.planning/roadmap.md`](.planning/roadmap.md) | Phased roadmap with per-part execution location + checklists |
| [`runbooks/`](runbooks/) | Backup/restore, update, gateway restart, Telegram consolidation |
| [`snapshots/`](snapshots/) | Redacted config templates pulled from the Studio |
| [`memory/`](memory/) | Durable context files for the GSD memory system |
| [`BOOTSTRAP.md`](BOOTSTRAP.md) | How to create the private repo + run `/gsd:new-project` |

## The one rule that governs everything

**The agent runtime spends $0.** It runs on **local models (Mac Studio, 128 GB)**
plus **free Grok 4.3 (Grok Heavy)** only. The **paid Claude API is never wired into
Hermes** — Claude (Claude Code / Max x20), Codex, and Google Pro are for *building*
the system, not for the running agent. See [`decisions.md`](decisions.md) D1.
