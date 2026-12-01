$ErrorActionPreference = 'Stop'

if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    throw 'prime.ps1 requires Windows.'
}

Push-Location $PSScriptRoot
try {
    $packages = @()
    if (-not (Get-Command erl -ErrorAction SilentlyContinue)) { $packages += 'erlang' }
    if (-not (Get-Command gleam -ErrorAction SilentlyContinue)) { $packages += 'gleam' }
    if (-not (Get-Command rebar3 -ErrorAction SilentlyContinue)) { $packages += 'rebar3' }

    if ($packages.Count -gt 0) {
        if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
            Write-Host 'Installing Scoop for the current user...'
            $installer = Invoke-RestMethod -Uri 'https://get.scoop.sh'
            & ([scriptblock]::Create($installer))
            $scoopRoot = if ($env:SCOOP) { $env:SCOOP } else { Join-Path $env:USERPROFILE 'scoop' }
            $env:PATH = "$(Join-Path $scoopRoot 'shims');$env:PATH"
            if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
                throw 'Scoop installation failed. See https://scoop.sh for installation instructions.'
            }
        }

        if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
            scoop install git --no-update-scoop
            if ($LASTEXITCODE -ne 0) { throw 'Failed to install Git, which Scoop needs for updates.' }
        }
        scoop update
        if ($LASTEXITCODE -ne 0) { throw 'Failed to update Scoop package metadata.' }
        scoop install @packages
        if ($LASTEXITCODE -ne 0) { throw "Failed to install required tools: $($packages -join ', ')." }

        foreach ($command in @('erl', 'gleam', 'rebar3')) {
            if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
                throw "$command is still not available on PATH after installation."
            }
        }
    }

    gleam --version
    if ($LASTEXITCODE -ne 0) { throw 'Failed to run gleam --version.' }
    gleam deps download
    if ($LASTEXITCODE -ne 0) { throw 'Failed to download Gleam dependencies.' }
    gleam build
    if ($LASTEXITCODE -ne 0) { throw 'Gleam build failed.' }
    Write-Host 'Ready! Run gleam test or gleam run -- 1.'
}
finally {
    Pop-Location
}
