# Recherches AniList (API GraphQL publique, sans compte) pour les images des persos et les affiches des mangas.
#   ... -File anilist.ps1 -Oeuvre "Kimetsu no Yaiba" [-Type ANIME|MANGA]   oeuvres : id, titres, affiche (cover extraLarge)
#   ... -File anilist.ps1 -Perso "Tanjiro" [-Media 101922]                persos : id, nom, image large, oeuvres
#   ... -File anilist.ps1 -Liste 101922 -Sortie persos.tsv                tous les persos d'une oeuvre (id, nom, autres noms, image)
# AniList limite le nombre de requêtes : en cas de refus (429), le script attend une minute et réessaie.
param([string]$Oeuvre, [string]$Type = 'ANIME', [string]$Perso, [int]$Media, [int]$Liste, [string]$Sortie)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$ErrorActionPreference = 'Stop'

function Invoke-AniList([string]$q, $vars) {
  $body = @{ query = $q; variables = $vars } | ConvertTo-Json -Depth 6 -Compress
  $bytes = [Text.Encoding]::UTF8.GetBytes($body)
  for ($t = 1; $t -le 4; $t++) {
    try { return Invoke-RestMethod -Uri 'https://graphql.anilist.co' -Method Post -ContentType 'application/json; charset=utf-8' -Body $bytes }
    catch {
      if ($t -eq 4) { throw }
      Write-Host "AniList refuse ou ne répond pas ($($_.Exception.Message.Split("`n")[0])), nouvel essai dans 65 s..."
      Start-Sleep -Seconds 65
    }
  }
}

if ($Oeuvre) {
  $q = 'query($s:String,$t:MediaType){Page(perPage:8){media(search:$s,type:$t){id format seasonYear title{romaji english} coverImage{extraLarge}}}}'
  $r = Invoke-AniList $q @{ s = $Oeuvre; t = $Type.ToUpper() }
  foreach ($m in $r.data.Page.media) { "{0}`t{1} / {2}`t{3} {4}`t{5}" -f $m.id, $m.title.romaji, $m.title.english, $m.format, $m.seasonYear, $m.coverImage.extraLarge }
  exit 0
}
if ($Perso) {
  $q = 'query($s:String){Page(perPage:8){characters(search:$s){id name{full alternative} image{large} media(perPage:3){nodes{id title{romaji}}}}}}'
  $r = Invoke-AniList $q @{ s = $Perso }
  $list = $r.data.Page.characters
  if ($Media) { $list = $list | Where-Object { $_.media.nodes.id -contains $Media } }
  if (-not $list) { "AUCUN résultat pour « $Perso »$(if ($Media) { " dans l'oeuvre $Media" })"; exit 0 }
  foreach ($c in $list) { "{0}`t{1}`t{2}`t{3}" -f $c.id, $c.name.full, $c.image.large, (($c.media.nodes | ForEach-Object { "$($_.id):$($_.title.romaji)" }) -join ', ') }
  exit 0
}
if ($Liste) {
  $q = 'query($id:Int,$p:Int){Media(id:$id){title{romaji} characters(page:$p,perPage:25,sort:[ROLE,RELEVANCE]){pageInfo{hasNextPage} nodes{id name{full alternative} image{large}}}}}'
  $out = New-Object System.Collections.Generic.List[string]; $p = 1
  do {
    $r = Invoke-AniList $q @{ id = $Liste; p = $p }
    foreach ($n in $r.data.Media.characters.nodes) { $out.Add("$($n.id)`t$($n.name.full)`t$(($n.name.alternative | Where-Object { $_ }) -join ' / ')`t$($n.image.large)") }
    $more = $r.data.Media.characters.pageInfo.hasNextPage; $p++
    Start-Sleep -Milliseconds 900
  } while ($more)
  if ($Sortie) { [IO.File]::WriteAllLines($Sortie, [string[]]$out, (New-Object Text.UTF8Encoding($false))); "$($out.Count) persos de $($r.data.Media.title.romaji) écrits dans $Sortie" }
  else { $out }
  exit 0
}
"Indique -Oeuvre, -Perso ou -Liste (voir l'en-tête du script)."
