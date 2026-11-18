# Doorlight demo launcher: serves this folder on http://localhost (this computer only)
# and opens it in an Edge / Chrome app window. Microphone permission is remembered for
# http://localhost, so the browser only asks once. The server exits ~90s after the
# demo window is closed.

$root = $env:DEMO_DIR
if (-not $root) { $root = Split-Path -Parent $MyInvocation.MyCommand.Path }
$root = [IO.Path]::GetFullPath($root)
$port = 17865
$url  = "http://localhost:$port/"

function Open-App {
  $b = $null
  foreach ($k in 'msedge.exe','chrome.exe') {
    foreach ($r in 'HKLM:','HKCU:') {
      if (-not $b) { $b = (Get-ItemProperty -Path ($r + '\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\' + $k) -ErrorAction SilentlyContinue).'(default)' }
    }
  }
  if ($b) { Start-Process $b -ArgumentList '--new-window','--start-maximized','--autoplay-policy=no-user-gesture-required',('--app=' + $url) }
  else { Start-Process $url }
}

# Already running (e.g. double-clicked twice)? Just open another window.
try { Invoke-WebRequest -UseBasicParsing -TimeoutSec 1 ($url + '__ping') | Out-Null; Open-App; exit } catch {}

$l = New-Object System.Net.HttpListener
$l.Prefixes.Add($url)
try { $l.Start() } catch { Start-Process (Join-Path $root 'index.html'); exit }
Open-App

$mime = @{
  '.html'='text/html; charset=utf-8'; '.js'='application/javascript; charset=utf-8'; '.css'='text/css; charset=utf-8';
  '.jpg'='image/jpeg'; '.png'='image/png'; '.svg'='image/svg+xml'; '.mp4'='video/mp4'; '.wav'='audio/wav';
  '.json'='application/json'; '.txt'='text/plain; charset=utf-8'
}
$last = Get-Date
while ($l.IsListening) {
  $task = $l.GetContextAsync()
  while (-not $task.AsyncWaitHandle.WaitOne(1000)) {
    if (((Get-Date) - $last).TotalSeconds -gt 90) { $l.Stop(); exit }
  }
  $ctx = $task.Result; $last = Get-Date
  $req = $ctx.Request; $res = $ctx.Response
  try {
    $path = [Uri]::UnescapeDataString($req.Url.AbsolutePath)
    if ($path -eq '/__ping') { $res.StatusCode = 204; $res.Close(); continue }
    if ($path -eq '/') { $path = '/index.html' }
    $full = [IO.Path]::GetFullPath((Join-Path $root ($path.TrimStart('/') -replace '/','\')))
    if (-not $full.StartsWith($root) -or -not (Test-Path -LiteralPath $full -PathType Leaf)) { $res.StatusCode = 404; $res.Close(); continue }
    $ext = [IO.Path]::GetExtension($full).ToLower()
    $res.ContentType = $(if ($mime[$ext]) { $mime[$ext] } else { 'application/octet-stream' })
    $res.Headers.Add('Cache-Control','no-cache')
    $res.Headers.Add('Accept-Ranges','bytes')
    $fs = [IO.File]::OpenRead($full)
    $len = $fs.Length; $start = [int64]0; $end = $len - 1
    $range = $req.Headers['Range']
    if ($range -and $range -match 'bytes=(\d*)-(\d*)') {
      if ($matches[1]) { $start = [int64]$matches[1]; if ($matches[2]) { $end = [int64]$matches[2] } }
      elseif ($matches[2]) { $start = [Math]::Max(0, $len - [int64]$matches[2]) }
      if ($end -ge $len) { $end = $len - 1 }
      $res.StatusCode = 206
      $res.Headers.Add('Content-Range', "bytes $start-$end/$len")
    }
    $count = $end - $start + 1
    $res.ContentLength64 = $count
    [void]$fs.Seek($start, 'Begin')
    $buf = New-Object byte[] 65536; $left = $count
    while ($left -gt 0) {
      $n = $fs.Read($buf, 0, [int][Math]::Min($buf.Length, $left))
      if ($n -le 0) { break }
      $res.OutputStream.Write($buf, 0, $n); $left -= $n
    }
    $fs.Close(); $res.Close()
  } catch {
    try { if ($fs) { $fs.Close() } } catch {}
    try { $res.Abort() } catch {}
  }
}
