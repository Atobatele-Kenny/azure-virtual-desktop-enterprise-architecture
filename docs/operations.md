# Operations and validation runbook

## Pre-deployment

- Confirm approval, subscription, tenant, budget and owner. Run `az account show` and record ID privately.
- Run `terraform fmt -check -recursive`, `terraform init -backend=false` and `terraform validate` in the example environment.
- Examine `terraform plan` for resource count, naming collisions, region availability and incremental cost.

## After deploying the control plane

- Verify workspace and desktop app group association, host pool settings, region, Log Analytics resource and subnet/NSG.
- A control-plane-only deployment is intentionally **not functional** for users; session hosts are disabled by default.

## Validating a real session host

- Check host pool registration state, host health, agent status and image/extension versions.
- Validate supported join state and user login using an assigned test identity.
- Test full desktop, session persistence, FSLogix attach (if configured), application connectivity, latency, scale behavior and sign-out.
- Review diagnostics and failure rates, deploy update rings, configure backups and follow a documented recovery procedure.

## Cleanup

- Export evidence that is not sensitive. Verify any profile data retention needs before `terraform destroy`.
- Remove residual state/storage, registration tokens and test assignments. Check billing for orphaned disks, snapshots, log ingestion or network resources.
