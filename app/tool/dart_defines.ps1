# Builds app/dart_defines.json from app/.env. The json stays out of git.
$envFile = Join-Path $PSScriptRoot '..\.env'
$target = Join-Path $PSScriptRoot '..\dart_defines.json'
if (-not (Test-Path $envFile)) {
  throw "No está app/.env"
}
$map = @{}
foreach ($line in Get-Content -Encoding UTF8 $envFile) {
  if ($line -match '^\s*#' -or $line -notmatch '=') { continue }
  $parts = $line.Split('=', 2)
  $map[$parts[0].Trim()] = $parts[1].Trim().Trim('"').Trim("'")
}
$url = [string]$map['SUPABASE_URL']
$key = [string]$map['SUPABASE_ANON_KEY']
if ([string]::IsNullOrWhiteSpace($url) -or [string]::IsNullOrWhiteSpace($key)) {
  throw "app/.env necesita SUPABASE_URL y SUPABASE_ANON_KEY"
}
Add-Type -AssemblyName System.Web.Extensions
$serializer = New-Object System.Web.Script.Serialization.JavaScriptSerializer
$json = $serializer.Serialize(@{
  SUPABASE_URL = $url
  SUPABASE_ANON_KEY = $key
})
[System.IO.File]::WriteAllText($target, $json, [System.Text.UTF8Encoding]::new($false))
Write-Output "dart_defines.json listo"
