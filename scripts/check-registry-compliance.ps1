param(
  [string]$RegistryPath = ".\registry\repositories.json"
)

Write-Host "Mirror Registry Compliance Check" -ForegroundColor Cyan

if (!(Test-Path $RegistryPath)) {
  Write-Host "Missing registry file: $RegistryPath" -ForegroundColor Red
  exit 1
}

$data = Get-Content $RegistryPath -Raw | ConvertFrom-Json
$required = @(
  "repoName",
  "displayName",
  "category",
  "subsystem",
  "singleResponsibility",
  "owner",
  "status",
  "constitutionCompliance",
  "riskLevel",
  "lastReviewed",
  "nextAction"
)

$errors = 0
foreach ($repo in $data.repositories) {
  foreach ($field in $required) {
    if (-not $repo.PSObject.Properties.Name.Contains($field) -or [string]::IsNullOrWhiteSpace([string]$repo.$field)) {
      Write-Host "Missing $field in $($repo.repoName)" -ForegroundColor Yellow
      $errors++
    }
  }
}

if ($errors -eq 0) {
  Write-Host "Registry compliance check passed." -ForegroundColor Green
  exit 0
}

Write-Host "Registry compliance check found $errors issue(s)." -ForegroundColor Red
exit 1
