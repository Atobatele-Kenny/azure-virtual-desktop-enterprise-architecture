# FinOps — cost and performance assumptions

An accurate AVD cost model needs user concurrency, hours/day, burst patterns, VM size, storage capacity/transactions, log ingestion, data egress, reserved/savings-plan eligibility, licensing and operational requirements. Do not present one VM price as the all-in cost. Avoid claiming fixed monthly spend without region/SKU/tenant context.

Illustrative formulas:

`compute_monthly = sum(host_active_hours * regional_vm_hourly_rate)`

`storage_monthly = provisioned_GiB * price_per_GiB + transactions + backup + replication`

`total = compute + storage + network + logs + licence_adjustments + operations`

**Performance trade-offs:** BreadthFirst spreads user load (experience-first); DepthFirst can consolidate sessions (cost-first), but requires validated session limits and scaling. Assess logon time, application responsiveness, resource saturation, peak concurrency and scale-in drain behavior.

See [Azure pricing calculator](https://azure.microsoft.com/pricing/calculator/) for current prices; capture quotes, assumptions and validation date in a later empirical cost study.
