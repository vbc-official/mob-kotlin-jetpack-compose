<#
.SYNOPSIS
PowerShell runner for standalone skill repository mob-kotlin-jetpack-compose.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mob-kotlin-jetpack-compose'
)

$ErrorActionPreference = 'Stop'
$SkillId = '079'
$SkillSlug = 'mob-kotlin-jetpack-compose'
$RepoUrl = 'https://github.com/vbc-official/mob-kotlin-jetpack-compose.git'

$RequiredInputs = @(
    @{ Field = 'Android SDK Targets'; Detail = 'minSdk, targetSdk, Kotlin version, and Compose BOM version.' },
    @{ Field = 'DI & Async Stack'; Detail = 'Hilt or Koin setup, Coroutines dispatchers, and Retrofit/Ktor clients.' },
    @{ Field = 'Navigation Setup'; Detail = 'Jetpack Navigation Compose (type-safe routes) or Voyager/Decompose.' },
    @{ Field = 'UI State Requirements'; Detail = 'Screen states, one-time effects (snackbars, navigation), and pagination.' }
)
$Checklist = @(
    'Stateless Compose UI components with @Preview coverage and stable LazyColumn keys.',
    'ViewModel with StateFlow, WhileSubscribed(5000), and injected dispatchers.',
    'Type-safe Navigation Compose graph and Hilt module wiring.',
    'Passing ViewModel Turbine tests and Compose UI test suite.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Modern Android UI with Kotlin, Jetpack Compose, and StateFlow'
            Category = 'Mobile, Desktop & Extensions'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
