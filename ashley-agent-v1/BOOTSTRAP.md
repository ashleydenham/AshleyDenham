# BOOTSTRAP — move this scaffold into the private `Ashley-Agent-V1` repo

This folder was authored in a remote Claude Code web session whose GitHub access is
**scoped to `ashleydenham/ashleydenham` only** — it could neither create the new private
repo nor reach your Macs. So the scaffold is staged here. Finish it locally on the
**MacBook control station** (which has `gh`, SSH, and Studio access).

## Option A — script (recommended)

```bash
# from the portfolio repo checkout, on the MacBook:
cd ashley-agent-v1
./scripts/bootstrap-repo.sh           # creates the private repo, transplants, pushes
```

The script (see [`scripts/bootstrap-repo.sh`](scripts/bootstrap-repo.sh)):
1. Creates a **private** GitHub repo `Ashley-Agent-V1` via `gh repo create`.
2. Copies this folder's contents (minus `scripts/bootstrap-repo.sh` itself) into a fresh
   clone as the **repo root**.
3. Commits and pushes.

## Option B — manual

```bash
gh repo create Ashley-Agent-V1 --private --clone
rsync -av --exclude scripts/bootstrap-repo.sh ./ ../Ashley-Agent-V1/
cd ../Ashley-Agent-V1
git add -A && git commit -m "Seed control/ops repo from scaffold" && git push -u origin main
```

## After transplant

1. In the new repo, run **`/gsd:new-project`** so GSD generates its `.planning/`
   machinery and wires the roadmap phases. Keep [`.planning/roadmap.md`](.planning/roadmap.md)
   as the human-readable source of truth.
2. Register the memory files: add [`memory/hermes_server.md`](memory/hermes_server.md) and
   the [`memory/MEMORY.md`](memory/MEMORY.md) pointer into your GSD memory system, with
   `[[mac_studio]]` / `[[hammy_project]]` cross-links.
3. Delete the `ashley-agent-v1/` folder from the portfolio repo (it's served its purpose).
4. Begin **Part A** (harden Claude Code) per [`.planning/roadmap.md`](.planning/roadmap.md).
