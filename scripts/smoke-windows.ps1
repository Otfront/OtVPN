$ErrorActionPreference = 'Stop'
if ($env:TAG -notmatch '^v\d+\.\d+\.\d+$' -or $env:PREVIOUS_TAG -notmatch '^v\d+\.\d+\.\d+$') {
    throw 'Expected versioned release tags'
}
$version = $env:TAG.Substring(1)
$oldVersion = $env:PREVIOUS_TAG.Substring(1)
$root = Join-Path $env:RUNNER_TEMP 'otvpn-install-smoke'
$installDir = Join-Path $root 'app'
New-Item -ItemType Directory -Force $root | Out-Null
$newName = "OtVPN-${version}-windows-x64-setup.exe"
$oldCandidates = @("OtVPN-${oldVersion}-windows-x64-setup.exe", "OtVPN_${oldVersion}_x64-setup.exe")
gh release download $env:TAG --dir $root --pattern $newName --pattern SHA256SUMS
if ($LASTEXITCODE -ne 0) { throw 'Could not download draft installer' }
$oldName = $null
foreach ($candidate in $oldCandidates) {
    gh release download $env:PREVIOUS_TAG --dir $root --pattern $candidate 2>$null
    if ($LASTEXITCODE -eq 0 -and (Test-Path (Join-Path $root $candidate))) { $oldName = $candidate; break }
}
if (-not $oldName) { throw 'Could not download previous installer' }
Remove-Item Env:GH_TOKEN
$manifest = Join-Path $root 'SHA256SUMS'
$manifestSha = (Get-FileHash $manifest -Algorithm SHA256).Hash.ToLowerInvariant()
$expected = (Get-Content $manifest | Where-Object { $_ -match "^[0-9a-f]{64}  $([regex]::Escape($newName))$" }) -split '  '
if ($expected.Count -ne 2 -or (Get-FileHash (Join-Path $root $newName) -Algorithm SHA256).Hash -ne $expected[0]) {
    throw 'Installer checksum mismatch'
}
function Install-App($Name) {
    $run = Start-Process -FilePath (Join-Path $root $Name) -ArgumentList "/S /D=$installDir" -Wait -PassThru
    if ($run.ExitCode -ne 0) { throw "$Name exited with $($run.ExitCode)" }
}
function Assert-NewInstall {
    foreach ($name in 'mieru-desktop.exe', 'mieru-helper.exe', 'sing-box.exe', 'wintun.dll', 'uninstall.exe') {
        if (-not (Test-Path -LiteralPath (Join-Path $installDir $name) -PathType Leaf)) {
            throw "Missing installed file $name"
        }
    }
    (Get-Service -Name 'OtVPNHelper').WaitForStatus('Running', [TimeSpan]::FromSeconds(30))
    $registered = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*' |
        Where-Object { $_.DisplayName -eq 'OtVPN' -and $_.DisplayVersion -eq $version }
    if (-not $registered) { throw "OtVPN $version not registered as installed" }
    & (Join-Path $installDir 'sing-box.exe') check -c (Join-Path $PSScriptRoot 'check-awg.json') --disable-color
    if ($LASTEXITCODE -ne 0) { throw 'Bundled core rejected the AmneziaWG fixture' }
}
function Uninstall-App {
    $run = Start-Process -FilePath (Join-Path $installDir 'uninstall.exe') -ArgumentList '/S' -Wait -PassThru
    if ($run.ExitCode -ne 0) { throw "Uninstaller exited with $($run.ExitCode)" }
    if (Get-Service -Name 'OtVPNHelper' -ErrorAction SilentlyContinue) { throw 'Helper service remains registered' }
    if (Test-Path -LiteralPath (Join-Path $installDir 'wintun.dll')) { throw 'Wintun remains installed' }
}
Install-App $newName
Assert-NewInstall
Uninstall-App
Write-Output "Clean installation and removal verified for $version"
Install-App $oldName
if (-not (Test-Path -LiteralPath (Join-Path $installDir 'mieru-desktop.exe'))) {
    throw 'Previous application was not installed'
}
Install-App $newName
Assert-NewInstall
Uninstall-App
Write-Output "Upgrade verified from $oldVersion to $version"
"checksum=$manifestSha" | Out-File -FilePath $env:GITHUB_OUTPUT -Encoding utf8 -Append
