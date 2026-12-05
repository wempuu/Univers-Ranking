# Ajoute des persos (et au besoin un nouveau manga ou de nouveaux tags Univers) à data/mangas.json.
# Rien n'est écrit si une seule erreur est trouvée. Le fichier est réécrit au format exact des outils du site
# (JSON.stringify(data, null, 2)), donc le diff ne montre que les ajouts.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File ajouter.ps1 -Fichier ajouts.txt [-Data .../data/mangas.json] [-Essai]
#
# Format du fichier d'ajouts (UTF-8, une instruction par ligne, # = commentaire) :
#   @manga|slug|Titre|groupe1:Libellé 1;groupe2:Libellé 2     crée un manga vide (s'il n'existe pas)
#   @tag|univers|Nom du tag                                    ajoute un tag à la FIN de la liste de sa catégorie
#   =Nom du perso|slug-du-manga|id-du-groupe|url-de-l-image    début d'un perso
#   physique|Tag:3, Tag:2, Tag                                 ses tags par catégorie (slug de catégorie),
#   role|...                                                   rareté après « : » (1 si absente)
#   style-de-combat|...
#   caractere|...
#   univers|...
# Chaque perso est inséré après le dernier perso de son groupe ; ses tags sont rangés dans l'ordre de la liste.
param([Parameter(Mandatory)][string]$Fichier, [string]$Data, [switch]$Essai)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$ErrorActionPreference = 'Stop'
if (-not $Data) { $Data = Join-Path (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path 'data\mangas.json' }

# Écriture JSON identique à JSON.stringify(data, null, 2) + "\n" (format utilisé par les outils du site)
function ConvertTo-JsJson($v, [int]$indent = 0) {
  $pad = ' ' * ($indent + 2); $end = ' ' * $indent
  if ($null -eq $v) { return 'null' }
  if ($v -is [bool]) { if ($v) { return 'true' } else { return 'false' } }
  if ($v -is [string]) {
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append('"')
    foreach ($ch in $v.ToCharArray()) {
      switch ($ch) {
        '"' { [void]$sb.Append('\"') }
        '\' { [void]$sb.Append('\\') }
        "`n" { [void]$sb.Append('\n') }
        "`r" { [void]$sb.Append('\r') }
        "`t" { [void]$sb.Append('\t') }
        "`b" { [void]$sb.Append('\b') }
        "`f" { [void]$sb.Append('\f') }
        default { if ([int]$ch -lt 0x20) { [void]$sb.Append(('\u{0:x4}' -f [int]$ch)) } else { [void]$sb.Append($ch) } }
      }
    }
    [void]$sb.Append('"')
    return $sb.ToString()
  }
  if ($v -is [int] -or $v -is [long] -or $v -is [decimal] -or $v -is [double] -or $v -is [single]) {
    return ([double]$v).ToString('R', [Globalization.CultureInfo]::InvariantCulture)
  }
  if ($v -is [System.Collections.IList]) {
    if ($v.Count -eq 0) { return '[]' }
    $items = foreach ($x in $v) { $pad + (ConvertTo-JsJson $x ($indent + 2)) }
    return "[`n" + ($items -join ",`n") + "`n$end]"
  }
  $props = @($v.PSObject.Properties)
  if ($props.Count -eq 0) { return '{}' }
  $items = foreach ($p in $props) { $pad + (ConvertTo-JsJson $p.Name 0) + ': ' + (ConvertTo-JsJson $p.Value ($indent + 2)) }
  return "{`n" + ($items -join ",`n") + "`n$end}"
}

function Read-Data([string]$path) {
  return [IO.File]::ReadAllText($path, [Text.Encoding]::UTF8) | ConvertFrom-Json
}

function Write-Data($data, [string]$path) {
  $text = (ConvertTo-JsJson $data 0) + "`n"
  [IO.File]::WriteAllText($path, $text, (New-Object System.Text.UTF8Encoding($false)))
}

# ---------- Lecture ----------
$d = Read-Data $Data
$err = New-Object System.Collections.Generic.List[string]
$log = New-Object System.Collections.Generic.List[string]
$blocks = @(); $cur = $null
foreach ($l in [IO.File]::ReadAllLines((Resolve-Path $Fichier), [Text.Encoding]::UTF8)) {
  $l = $l.Trim(); if (-not $l -or $l.StartsWith('#')) { continue }
  if ($l.StartsWith('@manga|')) {
    $f = $l.Split('|'); if ($f.Count -lt 4) { $err.Add("Ligne @manga incomplète : $l"); continue }
    $slug = $f[1].Trim()
    if ($d.mangas.PSObject.Properties[$slug]) { $log.Add("Manga $slug déjà présent : ligne @manga ignorée."); continue }
    $groups = @(foreach ($g in ($f[3] -split ';')) { if ($g.Trim()) { $id, $lab = $g.Split(':', 2); [pscustomobject][ordered]@{ id = $id.Trim(); label = $lab.Trim() } } })
    $d.mangas | Add-Member -NotePropertyName $slug -NotePropertyValue ([pscustomobject][ordered]@{ title = $f[2].Trim(); groups = $groups; characters = @() })
    $log.Add("Nouveau manga : $($f[2].Trim()) ($slug), groupes : $(($groups | ForEach-Object { $_.id }) -join ', ')")
  }
  elseif ($l.StartsWith('@tag|')) {
    $f = $l.Split('|', 3); $cat = $f[1].Trim(); $t = $f[2].Trim()
    if (-not $d.tags.PSObject.Properties[$cat]) { $err.Add("Catégorie inconnue pour @tag : $cat"); continue }
    $other = $d.tags.PSObject.Properties | Where-Object { $_.Name -ne $cat -and @($_.Value.values) -contains $t } | Select-Object -First 1
    if ($other) { $err.Add("Le tag « $t » existe déjà dans la catégorie $($other.Name)."); continue }
    if (@($d.tags.$cat.values) -contains $t) { $log.Add("Tag $t déjà dans $cat."); continue }
    $d.tags.$cat.values = @($d.tags.$cat.values) + $t
    $log.Add("Nouveau tag : $t (fin de $cat)")
  }
  elseif ($l.StartsWith('=')) { $cur = @{ head = $l.Substring(1); lines = @() }; $blocks += $cur }
  elseif ($cur) { $cur.lines += $l }
  else { $err.Add("Ligne hors d'un perso : $l") }
}

# ---------- Persos ----------
$cats = @($d.tags.PSObject.Properties | ForEach-Object { $_.Name })
$normName = { param($s) ($s.Normalize([Text.NormalizationForm]::FormD) -replace '\p{Mn}', '' -replace '(ou|uu|oo)', 'o' -replace '[^a-zA-Z]', '').ToLower() }
$n = 0
foreach ($b in $blocks) {
  $h = $b.head.Split('|')
  if ($h.Count -lt 4) { $err.Add("En-tête incomplet (=Nom|manga|groupe|image) : $($b.head)"); continue }
  $name = $h[0].Trim(); $mg = $h[1].Trim(); $group = $h[2].Trim(); $img = ($h[3..($h.Count - 1)] -join '|').Trim()
  $m = $d.mangas.$mg
  if (-not $m) { $err.Add("$name : manga inconnu « $mg » (ajoute une ligne @manga)"); continue }
  $nn = & $normName $name
  $dup = foreach ($mp in $d.mangas.PSObject.Properties) { foreach ($c in $mp.Value.characters) { if ((& $normName $c.name) -eq $nn) { "$($c.name) ($($mp.Name))" } } }
  if ($dup) { $err.Add("$name : existe déjà ou nom très proche : $($dup -join ', ')"); continue }
  if (@($m.groups).Count -and -not @($m.groups | Where-Object { $_.id -eq $group }).Count) { $err.Add("$name : groupe « $group » inconnu dans $mg (groupes : $((@($m.groups) | ForEach-Object { $_.id }) -join ', '))"); continue }
  if (-not $img) { $err.Add("$name : pas d'image (obligatoire)"); continue }
  $tags = [ordered]@{}; $rar = [ordered]@{}
  foreach ($line in $b.lines) {
    $cat, $rest = $line.Split('|', 2)
    if ($cats -notcontains $cat) { $err.Add("$name : catégorie inconnue « $cat »"); continue }
    $order = @($d.tags.$cat.values); $vals = @(); $cr = [ordered]@{}
    foreach ($p in ($rest -split ',')) {
      $p = $p.Trim(); if (-not $p) { continue }
      $r = 1
      if ($p -match '^(.+?)\s*:\s*([123])$') { $p = $Matches[1].Trim(); $r = [int]$Matches[2] }
      if ($order -notcontains $p) {
        $where = $d.tags.PSObject.Properties | Where-Object { @($_.Value.values) -contains $p } | Select-Object -First 1
        $err.Add("$name : tag « $p » absent de $cat$(if ($where) { " (il est dans $($where.Name))" } else { ' (ajoute une ligne @tag si c''est voulu)' })"); continue
      }
      if ($vals -contains $p) { continue }
      $vals += $p; if ($r -ge 2) { $cr[$p] = $r }
    }
    if ($vals.Count -gt 10) { $err.Add("$name : plus de 10 tags en $cat") }
    $tags[$cat] = @($vals | Sort-Object { $order.IndexOf($_) })
    if ($cr.Count) { $sorted = [ordered]@{}; foreach ($v in $tags[$cat]) { if ($cr.Contains($v)) { $sorted[$v] = $cr[$v] } }; $rar[$cat] = [pscustomobject]$sorted }
  }
  $tagsObj = [ordered]@{}; foreach ($cat in $cats) { if ($tags.Contains($cat)) { $tagsObj[$cat] = $tags[$cat] } }
  $ch = [pscustomobject][ordered]@{ name = $name; group = $group; image = $img; tags = [pscustomobject]$tagsObj; tagRarity = [pscustomobject]$rar }
  $list = [System.Collections.ArrayList]@($m.characters)
  $idx = -1; for ($i = 0; $i -lt $list.Count; $i++) { if ($list[$i].group -eq $group) { $idx = $i } }
  if ($idx -lt 0) {
    # groupe encore vide : avant le premier perso d'un groupe placé plus loin dans l'ordre des groupes
    $gi = [array]::IndexOf(@($m.groups | ForEach-Object { $_.id }), $group)
    $idx = $list.Count - 1
    for ($i = 0; $i -lt $list.Count; $i++) { if ([array]::IndexOf(@($m.groups | ForEach-Object { $_.id }), $list[$i].group) -gt $gi) { $idx = $i - 1; break } }
  }
  $list.Insert($idx + 1, $ch)
  $m.characters = @($list)
  $log.Add("+ $name ($mg, $group)"); $n++
}

if ($err.Count) { Write-Output "ERREURS ($($err.Count)) - rien n'a été écrit :"; $err | ForEach-Object { Write-Output " - $_" }; exit 1 }
$log | ForEach-Object { Write-Output $_ }
if ($Essai) { Write-Output "`nEssai : $n persos valides, rien n'a été écrit."; exit 0 }
Write-Data $d $Data
Write-Output "`n$n persos ajoutés dans $Data."
