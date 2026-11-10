Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$scratch = Split-Path $MyInvocation.MyCommand.Path
$proj = 'C:\DEV\MyMods\caraca-customs-template-1.21.1'
$wiki = Join-Path $proj 'wiki\images\items'
$roots = @{
    'caraca_customs' = Join-Path $proj 'src\main\resources\assets\caraca_customs'
    'cobblemon'      = 'C:\DEV\MineMods\cobblemon\common\src\main\resources\assets\cobblemon'
    'minecraft'      = Join-Path $scratch 'mc\assets\minecraft'
}

function ReadJson($path) { [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8) | ConvertFrom-Json }

$langs = @{
    en = @( (ReadJson "$($roots.caraca_customs)\lang\en_us.json"), (ReadJson "$($roots.cobblemon)\lang\en_us.json"), (ReadJson "$($roots.minecraft)\lang\en_us.json") )
    pt = @( (ReadJson "$($roots.caraca_customs)\lang\pt_br.json"), (ReadJson "$($roots.cobblemon)\lang\pt_br.json"),
            (ReadJson 'C:\Users\Augusto-PC\.gradle\caches\fabric-loom\assets\objects\5c\5c4e81285dbda60479129a13832e8634a868fd39') )
}

function NameOf($id, $lang) {
    $ns, $path = $id.Split(':')
    foreach ($table in $langs[$lang]) {
        foreach ($key in @("item.$ns.$path", "block.$ns.$path")) {
            $value = $table.$key
            if ($value) { return $value }
        }
    }
    return $path
}

function TextureOf($id) {
    $ns, $path = $id.Split(':')
    $root = $roots[$ns]
    if ($id -eq 'minecraft:cobblestone') { return "$root\textures\block\cobblestone.png" }
    $model = "$root\models\item\$path.json"
    if (Test-Path $model) {
        $layer = (ReadJson $model).textures.layer0
        if ($layer) { $tex = $layer.Split(':')[-1]; return "$root\textures\$tex.png" }
    }
    return "$root\textures\item\$path.png"
}

function Upscale($source, $target, $size) {
    $image = [System.Drawing.Image]::FromFile($source)
    $frame = [Math]::Min($image.Width, $image.Height)
    $bitmap = New-Object System.Drawing.Bitmap $size, $size
    $g = [System.Drawing.Graphics]::FromImage($bitmap)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
    $g.DrawImage($image, (New-Object System.Drawing.Rectangle 0, 0, $size, $size), (New-Object System.Drawing.Rectangle 0, 0, $frame, $frame), [System.Drawing.GraphicsUnit]::Pixel)
    $g.Dispose(); $image.Dispose()
    New-Item -ItemType Directory -Force (Split-Path $target) | Out-Null
    $bitmap.Save($target, [System.Drawing.Imaging.ImageFormat]::Png); $bitmap.Dispose()
}

$ids = Get-Content (Join-Path $scratch 'ids.txt') | Where-Object { $_ }
$rows = foreach ($id in $ids) {
    $ns, $path = $id.Split(':')
    $tex = TextureOf $id
    if (-not (Test-Path $tex)) { Write-Host "MISSING $id $tex"; continue }
    Upscale $tex "$wiki\$ns\$path.png" 64
    "$id`t$(NameOf $id 'en')`t$(NameOf $id 'pt')"
}
[System.IO.File]::WriteAllLines((Join-Path $scratch 'names.tsv'), $rows, (New-Object System.Text.UTF8Encoding $false))

$blank = New-Object System.Drawing.Bitmap 64, 64
$blank.Save("$wiki\empty.png", [System.Drawing.Imaging.ImageFormat]::Png); $blank.Dispose()
Write-Host "done $($rows.Count)"
