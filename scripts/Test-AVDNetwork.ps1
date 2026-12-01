param(
  [Parameter(Mandatory = $false)][string[]] $Targets = @("login.microsoftonline.com", "rdweb.wvd.microsoft.com"),
  [int] $Port = 443
)
$ErrorActionPreference = "Stop"
$results = foreach ($target in $Targets) {
  try {
    $dns = Resolve-DnsName -Name $target -ErrorAction Stop | Where-Object { $_.Type -eq 'A' } | Select-Object -First 1 -ExpandProperty IPAddress
    $test = Test-NetConnection -ComputerName $target -Port $Port -WarningAction SilentlyContinue
    [pscustomobject]@{ Target = $target; ResolvedIPv4 = $dns; Port = $Port; TcpSucceeded = [bool]$test.TcpTestSucceeded }
  } catch {
    [pscustomobject]@{ Target = $target; ResolvedIPv4 = ""; Port = $Port; TcpSucceeded = $false }
  }
}
$results | Format-Table -AutoSize
if ($results.TcpSucceeded -contains $false) { exit 1 }
