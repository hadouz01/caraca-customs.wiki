$ErrorActionPreference = 'Stop'
$scratch = Split-Path $MyInvocation.MyCommand.Path
$proj = 'C:\DEV\MyMods\caraca-customs-template-1.21.1'
$recipes = Join-Path $proj 'src\main\resources\data\caraca_customs\recipe'
$base = 'https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items'
$utf8 = New-Object System.Text.UTF8Encoding $false

$names = @{}
foreach ($line in [System.IO.File]::ReadAllLines((Join-Path $scratch 'names.tsv'), $utf8)) {
    $id, $en, $pt = $line.Split("`t")
    $names[$id] = @{ en = $en; pt = $pt }
}

$tags = @{
    'caraca_customs:tier_1_poke_ball_materials' = @{ id = 'minecraft:copper_ingot'; en = 'Copper Ingot (regular material, configurable)'; pt = 'Lingote de Cobre (material das regulares, configurável)' }
    'caraca_customs:tier_x_poke_ball_materials' = @{ id = 'minecraft:quartz'; en = 'Nether Quartz (Ultra material, configurable)'; pt = 'Quartzo do Nether (material das Ultra, configurável)' }
    'c:foods' = @{ id = 'minecraft:bread'; en = 'Any food'; pt = 'Qualquer comida' }
}
$tags['cobblemon:tier_1_poke_ball_materials'] = $tags['caraca_customs:tier_1_poke_ball_materials']
$overrides = Join-Path $proj 'src\main\resources\resourcepacks\caraca_recipe_overrides\data\cobblemon\recipe'

function RecipeFile($id) {
    $override = Join-Path $overrides "$id.json"
    if (Test-Path $override) { return $override }
    Join-Path $recipes "$id.json"
}

function Icon($id, $lang, $title, $size = 32) {
    $ns, $path = $id.Split(':')
    if (-not $title) { if (-not $names.ContainsKey($id)) { Write-Host "NO NAME [$id]" }; $title = $names[$id][$lang] }
    "<img src=`"$base/$ns/$path.png`" width=`"$size`" height=`"$size`" title=`"$title`" alt=`"$title`">"
}

function Ingredient($entry, $lang) {
    if ($null -eq $entry) { return "<img src=`"$base/empty.png`" width=`"32`" height=`"32`">" }
    if ($entry.tag) { $t = $tags[$entry.tag]; return Icon $t.id $lang $t[$lang] }
    Icon $entry.item $lang
}

function Grid($file, $lang) {
    $recipe = [System.IO.File]::ReadAllText($file, $utf8) | ConvertFrom-Json
    $cells = New-Object 'object[]' 9
    if ($recipe.type -eq 'minecraft:crafting_shaped') {
        $rows = @($recipe.pattern)
        $width = ($rows | Measure-Object -Property Length -Maximum).Maximum
        $offset = [int][Math]::Floor((3 - $width) / 2)
        for ($r = 0; $r -lt $rows.Count; $r++) {
            for ($c = 0; $c -lt $rows[$r].Length; $c++) {
                $key = [string]$rows[$r][$c]
                if ($key -ne ' ') { $cells[$r * 3 + $c + $offset] = $recipe.key.$key }
            }
        }
    } else {
        $i = 0; foreach ($entry in $recipe.ingredients) { $cells[$i++] = $entry }
    }
    $result = $recipe.result; $result.id = $result.id -replace "^cobblemon:", "caraca_customs:"
    $count = if ($result.count) { $result.count } else { 1 }
    $out = "<table>"
    for ($r = 0; $r -lt 3; $r++) {
        $out += "<tr>"
        for ($c = 0; $c -lt 3; $c++) { $out += "<td>$(Ingredient $cells[$r * 3 + $c] $lang)</td>" }
        if ($r -eq 0) { $out += "<td rowspan=`"3`">➜</td><td rowspan=`"3`" align=`"center`">$(Icon $result.id $lang)<br><b>×$count</b></td>" }
        $out += "</tr>"
    }
    $out + "</table>"
}

function Recipes($ids, $lang) {
    $out = "<table>"
    for ($i = 0; $i -lt $ids.Count; $i += 2) {
        $out += "<tr>"
        foreach ($id in $ids[$i..([Math]::Min($i + 1, $ids.Count - 1))]) {
            $name = $names["caraca_customs:$id"][$lang]
            $out += "<td valign=`"top`"><b>$name</b><br>$(Grid (RecipeFile $id) $lang)</td>"
        }
        $out += "</tr>"
    }
    $out + "</table>"
}

$colors = 'aquamarine', 'azure', 'cherry', 'cinnamon', 'citrine', 'lavender', 'lime', 'poke', 'premier', 'roseate', 'saffron', 'slate', 'smoked', 'verdant'
$ancient = $colors | ForEach-Object { if ($_ -eq 'premier') { 'ivory' } else { $_ } }
$families = [ordered]@{
    regular       = $colors | ForEach-Object { "${_}_ball" }
    ultra         = $colors | ForEach-Object { "ultra_${_}_ball" }
    ancient       = $ancient | ForEach-Object { "ancient_${_}_ball" }
    ancient_ultra = $ancient | ForEach-Object { "ancient_ultra_${_}_ball" }
    caraca        = @('caraca_ball', 'ancient_caraca_ball')
}

$text = @{
    en = @{
        switch = '**English** | [Português (Brasil)](Receitas-das-Pokébolas)'
        intro = "Every Poké Ball recipe of the mod, as it comes by default. Hover an item to see its name.`n`n- The copper ingot and the Nether quartz are the default regular and Ultra materials; both can be swapped in the [Configuration](Configuration), and `"Fill Empty Spaces With`" can fill the empty corners of the Ultra recipes.`n- Ultra balls are made from the regular (or Ancient) ball of the same color.`n- The Ancient Caraca Ball takes any food where the bread is shown.`n- Color mixing recipes are on the [Poké Balls](Poke-Balls#color-mixing) page."
        titles = @{ regular = 'Regular'; ultra = 'Ultra'; ancient = 'Ancient'; ancient_ultra = 'Ancient Ultra'; caraca = 'Caraca' }
        file = 'Ball-Recipes.md'
    }
    pt = @{
        switch = '[English](Ball-Recipes) | **Português (Brasil)**'
        intro = "Todas as receitas de pokébolas do mod, do jeito que vêm por padrão. Passe o mouse num item para ver o nome dele.`n`n- O Lingote de Cobre e o Quartzo do Nether são os materiais padrão das regulares e das Ultra; os dois podem ser trocados na [Configuração](Configuração), e o `"Preencher Espaços Vazios com`" pode preencher os cantos vazios das receitas Ultra.`n- As pokébolas Ultra são feitas a partir da pokébola regular (ou Antiga) da mesma cor.`n- A Caraca Bola Antiga aceita qualquer comida onde aparece o Pão.`n- As receitas de mistura de cores estão na página [Pokébolas](Pokébolas#mistura-de-cores)."
        titles = @{ regular = 'Regulares'; ultra = 'Ultra'; ancient = 'Antigas'; ancient_ultra = 'Ultra Antigas'; caraca = 'Caraca Bolas' }
        file = 'Receitas-das-Pokébolas.md'
    }
}

foreach ($lang in 'en', 'pt') {
    $t = $text[$lang]
    $page = "$($t.switch)`n`n$($t.intro)`n"
    foreach ($family in $families.Keys) {
        $page += "`n## $($t.titles[$family])`n`n$(Recipes @($families[$family]) $lang)`n"
    }
    [System.IO.File]::WriteAllText((Join-Path $proj "wiki\$($t.file)"), $page, $utf8)

    $examples = @{
        'saffron' = (Grid "$recipes\saffron_ball.json" $lang)
        'ultra'   = (Grid "$recipes\ultra_saffron_ball.json" $lang)
        'ancient' = (Grid "$recipes\ancient_saffron_ball.json" $lang)
        'caraca'  = (Grid "$recipes\caraca_ball.json" $lang)
        'mix'     = (Grid "$recipes\mixing\saffron_ball_from_citrine_ball.json" $lang)
        'unmix'   = (Grid "$recipes\mixing\citrine_ball_from_saffron_ball.json" $lang)
        'cornerfill' = (Grid (Join-Path $scratch 'corner_fill_example.json') $lang)
    }
    foreach ($key in $examples.Keys) {
        [System.IO.File]::WriteAllText((Join-Path $scratch "grid_${lang}_$key.html"), $examples[$key], $utf8)
    }
}
Write-Host 'ok'

$ptPages = 'Início', 'Pokébolas', 'Bagas', 'Tiers-de-Jogador', 'Exp-Share-para-Todos', 'O-Caracatron-3000', 'Velocidade-ao-Seguir', 'Configuração', 'Receitas-das-Pokébolas'
foreach ($file in Get-ChildItem (Join-Path $proj 'wiki') -Filter *.md) {
    $content = [System.IO.File]::ReadAllText($file.FullName, $utf8)
    if ($content -notmatch '\{\{') { continue }
    $lang = if ($ptPages -contains $file.BaseName) { 'pt' } else { 'en' }
    $content = [regex]::Replace($content, '\{\{([^}]+)\}\}', {
        param($m)
        $marker = $m.Groups[1].Value
        if ($marker -like 'grid:*') {
            return [System.IO.File]::ReadAllText((Join-Path $scratch "grid_${lang}_$($marker.Substring(5)).html"), $utf8)
        }
        if ($marker -like 'balls:*') {
            $color = $marker.Substring(6)
            $old = if ($color -eq 'premier') { 'ivory' } else { $color }
            return (@("${color}_ball", "ultra_${color}_ball", "ancient_${old}_ball", "ancient_ultra_${old}_ball") |
                ForEach-Object { Icon "caraca_customs:$_" $lang $null 24 }) -join ' '
        }
        $id, $size = $marker.Split('@')
        if (-not $size) { $size = 24 }
        Icon $id $lang $null $size
    })
    [System.IO.File]::WriteAllText($file.FullName, $content, $utf8)
    Write-Host "markers: $($file.Name)"
}
