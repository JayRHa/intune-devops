$ErrorActionPreference = 'Stop'
$root = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
$null = New-Item -ItemType Directory -Path $root
$routes = @{
    'config-profile' = 'deviceConfigurations'
    'compliance-policy' = 'deviceCompliancePolicies'
    'script' = 'deviceManagementScripts'
    'remediation-script' = 'deviceHealthScripts'
    'filter' = 'assignmentFilters'
}
function Invoke-WebRequest {
    param($Uri,$ContentType,$Body,$Method,$ErrorAction,[switch]$UseBasicParsing)
    return @{content='{"access_token":"sample","expires_in":300}'}
}
function Invoke-RestMethod {
    param($Uri,$Headers,$Method)
    if ($Uri -ne "https://graph.microsoft.com/beta/deviceManagement/$expected/demo" -or $Method -ne 'GET') {
        throw 'Unexpected route'
    }
    return @{id='demo';displayName='Example';settings=@(@{values=@(@{key='pilot'})})}
}
Push-Location $root
try {
    foreach ($kind in $routes.Keys) {
        $expected = $routes[$kind]
        $ok = & "$PSScriptRoot/../Get-IntuneObject.ps1" -tenantId sample -clientId sample -clientSecret sample -type $kind -objectId demo
        $result = Get-Content ./intuneObject.json -Raw | ConvertFrom-Json
        if (-not $ok -or $result.settings[0].values[0].key -ne 'pilot') { throw "Failed export $kind" }
        Remove-Item ./intuneObject.json
    }
} finally {
    Pop-Location
    Remove-Item -LiteralPath $root -Recurse -Force
}
Write-Host 'PASS: five export routes and nested settings'
