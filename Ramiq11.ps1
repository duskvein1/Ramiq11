param([ValidateSet('Apply','Restore','Measure')]$Mode='Apply')
$ErrorActionPreference='Stop'
$os=Get-CimInstance Win32_OperatingSystem
if ($os.ProductType -ne 1 -or [int]$os.BuildNumber -lt 22000) { throw 'Windows 11 required.' }
function Show-Memory {
    $sample=Get-CimInstance Win32_OperatingSystem
    'Used physical memory: {0:N0} MiB | Available: {1:N0} MiB' -f (($sample.TotalVisibleMemorySize-$sample.FreePhysicalMemory)/1024),($sample.FreePhysicalMemory/1024)
}
Show-Memory
if ($Mode -eq 'Measure') { return }
$root=Join-Path $env:LOCALAPPDATA 'Ramiq11'
New-Item -ItemType Directory -Force $root | Out-Null
$lock=[IO.File]::Open((Join-Path $root 'run.lock'),'OpenOrCreate','ReadWrite','None')
try {
    $snapshot=Join-Path $root 'settings.xml'
    $settings=@(
        @('Software\Policies\Microsoft\Edge','StartupBoostEnabled',0)
        @('Software\Policies\Microsoft\Edge','BackgroundModeEnabled',0)
        @('Software\Microsoft\GameBar','AutoGameModeEnabled',1)
        @('System\GameConfigStore','GameDVR_Enabled',0)
        @('Software\Microsoft\Windows\CurrentVersion\GameDVR','AppCaptureEnabled',0)
        @('Software\Microsoft\Windows\CurrentVersion\Themes\Personalize','EnableTransparency',0)
        @('Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced','TaskbarAnimations',0)
        @('Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications','GlobalUserDisabled',1)
    )
    if ($Mode -eq 'Restore') {
        if (Test-Path $snapshot) {
            foreach ($entry in (Import-Clixml $snapshot)) {
                $key=[Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($entry.Path)
                try {
                    if ($entry.Exists) { $key.SetValue($entry.Name,$entry.Value,$entry.Kind) }
                    else { $key.DeleteValue($entry.Name,$false) }
                } finally { $key.Dispose() }
            }
            Remove-Item $snapshot
            if (Test-Path "$snapshot.previous") { Remove-Item "$snapshot.previous" }
        }
        'Restored. Sign out and back in.'
        return
    }
    $saved=@()
    if (Test-Path $snapshot) { $saved=@(Import-Clixml $snapshot) }
    $missing=@(foreach ($s in $settings) {
        if (!($saved | Where-Object { $_.Path -eq $s[0] -and $_.Name -eq $s[1] })) {
            ,$s
        }
    })
    if ($missing.Count) {
        $entries=foreach ($s in $missing) {
            $key=[Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($s[0])
            try {
                $exists=$key -and ($key.GetValueNames() -contains $s[1])
                [pscustomobject]@{Path=$s[0]; Name=$s[1]; Exists=$exists
                    Value=if ($exists) {$key.GetValue($s[1],$null,'DoNotExpandEnvironmentNames')}
                    Kind=if ($exists) {$key.GetValueKind($s[1]).ToString()} }
            } finally { if ($key) {$key.Dispose()} }
        }
        ($saved + @($entries)) | Export-Clixml "$snapshot.tmp"
        if (Test-Path $snapshot) {
            [IO.File]::Replace("$snapshot.tmp",$snapshot,"$snapshot.previous")
        } else { Move-Item "$snapshot.tmp" $snapshot }
    }
    foreach ($s in $settings) {
        $key=[Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($s[0])
        try { $key.SetValue($s[1],$s[2],'DWord') } finally { $key.Dispose() }
    }
    $arch=$env:PROCESSOR_ARCHITEW6432
    if (!$arch) {$arch=$env:PROCESSOR_ARCHITECTURE}
    switch ($arch) {
        'ARM64' {
            $rustFile='rustyfiles-win-arm64-Setup.exe'
            $rustHash='ccf721dde36ea1439a7e3ced134186744ce6f2509a11329c6baa7e9617746599'
            $argFile='Argus_0.10.0_arm64-setup.exe'
            $argHash='c6a71861e90906eeed46529c2225ba5aa342fd90136a409d16c00559747ef157'
        }
        'AMD64' {
            $rustFile='rustyfiles-win-Setup.exe'
            $rustHash='a5d15f64d6b2fc692d145aa2e6d9f44713c93ccb385b381b142581f406d195a9'
            $argFile='Argus_0.10.0_x64-setup.exe'
            $argHash='872e909567c4fe0d533a418aaf01860f4d293fd4fda1b6b18d30473e6765a82d'
        }
        default {throw "Unsupported architecture: $arch"}
    }
    $packages=@(
        @('gelenmedya/rustyfiles','v1.3.5',$rustFile,$rustHash,'--silent')
        @('Ray-lea/Argus','v0.10.0',$argFile,$argHash,'/S')
    )
    $failed=@()
    foreach ($p in $packages) {
        $marker=Join-Path $root ($p[2]+'.done')
        if (Test-Path $marker) { continue }
        $file=Join-Path $root $p[2]
        try {
            Write-Host "Installing $($p[0]) $($p[1])..."
            $ProgressPreference='SilentlyContinue'
            Invoke-WebRequest -UseBasicParsing "https://github.com/$($p[0])/releases/download/$($p[1])/$($p[2])" -OutFile $file
            if ((Get-FileHash $file -Algorithm SHA256).Hash -ne $p[3]) {throw 'SHA256 mismatch'}
            $process=Start-Process -FilePath $file -ArgumentList $p[4] -Wait -PassThru
            if ($process.ExitCode -ne 0) {throw "Installer exit code $($process.ExitCode)"}
            New-Item -ItemType File $marker | Out-Null
        } catch { Write-Warning $_; $failed+=$p[0] }
        finally { if (Test-Path $file) {Remove-Item $file} }
    }
    if ($failed.Count) {throw "Settings applied. Run again to retry: $($failed -join ', ')"}
    'Done. Sign out and back in to load all settings.'
} finally { $lock.Dispose() }
