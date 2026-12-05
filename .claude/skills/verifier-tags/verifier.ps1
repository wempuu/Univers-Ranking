# Vérification des tags et des paires Undercover d'Univers-Ranking.
# Lit data/mangas.json, les règles fixes de data/guide-tags.md et le barème SIMILARITY de undercover.js :
# rien n'est recopié ici, donc le script suit toujours les données et le barème actuels.
#
# Exemples :
#   powershell -NoProfile -ExecutionPolicy Bypass -File verifier.ps1                      (rapport complet)
#   ... -File verifier.ps1 -Paires -Difficulte facile -Limite 20                          (liste de paires)
#   ... -File verifier.ps1 -Paires -Min 180 -Aleatoire -Limite 10
#   ... -File verifier.ps1 -Paires -Perso "Omoi"                                          (paires d'un perso)
#   ... -File verifier.ps1 -Fiche "Omoi"                                                  (tags + partenaires)
#   ... -File verifier.ps1 -Manga naruto,bleach                                           (limite aux mangas)
#   ... -File verifier.ps1 -Data C:/chemin/vers/data/mangas.json                          (autre copie)
param(
  [string]$Data,
  [string[]]$Manga,
  [switch]$Paires,
  [string]$Difficulte,
  [int]$Min = -1,
  [int]$Max = -1,
  [int]$Limite = 20,
  [string]$Perso,
  [switch]$Aleatoire,
  [string]$Fiche
)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$ErrorActionPreference = 'Stop'

# ---------- Fichiers ----------
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
if (-not $Data) { $Data = Join-Path $root 'data\mangas.json' }
$dataDir = Split-Path $Data
$guidePath = Join-Path $dataDir 'guide-tags.md'
$ucPath = Join-Path (Split-Path $dataDir) 'undercover.js'
if (-not (Test-Path $ucPath)) { $ucPath = Join-Path $root 'undercover.js' }

try { $d = Get-Content $Data -Raw -Encoding UTF8 | ConvertFrom-Json }
catch { Write-Output "ERREUR : $Data n'est pas un JSON valide ($($_.Exception.Message.Split("`n")[0]))"; exit 1 }

$STAR = [char]0x2B50
function Get-Stars([string]$s) { ($s.ToCharArray() | Where-Object { $_ -eq $STAR }).Count }
function Show-Stars([int]$n) { [string]$STAR * $n }
function Get-Norm([string]$s) {
  $f = $s.Normalize([Text.NormalizationForm]::FormD)
  (-join ($f.ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne 'NonSpacingMark' })).ToLower().Trim()
}

# ---------- Barème Undercover (lu dans undercover.js) ----------
$uc = Get-Content $ucPath -Raw -Encoding UTF8
$m = [regex]::Match($uc, 'rarityPoints:\s*\{\s*1:\s*(\d+),\s*2:\s*(\d+),\s*3:\s*(\d+)')
$pts = @(0, [int]$m.Groups[1].Value, [int]$m.Groups[2].Value, [int]$m.Groups[3].Value)
$sameRarity = [regex]::Match($uc, 'requireSameRarity:\s*(true|false)').Groups[1].Value -eq 'true'
$minVR = [int][regex]::Match($uc, 'minSharedVeryRare:\s*(\d+)').Groups[1].Value
$diffs = [ordered]@{}
foreach ($dm in [regex]::Matches($uc, '(\w+):\s*\{\s*label:\s*"([^"]+)",\s*min:\s*(\d+),\s*max:\s*(null|\d+)\s*\}')) {
  $diffs[$dm.Groups[1].Value] = [pscustomobject]@{
    label = $dm.Groups[2].Value; min = [int]$dm.Groups[3].Value
    max = $(if ($dm.Groups[4].Value -eq 'null') { $null } else { [int]$dm.Groups[4].Value })
  }
}
$lowest = ($diffs.Values | ForEach-Object { $_.min } | Measure-Object -Minimum).Minimum

# ---------- Persos ----------
$catLabel = @{}; foreach ($cp in $d.tags.PSObject.Properties) { $catLabel[$cp.Name] = $cp.Value.label }
$chars = New-Object System.Collections.Generic.List[object]
foreach ($mp in $d.mangas.PSObject.Properties) {
  if ($Manga -and $Manga -notcontains $mp.Name) { continue }
  foreach ($c in $mp.Value.characters) {
    $byKey = [ordered]@{}; $byTag = @{}; $perCat = @{}
    foreach ($cp in $c.tags.PSObject.Properties) {
      $perCat[$cp.Name] = @($cp.Value).Count
      foreach ($v in $cp.Value) {
        $r = 1
        if ($c.tagRarity -and $c.tagRarity.($cp.Name) -and $c.tagRarity.($cp.Name).$v) { $r = [int]$c.tagRarity.($cp.Name).$v }
        $byKey["$($cp.Name)|$v"] = $r; $byTag[$v] = $r
      }
    }
    $chars.Add([pscustomobject]@{
      name = $c.name; manga = $mp.Name; title = $mp.Value.title; group = $c.group
      byKey = $byKey; byTag = $byTag; perCat = $perCat; hasImage = [bool]$c.image
    })
  }
}
if (-not $chars.Count) { Write-Output "Aucun perso (filtre -Manga : $($Manga -join ', '))."; exit 0 }
function Find-Perso([string]$n) {
  $hit = @($chars | Where-Object { $_.name -eq $n })
  if (-not $hit) { $nn = Get-Norm $n; $hit = @($chars | Where-Object { (Get-Norm $_.name) -like "*$nn*" }) }
  if (-not $hit) { Write-Output "Perso introuvable : $n"; exit 1 }
  if ($hit.Count -gt 1) { Write-Output "Plusieurs persos correspondent à « $n » : $(($hit | ForEach-Object { $_.name }) -join ', '). Précise le nom."; exit 1 }
  $hit[0]
}

# ---------- Moteur de paires (C#, rapide) ----------
if (-not ('UrPairs' -as [type])) {
  Add-Type -Language CSharp -TypeDefinition @'
using System; using System.Collections.Generic;
public static class UrPairs {
  public static List<int[]> Compute(string[][] keys, int[][] rar, int[] pts, bool same, int minVR, int minScore) {
    int n = keys.Length;
    var dicts = new Dictionary<string,int>[n];
    for (int i = 0; i < n; i++) { dicts[i] = new Dictionary<string,int>(); for (int k = 0; k < keys[i].Length; k++) dicts[i][keys[i][k]] = rar[i][k]; }
    var res = new List<int[]>();
    for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) {
      int score = 0, vr = 0;
      for (int k = 0; k < keys[i].Length; k++) {
        int rb; if (!dicts[j].TryGetValue(keys[i][k], out rb)) continue;
        int ra = rar[i][k]; if (same && ra != rb) continue;
        score += pts[Math.Min(ra, rb)]; if (ra == 3 && rb == 3) vr++;
      }
      if (vr >= minVR && score >= minScore) res.Add(new int[] { i, j, score, vr });
    }
    return res;
  }
}
'@
}
$keysArr = [string[][]]@($chars | ForEach-Object { , [string[]]@($_.byKey.Keys) })
$rarArr = [int[][]]@($chars | ForEach-Object { , [int[]]@($_.byKey.Values) })
$raw = [UrPairs]::Compute($keysArr, $rarArr, [int[]]$pts, $sameRarity, $minVR, [Math]::Max(0, [Math]::Min($lowest, $(if ($Min -ge 0) { $Min } else { $lowest }))))
# objets plutôt que tableaux : PowerShell « déplie » les tableaux dans les pipelines
$pairs = @(foreach ($p in $raw) { [pscustomobject]@{ a = $p[0]; b = $p[1]; s = $p[2] } })

function Test-InDiff($score, $df) { $score -ge $df.min -and ($null -eq $df.max -or $score -lt $df.max) }
function Get-Shared($a, $b) {
  $out = foreach ($k in $a.byKey.Keys) {
    if ($b.byKey.Contains($k)) {
      $ra = $a.byKey[$k]; $rb = $b.byKey[$k]
      if ($sameRarity -and $ra -ne $rb) { continue }
      [pscustomobject]@{ tag = $k.Split('|', 2)[1]; r = [Math]::Min($ra, $rb); both3 = ($ra -eq 3 -and $rb -eq 3) }
    }
  }
  $out | Sort-Object -Property @{ e = 'r'; Descending = $true }, tag
}
function Format-Pair($p) {
  $a = $chars[$p.a]; $b = $chars[$p.b]
  $sh = (Get-Shared $a $b | ForEach-Object { "$($_.tag) $(Show-Stars $_.r)" }) -join ', '
  $cross = if ($a.manga -ne $b.manga) { ' [entre mangas]' } else { '' }
  "$($p.s) pts : $($a.name) ($($a.title)) / $($b.name) ($($b.title))$cross`n      $sh"
}

# ---------- Mode -Paires ----------
if ($Paires) {
  $sel = $pairs
  $what = @()
  if ($Difficulte) {
    $df = $diffs[$Difficulte.ToLower()]
    if (-not $df) { Write-Output "Difficulté inconnue : $Difficulte (connues : $($diffs.Keys -join ', '))"; exit 1 }
    $sel = $sel | Where-Object { Test-InDiff $_.s $df }; $what += $df.label
  }
  if ($Min -ge 0) { $sel = $sel | Where-Object { $_.s -ge $Min }; $what += "$Min pts et plus" }
  if ($Max -ge 0) { $sel = $sel | Where-Object { $_.s -lt $Max }; $what += "moins de $Max pts" }
  if ($Perso) { $pp = Find-Perso $Perso; $ix = $chars.IndexOf($pp); $sel = $sel | Where-Object { $_.a -eq $ix -or $_.b -eq $ix }; $what += "avec $($pp.name)" }
  $sel = @($sel)
  $total = $sel.Count
  $sel = if ($Aleatoire) { $sel | Get-Random -Count ([Math]::Min($Limite, [Math]::Max(1, $total))) | Sort-Object { -$_.s } } else { $sel | Sort-Object { -$_.s } | Select-Object -First $Limite }
  $label = if ($what) { $what -join ', ' } else { 'toutes difficultés' }
  Write-Output "Paires jouables ($label) : $total au total, $(@($sel).Count) affichées$(if ($Aleatoire) { ' (au hasard)' } else { ' (meilleurs scores)' })."
  Write-Output "(condition : au moins $minVR tag(s) $(Show-Stars 3) chez les deux ; barème $($pts[1])/$($pts[2])/$($pts[3]))`n"
  $i = 0; foreach ($p in $sel) { if ($p) { $i++; Write-Output ("{0,2}. {1}" -f $i, (Format-Pair $p)) } }
  exit 0
}

# ---------- Mode -Fiche ----------
if ($Fiche) {
  $c = Find-Perso $Fiche; $ix = $chars.IndexOf($c)
  Write-Output "$($c.name) ($($c.title), groupe $($c.group))$(if (-not $c.hasImage) { ' - SANS IMAGE' })"
  foreach ($cp in $d.tags.PSObject.Properties) {
    $vals = @($c.byKey.Keys | Where-Object { $_.StartsWith("$($cp.Name)|") } | ForEach-Object { "$($_.Split('|',2)[1]) $(Show-Stars $c.byKey[$_])" })
    Write-Output ("  {0} ({1}/10) : {2}" -f $cp.Value.label, $vals.Count, $(if ($vals) { $vals -join ', ' } else { '-' }))
  }
  $mine = @($pairs | Where-Object { $_.a -eq $ix -or $_.b -eq $ix })
  Write-Output ""
  foreach ($k in $diffs.Keys) { $df = $diffs[$k]; Write-Output ("  Partenaires {0} : {1}" -f $df.label, @($mine | Where-Object { Test-InDiff $_.s $df }).Count) }
  if (-not $mine) { Write-Output "  => ne peut jamais être tiré dans Undercover." }
  else { Write-Output "`n  Meilleurs partenaires :"; $mine | Sort-Object { -$_.s } | Select-Object -First 5 | ForEach-Object { Write-Output "   - $(Format-Pair $_)" } }
  exit 0
}

# ---------- Rapport complet : règles du guide ----------
$issues = New-Object System.Collections.Generic.List[string]
$advice = New-Object System.Collections.Generic.List[string]
$inRules = $false
$rules = foreach ($line in Get-Content $guidePath -Encoding UTF8) {
  if ($line -match '^### R.gles') { $inRules = $true; continue }
  if ($inRules -and $line -match '^(## |R.gles d.j. appliqu)') { $inRules = $false }
  if ($inRules -and $line -match '^- (.+)$') { $Matches[1].Trim() }
}
function Split-Sauf([string]$s) {
  $sauf = @()
  if ($s -match '^(.*?)\s*\(sauf\s*:\s*(.*?)\)\s*$') { $s = $Matches[1]; $sauf = @($Matches[2] -split ',\s*' | Where-Object { $_ }) }
  , @($s.Trim(), $sauf)
}
function Split-List([string]$s) { @($s -split ',\s*' | ForEach-Object { $_.Trim() } | Where-Object { $_ }) }
$known = @{}; foreach ($cp in $d.tags.PSObject.Properties) { foreach ($v in $cp.Value.values) { $known[$v] = $cp.Name } }
function Test-Known([string]$t, [string]$rule) { if (-not $known.ContainsKey($t)) { $issues.Add("Règle « $rule » : le tag « $t » n'existe pas dans les données.") } }

foreach ($rule in $rules) {
  $parts = Split-Sauf $rule; $body = $parts[0]; $sauf = $parts[1]
  $ok = { param($c) $sauf -notcontains $c.name }
  if ($body -match '^INTERDIT : (.+?) \+ (.+)$') {
    $a = $Matches[1].Trim(); $b = $Matches[2].Trim(); Test-Known $a $rule; Test-Known $b $rule
    foreach ($c in $chars) { if ($c.byTag.ContainsKey($a) -and $c.byTag.ContainsKey($b) -and (& $ok $c)) { $issues.Add("$($c.name) : « $a » et « $b » ensemble (INTERDIT)") } }
  }
  elseif ($body -match '^(MAX|MIN|UNIQUEMENT) (\S+) : (.+)$') {
    $kind = $Matches[1]; $n = Get-Stars $Matches[2]
    foreach ($t in (Split-List $Matches[3])) {
      Test-Known $t $rule
      foreach ($c in $chars) {
        if (-not $c.byTag.ContainsKey($t) -or -not (& $ok $c)) { continue }
        $r = $c.byTag[$t]
        $bad = switch ($kind) { 'MAX' { $r -gt $n } 'MIN' { $r -lt $n } 'UNIQUEMENT' { $r -ne $n } }
        if ($bad) { $issues.Add("$($c.name) : $t $(Show-Stars $r) ($kind $(Show-Stars $n))") }
      }
    }
  }
  elseif ($body -match '^\S+ R.SERV. : (.+?) → (.+)$') {
    $t = $Matches[1].Trim(); $names = Split-List $Matches[2]; Test-Known $t $rule
    foreach ($c in $chars) { if ($c.byTag[$t] -eq 3 -and $names -notcontains $c.name) { $issues.Add("$($c.name) : $t $(Show-Stars 3) réservé à $($names -join ', ')") } }
  }
  elseif ($body -match '^R.SERV. DANS (.+?) : (.+?) → (.+)$') {
    $mg = Get-Norm $Matches[1]; $t = $Matches[2].Trim(); $names = Split-List $Matches[3]; Test-Known $t $rule
    foreach ($c in $chars) { if (((Get-Norm $c.title) -eq $mg -or $c.manga -eq $mg) -and $c.byTag.ContainsKey($t) -and $names -notcontains $c.name) { $issues.Add("$($c.name) : $t réservé dans $($c.title) à $($names -join ', ')") } }
  }
  elseif ($body -match '^JAMAIS : (.+?) → (.+)$') {
    $t = $Matches[1].Trim(); $names = Split-List $Matches[2]; Test-Known $t $rule
    foreach ($c in $chars) { if ($names -contains $c.name -and $c.byTag.ContainsKey($t)) { $issues.Add("$($c.name) : ne doit jamais avoir $t") } }
  }
  elseif ($body -match '^UN PAR MANGA : (.+)$') {
    $t = $Matches[1].Trim(); Test-Known $t $rule
    $chars | Where-Object { $_.byTag.ContainsKey($t) } | Group-Object manga | Where-Object { $_.Count -gt 1 } | ForEach-Object {
      $issues.Add("$($_.Name) : $t chez plusieurs persos ($((@($_.Group) | ForEach-Object { $_.name }) -join ', '))")
    }
  }
  elseif ($body -match '^SI (.+?) : (.+)$') {
    $cond = $Matches[1].Trim(); $then = $Matches[2].Trim()
    $orMore = $cond -match '\s+ou plus$'; $cond = $cond -replace '\s+ou plus$', ''
    $cn = 0; if ($cond -match '^(.+?)\s+(\S*' + $STAR + '+)$') { $cond = $Matches[1].Trim(); $cn = Get-Stars $Matches[2] }
    Test-Known $cond $rule
    foreach ($c in $chars) {
      if (-not $c.byTag.ContainsKey($cond) -or -not (& $ok $c)) { continue }
      $r = $c.byTag[$cond]
      if ($cn -and (($orMore -and $r -lt $cn) -or (-not $orMore -and $r -ne $cn))) { continue }
      if ($then -match '^(.+?) MAX (\S+)$') {
        $t = $Matches[1].Trim(); $mx = Get-Stars $Matches[2]
        if ($c.byTag.ContainsKey($t) -and $c.byTag[$t] -gt $mx) { $issues.Add("$($c.name) : $t $(Show-Stars $c.byTag[$t]) alors qu'il a $cond (MAX $(Show-Stars $mx))") }
      } else {
        $alts = foreach ($alt in ($then -split '\s+OU\s+')) { if ($alt -match '^(.+?)\s+(\S+)$') { [pscustomobject]@{ t = $Matches[1].Trim(); n = (Get-Stars $Matches[2]) } } }
        if (-not ($alts | Where-Object { $c.byTag.ContainsKey($_.t) -and $c.byTag[$_.t] -ge $_.n })) { $issues.Add("$($c.name) : a $cond, il lui faut $then") }
      }
    }
  }
  elseif ($body -match '^OBLIGATOIRE : au moins (\d+) tags? (.+)$') {
    $n = [int]$Matches[1]; $what = $Matches[2].Trim()
    if ($what -match 'hors Univers') {
      $need = Get-Stars $what
      foreach ($c in $chars) { if (-not ($c.byKey.Keys | Where-Object { -not $_.StartsWith('univers|') -and $c.byKey[$_] -ge $need })) { $issues.Add("$($c.name) : aucun tag $(Show-Stars $need) hors Univers") } }
    } else {
      $slug = ($catLabel.GetEnumerator() | Where-Object { $_.Value -eq $what } | Select-Object -First 1).Key
      if (-not $slug) { $issues.Add("Règle « $rule » : catégorie « $what » inconnue."); continue }
      $low = @($chars | Where-Object { [int]$_.perCat[$slug] -lt $n })
      if ($low) { $issues.Add("Moins de $n tags $what ($($low.Count)) : $(($low | ForEach-Object { "$($_.name) ($([int]$_.perCat[$slug]))" }) -join ', ')") }
    }
  }
  elseif ($body -match '^CONSEIL : 5 tags') {
    $exempt = 'Protagoniste', 'Deutéragoniste', 'Tritagoniste'
    foreach ($c in $chars) {
      if ($exempt | Where-Object { $c.byTag.ContainsKey($_) }) { continue }
      if ($c.byTag['Antagoniste'] -eq 3) { continue }
      $n3 = @($c.byKey.Keys | Where-Object { -not $_.StartsWith('univers|') -and $c.byKey[$_] -eq 3 }).Count
      if ($n3 -gt 5) { $advice.Add("$($c.name) : $n3 tags $(Show-Stars 3) hors Univers") }
    }
  }
  elseif ($body -match '^CONSEIL') { }
  else { $issues.Add("Règle non comprise par le script (à vérifier à la main) : $rule") }
}
foreach ($c in $chars) { if (-not $c.hasImage) { $issues.Add("$($c.name) ($($c.title)) : pas d'image") } }

$scope = if ($Manga) { " (mangas : $($Manga -join ', '))" } else { '' }
Write-Output "=== Vérification$scope : $($chars.Count) persos ==="
Write-Output "`n--- Règles du guide : $($issues.Count) problème(s) ---"
if ($issues.Count) { $issues | ForEach-Object { Write-Output " - $_" } } else { Write-Output " Aucun." }
if ($advice.Count) { Write-Output "`n--- Conseils (non bloquants) ---"; $advice | ForEach-Object { Write-Output " - $_" } }

# ---------- Rapport complet : Undercover ----------
Write-Output "`n--- Undercover (barème $($pts[1])/$($pts[2])/$($pts[3]), au moins $minVR tag(s) $(Show-Stars 3) commun(s)) ---"
$drawn = New-Object 'System.Collections.Generic.HashSet[int]'
foreach ($k in $diffs.Keys) {
  $df = $diffs[$k]; $sel = @($pairs | Where-Object { Test-InDiff $_.s $df })
  $cross = @($sel | Where-Object { $chars[$_.a].manga -ne $chars[$_.b].manga }).Count
  foreach ($p in $sel) { [void]$drawn.Add($p.a); [void]$drawn.Add($p.b) }
  $range = if ($null -eq $df.max) { "$($df.min) et plus" } else { "$($df.min) à $($df.max - 1)" }
  Write-Output (" {0,-10} ({1}) : {2} paires, dont {3} entre mangas" -f $df.label, $range, $sel.Count, $cross)
}
$never = @(0..($chars.Count - 1) | Where-Object { -not $drawn.Contains($_) } | ForEach-Object { $chars[$_] })
Write-Output " Jamais tirés : $($never.Count)"
$never | Group-Object title | ForEach-Object { Write-Output "   $($_.Name) : $((@($_.Group) | ForEach-Object { $_.name }) -join ', ')" }
