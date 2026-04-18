param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectId,

    [string]$Title = "",

    [ValidateSet("story", "youtube", "hybrid", "research")]
    [string]$Mode = "hybrid"
)

$root = Split-Path -Parent $PSScriptRoot
$templatePath = Join-Path $root "projects\\_template"
$projectsRoot = Join-Path $root "projects"
$targetPath = Join-Path $projectsRoot $ProjectId

if (-not (Test-Path $templatePath)) {
    throw "Project template not found: $templatePath"
}

if (Test-Path $targetPath) {
    throw "Project already exists: $targetPath"
}

if ([string]::IsNullOrWhiteSpace($Title)) {
    $Title = $ProjectId
}

Copy-Item -Path $templatePath -Destination $targetPath -Recurse

$replacements = @{
    "{{PROJECT_ID}}" = $ProjectId
    "{{TITLE}}" = $Title
    "{{MODE}}" = $Mode
}

Get-ChildItem -Path $targetPath -Recurse -File | ForEach-Object {
    $content = Get-Content -Path $_.FullName -Raw

    foreach ($key in $replacements.Keys) {
        $content = $content.Replace($key, $replacements[$key])
    }

    Set-Content -Path $_.FullName -Value $content -Encoding UTF8
}

Write-Output "Created project: $targetPath"

