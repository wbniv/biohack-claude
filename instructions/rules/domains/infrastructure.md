---
paths:
  - "**/*.tf"
  - "**/*.tfvars"
  - "**/*.pkr.hcl"
  - "**/deploy.sh"
  - "**/user-data.sh"
  - "**/Caddyfile.tpl"
  - "**/regions.conf"
  - "**/infrastructure/**"
---

# Domain: infrastructure

Terraform, AWS, regions, secrets, images and deployment. Loaded when a matching file under the working directory is read or written; for Terraform, OpenTofu, AWS CLI and Packer commands the `convention-pointer.sh` hook names this file.

**Terraform** (not CloudFormation, Pulumi, or CDK) for all IaC.

**One Terraform module per server role.** Each server role (`app`, `bastion`, `build`, `monitoring`, `database`, `load-generator`, etc.) gets its own module under `infrastructure/aws/modules/`. Never inline EC2/ASG resources directly in the region module. This pays double dividends: the standard module benefits (encapsulation, reuse, testability) plus multi-region becomes trivial — instantiate the same module once per region with region-specific variables, and the role's full configuration travels with it. Adding a new region is `module "app_bangkok" { source = "../modules/app" … }`, not a copy-paste sprawl.

**Per-project IAM user.** Each project gets its own `{abbr}-terraform` IAM user (e.g. `sl-terraform`, `gc-terraform`). Never share across projects.

**Per-domain / per-project credentials — never share creds across domains.** Each domain (and each project) gets its **own** scoped credentials — its own Cloudflare API token, its own `.env`, its own SSM path (e.g. `/rg-app/cloudflare/*`, `/wf-org/cloudflare/*`). Never source one domain's `.env` or token to operate on another domain, even within the same Cloudflare account. A leaked or rotated token then blast-radiuses exactly one domain. When a task needs creds for domain X and they aren't set up yet, mint X's own token — don't borrow Y's.

**"Primary region" = currently serving traffic.** Use "primary region" to mean whichever region is actively accepting production traffic — not "first in the config file" or "default". Make it dynamic where possible (Route 53 health checks, a live flag) rather than positional. Never use "default region" as a synonym.

**App region ≠ infra region.** The region that handles user traffic and the region that hosts infra roles (monitoring, build server, bastion, load generator) are typically different. Never assume they're the same. Consult the project's region config (e.g. `regions.conf`, `parse-regions.sh find-role monitoring`) to discover which region owns which role — don't hardcode region names in scripts.

**Region selection: closest to users, cheapest full-stack price.** Start with the region where the app's users actually are — latency matters. Within that geography, pick the cheapest option, but verify the full stack before committing: (1) Graviton (t4g/c7g/m7g) is not available in every region — fall back to AMD (t3a/c6a) if absent; (2) not every service is offered in every region — a secondary DC may lack RDS Multi-AZ, certain EC2 families, or S3 Transfer Acceleration; (3) cross-region and internet egress costs vary significantly — model traffic flows before choosing; (4) secondary/newer DCs sometimes have premium pricing on specific services (NAT Gateway, data transfer, EBS) that erases the compute savings. Small latency trade-offs for meaningful cost savings are acceptable; always price the full stack, not just the EC2 line.

**All secrets** go in AWS SSM Parameter Store as `SecureString`. Never commit secrets or bake them into Docker images.

**Cost breakdown in every infra plan.** When creating or modifying AWS resources, include per-unit pricing and monthly total — both the new cost and any savings vs current state.

**Terraform state locks.** Never force-unlock without diagnosing first: `ps aux | grep terraform`, check the lock's `Created` timestamp and `Who` field. Only force-unlock if clearly orphaned with no matching process.

**ECR/S3 before ASG scale-up.** Always ensure container images and deployment bundles are pushed before scaling up ASG instances — fresh instances self-deploy from the registry on boot, so stale artifacts mean stale code.

**Baked AMIs are the standard deployment unit.** Pushing to ECR alone is not enough. Verify the full chain: build → push ECR → bake AMI → launch. Skipping any step means instances run old code.

**TLS certs via monitoring server only.** Never provision Let's Encrypt certs directly on app instances — use the monitoring server, a CI step, or cert-manager. Direct instance provisioning burns rate limits (5 certs per 168h per domain).

**Scale down test infra immediately.** Tear down load/test instances as soon as the test run completes — don't leave them running.

**Push before deploy.** CD pipelines deploy from the remote branch, not local HEAD. Always push commits before triggering a deploy.

**Design for N, not 1.** Always design scripts, diagrams, and tooling for multiple app servers behind an ASG — never hardcode single-instance assumptions. A single running instance is a development-phase state, not the target architecture. Fan out to all instances; show "App Server 1..N" in diagrams. Low current traffic is not a reason to defer this — build the skeleton that scales.

**parking-space** is the reference implementation for infrastructure patterns, deployment architecture, and hook design.

**Fix forward, not in place.** SSH into the broken instance and test your fix directly on the live box — iterating against real state is 100× faster feedback than cycling a replacement. Once validated, land the fix in the source: `deploy.sh`, `user-data.sh`, `Caddyfile.tpl`, or whatever script owns that configuration. The live box is the test bench; the scripts are the source of truth. Cycle or redeploy afterward to confirm the fix flows through cleanly end-to-end. **But "fix" doesn't always mean code** — if the problem is stale data or a legacy artifact that won't recur, clean it up and move on. Don't add defensive code for one-off issues.
