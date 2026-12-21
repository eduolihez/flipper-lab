param([string]$In, [string]$Out)
$rows = foreach ($r in (Get-Content $In | Where-Object { $_ -match '^[\w.-]+/[\w.-]+$' } | Sort-Object -Unique)) {
  $j = gh api "repos/$r" 2>$null | ConvertFrom-Json
  if (-not $j) { [pscustomobject]@{repo=$r; error='no accesible'}; continue }
  $rel = gh api "repos/$r/releases?per_page=1" 2>$null | ConvertFrom-Json
  [pscustomobject]@{
    repo=$j.full_name; stars=$j.stargazers_count; forks=$j.forks_count; pushed=$j.pushed_at
    archived=$j.archived; fork=$j.fork; license=$j.license.spdx_id; issues=$j.open_issues_count
    lastRelease=($rel | Select-Object -First 1).published_at; desc=$j.description; consulted=(Get-Date -Format 'yyyy-MM-dd')
  }
}
$rows | ConvertTo-Json -Depth 3 | Set-Content -Encoding utf8 $Out
$rows | Format-Table repo,stars,pushed,archived,license -AutoSize
