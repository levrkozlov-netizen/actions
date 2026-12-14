param(
  [string]$BaseUrl = "http://localhost:3000"
)

$ErrorActionPreference = "Stop"

Write-Host "Checking application health..."
$health = Invoke-RestMethod -Uri "$BaseUrl/health" -TimeoutSec 15
if ($health.status -ne "ok" -or $health.database -ne "connected") {
  throw "Application health or database connectivity check failed."
}

Write-Host "Reading item count from Web API..."
$webCountText = (Invoke-WebRequest -Uri "$BaseUrl/api/items/count" -UseBasicParsing -TimeoutSec 15).Content.Trim()
$webCount = [int]$webCountText

Write-Host "Reading item count directly from PostgreSQL..."
$dbCountText = docker compose exec -T db psql -U $env:DB_USER -d $env:DB_NAME -t -c "SELECT COUNT(*) FROM items;"
if ($LASTEXITCODE -ne 0) {
  throw "Could not query PostgreSQL container."
}
$dbCount = [int]$dbCountText.Trim()

Write-Host "Database count: $dbCount"
Write-Host "Web API count: $webCount"

if ($dbCount -ne $webCount) {
  throw "Data consistency test failed: database and API counts differ."
}

Write-Host "All application and database tests passed."
