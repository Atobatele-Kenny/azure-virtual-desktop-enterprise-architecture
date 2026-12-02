# Azure Virtual Desktop — Enterprise Reference Architecture

[![CI Validation](https://github.com/Atobatele-Kenny/azure-virtual-desktop-enterprise-architecture/actions/workflows/validate.yml/badge.svg)](https://github.com/Atobatele-Kenny/azure-virtual-desktop-enterprise-architecture/actions/workflows/validate.yml)


> Engineering from first principles. An independent, infrastructure-as-code reference implementation for pooled Azure Virtual Desktop (AVD) workloads.

**Status:** Reference implementation / not yet deployment-validated. No Azure resources have been deployed as part of this repository. It is **not** a production-ready blueprint without environment-specific security, identity, compliance and load testing.

## Engineering objectives

I approached this project as a workspace engineering problem rather than a sequence of Azure portal configuration steps. The central question is how to balance user experience, operational complexity, access control, isolation and total cost.

I separated the managed AVD resources, networking and optional session hosts into distinct modules so that their lifecycles and responsibilities remain visible. I deliberately left host enrolment and profile storage outside the automated baseline until the identity and storage decisions can be validated independently.

- **Deployment:** Terraform modules provision an Azure resource group, VNet/subnet/NSG, Log Analytics workspace, AVD host pool (Pooled), desktop application group, workspace and application group association.
- **Session hosts:** An *optional* module creates Windows 11 Enterprise multi-session session-host VMs as a baseline only. These VMs are NOT joined or registered with AVD; a supported join and agent-registration process is intentionally left for an independently validated follow-on. It is disabled by default.
- **Identity:** Customer tenant, licensing, authentication, Conditional Access and host join are environment-specific. See [identity decisions](docs/identity-and-access.md) before attempting session-host deployment.
- **Profiles:** FSLogix is documented as an optional production design rather than provisioned automatically. A profile storage choice requires identity, network, backup, capacity and regional decisions.
- **Operations:** Terraform fmt/validate via GitHub Actions, repository tests, Windows validation script and architecture decision records are supplied. Security review remains manual; static security scanning has not yet been integrated.

## Architecture

```mermaid
flowchart TB
    U[Authorised user] --> ID[Microsoft Entra ID + Conditional Access]
    ID --> C[Azure Virtual Desktop managed service]
    C --> W[Workspace / Desktop Application Group]
    W --> HP[Pooled host pool]
    subgraph Customer Azure subscription
      V[VNet + session host subnet] --> SH[Optional Windows session hosts]
      SH --> APP[Application backend / private endpoints]
      SH -. optional .-> FS[FSLogix profile storage]
      LOG[Log Analytics] -. monitoring .-> SH
    end
    HP --> SH
```

**Boundary:** Microsoft's AVD control-plane services are Microsoft managed; host VMs, networks, profile storage, applications and tenant configuration are customer responsibilities.

## Getting started

1. Review [prerequisites](docs/prerequisites.md), [architecture decisions](architecture/decisions/0001-reference-scope.md) and the current [risk register](docs/risk-register.md).
2. Copy the example variables: `cp terraform/environments/dev/terraform.tfvars.example terraform/environments/dev/terraform.tfvars` (never commit `terraform.tfvars`).
3. Authenticate to your own isolated Azure subscription: `az login`, then `az account set --subscription <subscription-id>`.
4. `cd terraform/environments/dev && terraform init && terraform fmt -check -recursive && terraform validate`.
5. `terraform plan -out=plan.tfplan`, review all resources and any applicable costs, then **only if approved** run `terraform apply plan.tfplan`.
6. Optional baseline VMs require setting `enable_session_hosts=true` and providing a local admin password through secure variables. The module does NOT join or register hosts: without a separate verified enrolment workflow, the deployment will not serve a desktop session.
7. When finished, `terraform destroy` after verifying data retention and resource ownership.

> This creates billable Azure resources if applied. Do not use an employer or customer subscription without approval. Do not commit passwords, private keys, registration tokens, tenant details or state files.

## Project structure

| Path | Purpose |
|---|---|
| `terraform/modules/network` | Session-host subnet, VNet and NSG |
| `terraform/modules/avd-control-plane` | Host pool, workspace and desktop app group |
| `terraform/modules/session-hosts` | Optional session-host VM baseline |
| `terraform/environments/dev` | Isolated demonstration environment composition |
| `architecture/decisions` | Architecture decisions and trade-offs |
| `docs/` | Prerequisites, security, operations, FinOps and testing |
| `scripts/` | Read-only diagnostics and checks |
| `.github/workflows/` | CI/static checks (no cloud deployment) |

## Validation status

| Check | Status |
|---|---|
| Repository structure checks | Passed locally and in CI |
| Terraform formatting | Passed locally and in CI |
| Terraform validation | Passed locally and in CI |
| Azure deployment | Not executed |
| Host join / user sign-in / FSLogix | Not tested |
| Performance / recovery | Not tested |

## Intended follow-on milestones

- Build a test tenant/subscription deployment and record a reproducible deployment log.
- Validate identity and session host join approach, image suitability and security baselines.
- Add an optional FSLogix Azure Files module after choosing a supported authentication architecture.
- Test scaling plans, monitoring diagnostic categories, backup/recovery and sample RemoteApp delivery.
- Produce a cost model using actual region, VM series, concurrency and schedules.

## Ownership and independence

Created as an independent educational/reference engineering project. No customer or employer source code, designs, secrets, endpoints or private operational information are included. See [SECURITY.md](SECURITY.md).

## License

MIT — see [LICENSE](LICENSE). Microsoft and Azure are trademarks of Microsoft Corporation; this project is not affiliated with or endorsed by Microsoft.
