# Prerequisites and prerequisites checklist

- Approved Azure subscription with resource registration and cost guardrails, Azure CLI and Terraform >= 1.6.
- AzureRM provider 4.x and appropriate permissions for resource group, network, Log Analytics and AVD resources.
- For real session hosts: eligible Windows 11 Enterprise multi-session licensing, compatible supported images and region-specific VM quota, an Entra tenant, AVD service requirements, host join configuration, user assignments and login roles.
- Review [current Microsoft AVD prerequisites](https://learn.microsoft.com/azure/virtual-desktop/prerequisites), [required URLs](https://learn.microsoft.com/azure/virtual-desktop/required-fqdn-endpoint), [Microsoft Entra joined session hosts](https://learn.microsoft.com/azure/virtual-desktop/azure-ad-joined-session-hosts), [FSLogix](https://learn.microsoft.com/fslogix/overview-what-is-fslogix) and your current provider documentation before creating resources.
- For production, configure remote Terraform state, approvals, secrets handling, Azure Policy, RBAC and cost alerts.

## Deployment gates

1. Define user and workload types (pooled full desktop vs RemoteApp), concurrency and data classification.
2. Validate network prefixes against all connected environments. Confirm DNS and required outbound AVD traffic.
3. Decide identity architecture and authentication controls; configure required RBAC/group assignments.
4. Decide profile storage architecture with supported authentication and backup.
5. Validate image, VM SKU, OS support, storage, region quota and licensing.
6. Approve cost estimate and cleanup plan, then execute `terraform plan` and peer-review changes.
7. Record deployment evidence and ensure removal of test resources after validation.
