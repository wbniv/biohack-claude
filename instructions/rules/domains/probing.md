---
paths:
  - "**/*.ll"
  - "**/.scratch/**"
  - "**/*.patch"
---
# Domain: batch probing

Fuzzing, census and replay loops that expect crashes, and patch scratch trees. Loaded when LLVM IR, a `.scratch/` tree or a patch under the working directory is read or written; for `llc`, `opt`, `creduce`, `cvise`, `afl-fuzz`, `ulimit` and `git apply` the `convention-pointer.sh` hook names this file.

**Batch jobs that expect crashes run with core dumps off.** Cap memory too. Fuzzing, census and replay loops abort by design, and each core dump lands in root-owned `/var/lib/systemd/coredump` (1 GB in 20 minutes filled the disk on 2026‑09‑29). Use `ulimit -c 0` and `ulimit -v 2000000`, or `--ulimit core=0` and `--memory` for containers, on every compiler-bug probe: uncapped `llc` probes reached 4.5 GB each on 2026‑09‑30 and the OOM killer took the desktop with them. The hourly `disk-hygiene.timer` is the safety net; what it removes, and the root-only caps, are in [`~/README.md` §5](../../../../../README.md#5-root-level-disk-settings-not-stored-in-files).

**`git apply` does nothing inside a subdirectory of another repo.** Under `~` or a project's gitignored `build/`, patch paths resolve against the outer repo, and it exits 0 having changed nothing (57 "applied" patches, 2026‑10‑01). Run `git init -q` in the scratch tree first, and prove each patch landed.
