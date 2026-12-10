cat << 'EOF' > README.md
# Azure Infrastructure with Terraform & GitHub Actions

Modular Terraform (`azurerm` v4.x) deployment on Azure using remote state in Azure Blob Storage and keyless authentication via Microsoft Entra ID OIDC.

## What This Project Deploys
- **Resource Group (`main.tf`):** Groups all workload resources under `rg-tfquickstart-<env>`.
- **Network Module (`modules/network`):** Creates a Virtual Network (`10.10.0.0/16`) and subnet (`10.10.1.0/24`).
- **App Module (`modules/app`):** Creates a Log Analytics Workspace (`PerGB2018`, 30-day retention) and a Storage Account with static website hosting enabled (`$web` container).
- **CI/CD Workflows (`.github/workflows`):**
  - `terraform-plan.yml`: Runs `fmt`, `validate`, and `plan` on pull requests to `main` and posts the plan output as a PR comment.
  - `terraform-apply.yml`: Runs `terraform apply -auto-approve` on pushes/merges to `main`.
  - `terraform-destroy.yml`: Manual `workflow_dispatch` job requiring `DESTROY` confirmation to tear down managed resources.

## Prerequisites
1. **Remote State Storage:** An Azure Storage Account and container (`tfstate`) configured in `backend.tf` using Entra ID authentication (`use_oidc = true`, `use_azuread_auth = true`).
2. **Entra ID OIDC Setup:** An App Registration / Service Principal (or User-Assigned Managed Identity) with Federated Credentials for `main` and pull requests, plus `Contributor` on the subscription and `Storage Blob Data Contributor` on the state storage account.
3. **GitHub Secrets:** Add `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, and `AZURE_SUBSCRIPTION_ID` under **Settings → Secrets and variables → Actions**.

## Quick Commands

### Upload a sample `index.html` to the static website
```bash
cat << 'EOF' > index.html
<!DOCTYPE html>
<html>
  <head><title>Terraform Azure Quickstart</title></head>
  <body>
    <h1>Deployed with Terraform + GitHub Actions OIDC</h1>
  </body>
</html>
EOF

az storage blob upload \
  --account-name "<YOUR_STATIC_WEBSITE_STORAGE_ACCOUNT>" \
  --container-name '$web' \
  --file index.html \
  --name index.html \
  --auth-mode login \
  --overwrite