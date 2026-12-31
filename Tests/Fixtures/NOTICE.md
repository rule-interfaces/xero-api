# Notice

The fifteen `*.yaml` files in this folder are Xero's descriptions of its API, copied from
https://github.com/XeroAPI/Xero-OpenAPI at commit `154bf85f474d` (committed 3 December 2026), under the same names.
They were first copied on 28 December 2026.
The weekly update (`.github/workflows/update.yml`) copies them again, by the addresses in `source.json`.

They are licensed under the MIT License, whose text stands in `LICENSE` beside them as it stands in that repository:
Copyright (c) 2017 Xero Developer API. The README of that repository states the same licence with
Copyright (c) 2019 Xero Limited. Both copyright lines apply. This package is not affiliated with Xero.

## Changed

One file is changed: in `xero_bankfeeds_v2.yaml` the lines that hold only the closing quote of a quoted text are
indented. YAML 1.2 does not allow such a line to stand at the start of the line, and the values read are the same.
The other files are unchanged.

`vendor/xero_bankfeeds_v2.yaml` is that file as Xero has it. The weekly update does not write the indented copy; it
stops when Xero's file differs from the one in `vendor`, and the change is then made to both by hand.

## Parts

One namespace for each address of the API, and one more where two descriptions give one address the same path.

| Namespace | Address | Description |
|---|---|---|
| `Xero.Accounting` | `api.xero.com/api.xro/2.0` | `xero_accounting` |
| `Xero.Account.Data` | `api.xero.com/accountdata.xro/1.0` | `xero-accountdata` |
| `Xero.App.Store` | `api.xero.com/appstore/2.0` | `xero-app-store` |
| `Xero.Assets` | `api.xero.com/assets.xro/1.0` | `xero_assets` |
| `Xero.Bank.Feeds` | `api.xero.com/bankfeeds.xro/1.0` | `xero_bankfeeds` |
| `Xero.Bank.Feeds.V2` | `api.xero.com/bankfeeds.xro/2.0` | `xero_bankfeeds_v2` |
| `Xero.Files` | `api.xero.com/files.xro/1.0` | `xero_files` |
| `Xero.Finance` | `api.xero.com/finance.xro/1.0` | `xero-finance` |
| `Xero.Identity` | `api.xero.com` | `xero-identity` |
| `Xero.Payroll.AU` | `api.xero.com/payroll.xro/1.0` | `xero-payroll-au` |
| `Xero.Payroll.AU.V2` | `api.xero.com/payroll.xro/2.0` | `xero-payroll-au-v2` |
| `Xero.Payroll.NZ` | `api.xero.com/payroll.xro/2.0` | `xero-payroll-nz` |
| `Xero.Payroll.UK` | `api.xero.com/payroll.xro/2.0` | `xero-payroll-uk` |
| `Xero.Projects` | `api.xero.com/projects.xro/2.0` | `xero-projects` |
| `Xero.Webhooks` | what Xero sends to you: types only | `xero-webhooks` |

## Corrections

The generator reads the descriptions with the corrections of the profiles.

| Correction | Source |
|---|---|
| the event of a webhook is a named type, `WebhookEventItem`, and the four events that extend it are written from it | `xero-webhooks.yaml`, whose events refer to a schema inside another schema |
