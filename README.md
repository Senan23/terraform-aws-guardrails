# Terraform AWS Guardrails

Reusable Terraform modules and an AWS Organizations SCP that put cost and
governance guardrails around AWS accounts:

- **Tagging policy** — AWS Config rule requiring `Owner`, `Environment`, and
  `CostCenter` tags.
- **Budget alerts** — AWS Budgets notifications at 50/80/100% (forecasted),
  plus Cost Explorer anomaly detection.
- **SCP** — deny creating untagged resources and protect CloudTrail / the
  organization audit trail.

## Principles

- Guardrails, not gates: make the right thing easy and the expensive mistake
  visible early, rather than blocking teams by default.
- Alert on forecast, not just actuals, so there is time to react.
- Every guardrail has an owner and an exception path.

## Usage

```hcl
module "budget_alerts" {
  source             = "./modules/budget-alerts"
  monthly_budget_usd = 1000
  alert_emails       = ["team@example.com"]
}

module "tagging_policy" {
  source = "./modules/tagging-policy"
}
```

Apply `scp/deny-untagged.json` as a Service Control Policy in AWS
Organizations (test in a sandbox OU first).
