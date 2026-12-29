$ErrorActionPreference='Stop'
$policy='Ramiq11-OneDrive-Session'
function Test-Latency {
    $target=Read-Host 'Game server hostname or IP (Enter for 1.1.1.1 reference only)'
    if (!$target) { $target='1.1.1.1' }
    $ping=New-Object Net.NetworkInformation.Ping
    $times=@()
    try {
        $address=([Net.Dns]::GetHostAddresses($target) | Select-Object -First 1)
        if (!$address) { throw 'Could not resolve destination' }
        Write-Host "Testing $address (20 ICMP probes)..."
        for ($i=0;$i -lt 20;$i++) {
            $reply=$ping.Send($address,1000)
            if ($reply.Status -eq 'Success') { $times+=$reply.RoundtripTime }
            Start-Sleep -Milliseconds 250
        }
    } finally { $ping.Dispose() }
    Write-Host "Replies: $($times.Count)/20. ICMP loss: $((20-$times.Count)*5)%"
    if ($times.Count) {
        $stats=$times | Measure-Object -Minimum -Maximum -Average
        'RTT min / mean / max: {0} / {1:N1} / {2} ms' -f $stats.Minimum,$stats.Average,$stats.Maximum
    }
}
function Set-UploadLimit([bool]$enable) {
    $user=New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    if (!$user.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run GameSession.cmd as administrator for the upload limit.' }
    $existing=Get-NetQosPolicy -PolicyStore ActiveStore | Where-Object Name -eq $policy
    if ($enable -and !$existing) {
        New-NetQosPolicy -Name $policy -PolicyStore ActiveStore -AppPathNameMatchCondition 'OneDrive.exe' -ThrottleRateActionBitsPerSecond 1000000 | Out-Null
    } elseif (!$enable -and $existing) {
        Remove-NetQosPolicy -Name $policy -PolicyStore ActiveStore -Confirm:$false
    }
    Write-Host 'Session upload policy updated.'
}
function Set-Vibrance([bool]$restore) {
    if (![Environment]::Is64BitProcess) { throw 'Use 64-bit Windows PowerShell.' }
    if (!('NvidiaColor' -as [type])) { Add-Type -Path (Join-Path $PSScriptRoot 'NvidiaColor.cs') }
    Add-Type -AssemblyName System.Windows.Forms
    $screens=@([Windows.Forms.Screen]::AllScreens)
    for ($i=0;$i -lt $screens.Count;$i++) { Write-Host "[$i] $($screens[$i].DeviceName) $($screens[$i].Bounds)" }
    $index=0
    if (![int]::TryParse((Read-Host 'Display number'),[ref]$index) -or $index -lt 0 -or $index -ge $screens.Count) { throw 'Invalid display number' }
    $device=$screens[$index].DeviceName
    $handle=[NvidiaColor]::Open($device)
    $levels=[NvidiaColor]::Read($handle)
    $root=Join-Path $env:LOCALAPPDATA 'Ramiq11'
    New-Item -ItemType Directory -Force $root | Out-Null
    $file=Join-Path $root (('Vibrance-'+($device -replace '[^A-Za-z0-9]',''))+'.txt')
    if ($restore) {
        if (!(Test-Path $file)) { throw 'No saved level for that display.' }
        [NvidiaColor]::Write($handle,[int]([IO.File]::ReadAllText($file)))
        Remove-Item $file
    } else {
        if ($levels.Maximum -le $levels.Neutral) { throw 'Driver reports no positive vibrance range.' }
        if (!(Test-Path $file)) {
            $temp=$file+'.'+[guid]::NewGuid()
            [IO.File]::WriteAllText($temp,[string]$levels.Current)
            [IO.File]::Move($temp,$file)
        }
        $level=$levels.Neutral+[math]::Round(0.30*($levels.Maximum-$levels.Neutral))
        [NvidiaColor]::Write($handle,[int]$level)
    }
    Write-Host "Confirmed Digital Vibrance level: $(([NvidiaColor]::Read($handle)).Current)"
}
do {
    Write-Host '1 Ping test   2 Limit OneDrive upload   3 Remove upload limit'
    Write-Host '4 NVIDIA vivid SDR   5 Restore NVIDIA color   0 Exit'
    $choice=Read-Host 'Choose'
    try {
        switch ($choice) {
            '1' { Test-Latency }
            '2' { Set-UploadLimit $true }
            '3' { Set-UploadLimit $false }
            '4' { Set-Vibrance $false }
            '5' { Set-Vibrance $true }
        }
    } catch { Write-Warning $_ }
} while ($choice -ne '0')
