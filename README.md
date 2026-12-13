<!-- jr-brand:start -->
<p align="center">
  <a href="https://jannikreinhard.com/">
    <img src="https://raw.githubusercontent.com/JayRHa/.github/main/assets/readme/brand-header.png" alt="Jannik Reinhard — I help enterprises ship secure AI agents" width="100%">
  </a>
</p>
<p align="center">
  <a href="https://jannikreinhard.com/">Website</a> ·
  <a href="https://www.linkedin.com/in/jannik-r/">LinkedIn</a> ·
  <a href="https://x.com/jannik_reinhard">X</a> ·
  <a href="https://www.youtube.com/@jannikreinhard">YouTube</a>
</p>
<!-- jr-brand:end -->

# Intune DevOps

**Type:** Tool or application · **Status:** Community project

## Overview

DevOps pipeline integration for Microsoft Intune configuration management and deployment automation.

Intune DevOps exports Microsoft Intune objects into files that can be reviewed in source control and deployed through an Azure DevOps pipeline.

![Intune DevOps workflow](assets/devops.png)

## Quickstart

Test the five export routes and JSON output without signing in. The test substitutes both HTTP calls, writes to a temporary directory and never starts Azure Pipelines.

```powershell
./tests/Export.Tests.ps1
```

For a live export, prepare the environment variables from a secure store and use an empty working directory. The script writes `intuneObject.json` there. Review that file before sharing it. The [Azure pipeline](.pipelines/azure-pipelines.yml) also includes deployment and needs separate test-tenant approval.

```powershell
./Get-IntuneObject.ps1 -tenantId $env:TENANT_ID -clientId $env:CLIENT_ID -clientSecret $env:CLIENT_SECRET -type config-profile -objectId $env:OBJECT_ID
```

Get the source locally:

```bash
git clone https://github.com/JayRHa/intune-devops.git
cd intune-devops
```

## Supported Objects

- Device configuration profiles
- Compliance policies
- Assignment filters
- Remediation scripts
- PowerShell scripts

## How It Works

| Script | Purpose |
| --- | --- |
| `Get-IntuneObject.ps1` | Export supported objects from Microsoft Intune |
| `Get-IntuneObjectId.ps1` | Resolve object identifiers |
| `Deploy-IntuneObject.ps1` | Deploy an exported object |
| `.pipelines/azure-pipelines.yml` | Example Azure DevOps pipeline |

Review the scripts and configure the required Microsoft Graph authentication before using the pipeline with a production tenant.

## License

This project is available under the terms in [LICENSE](LICENSE).

<!-- jr-brand-footer:start -->
---

[Articles and guides](https://jannikreinhard.com/) · [Repository index](https://github.com/JayRHa/.github/blob/main/REPOSITORIES.md)
<!-- jr-brand-footer:end -->
