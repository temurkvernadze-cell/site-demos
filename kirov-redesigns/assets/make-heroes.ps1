Add-Type -AssemblyName System.Drawing

function New-HeroJpeg {
  param($path, $w, $h, $c1, $c2, $c3, $accent)
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'HighQuality'
  $r1 = New-Object System.Drawing.Rectangle 0, 0, $w, $h
  $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush $r1, $c1, $c2, 125.0
  $g.FillRectangle($br, $r1)

  $pathObj = New-Object System.Drawing.Drawing2D.GraphicsPath
  $pathObj.AddEllipse([int]($w * 0.05), [int](-$h * 0.2), [int]($w * 0.7), [int]($h * 0.9))
  $pb = New-Object System.Drawing.Drawing2D.PathGradientBrush $pathObj
  $pb.CenterColor = $c3
  $pb.SurroundColors = @([System.Drawing.Color]::FromArgb(0, $c3))
  $g.FillPath($pb, $pathObj)

  $band = New-Object System.Drawing.SolidBrush $accent
  $g.FillRectangle($band, 0, [int]($h * 0.72), $w, [int]($h * 0.28))

  $pen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(40, 255, 255, 255), 2)
  for ($i = 0; $i -lt 8; $i++) {
    $x = [int]($w * (0.15 + $i * 0.1))
    $g.DrawLine($pen, $x, [int]($h * 0.15), ($x + 40), [int]($h * 0.85))
  }

  $dirName = Split-Path $path -Parent
  if (-not (Test-Path $dirName)) { New-Item -ItemType Directory -Force -Path $dirName | Out-Null }
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Jpeg)
  $g.Dispose(); $bmp.Dispose(); $br.Dispose(); $pb.Dispose(); $band.Dispose(); $pen.Dispose()
  Write-Output "wrote $path"
}

$root = Split-Path -Parent $MyInvocation.MyCommand.Path

New-HeroJpeg (Join-Path $root "gorev-hero.jpg") 1600 1200 `
  ([System.Drawing.Color]::FromArgb(28, 26, 23)) `
  ([System.Drawing.Color]::FromArgb(18, 17, 15)) `
  ([System.Drawing.Color]::FromArgb(180, 232, 163, 23)) `
  ([System.Drawing.Color]::FromArgb(90, 18, 17, 15)

New-HeroJpeg (Join-Path $root "selenadent-hero.jpg") 1600 1100 `
  ([System.Drawing.Color]::FromArgb(232, 236, 230)) `
  ([System.Drawing.Color]::FromArgb(246, 243, 238)) `
  ([System.Drawing.Color]::FromArgb(140, 111, 143, 122)) `
  ([System.Drawing.Color]::FromArgb(70, 255, 253, 249)

New-HeroJpeg (Join-Path $root "urprof-hero.jpg") 1600 1200 `
  ([System.Drawing.Color]::FromArgb(44, 50, 48)) `
  ([System.Drawing.Color]::FromArgb(26, 28, 27)) `
  ([System.Drawing.Color]::FromArgb(120, 61, 107, 90)) `
  ([System.Drawing.Color]::FromArgb(80, 232, 225, 212)

New-HeroJpeg (Join-Path $root "styling-hero.jpg") 1800 1200 `
  ([System.Drawing.Color]::FromArgb(92, 61, 46)) `
  ([System.Drawing.Color]::FromArgb(63, 41, 30)) `
  ([System.Drawing.Color]::FromArgb(130, 235, 209, 180)) `
  ([System.Drawing.Color]::FromArgb(100, 244, 238, 228)

New-HeroJpeg (Join-Path $root "styling-bed.jpg") 900 700 `
  ([System.Drawing.Color]::FromArgb(120, 90, 70)) `
  ([System.Drawing.Color]::FromArgb(70, 50, 40)) `
  ([System.Drawing.Color]::FromArgb(100, 240, 230, 210)) `
  ([System.Drawing.Color]::FromArgb(90, 40, 30, 24)

New-HeroJpeg (Join-Path $root "styling-living.jpg") 900 700 `
  ([System.Drawing.Color]::FromArgb(100, 80, 65)) `
  ([System.Drawing.Color]::FromArgb(55, 42, 34)) `
  ([System.Drawing.Color]::FromArgb(110, 210, 190, 160)) `
  ([System.Drawing.Color]::FromArgb(90, 42, 33, 28)

New-HeroJpeg (Join-Path $root "styling-sofa.jpg") 900 700 `
  ([System.Drawing.Color]::FromArgb(80, 70, 60)) `
  ([System.Drawing.Color]::FromArgb(45, 38, 32)) `
  ([System.Drawing.Color]::FromArgb(100, 180, 160, 140)) `
  ([System.Drawing.Color]::FromArgb(90, 30, 25, 20)

New-HeroJpeg (Join-Path $root "okna-hero.jpg") 1600 1200 `
  ([System.Drawing.Color]::FromArgb(180, 210, 230)) `
  ([System.Drawing.Color]::FromArgb(248, 250, 252)) `
  ([System.Drawing.Color]::FromArgb(150, 47, 95, 138)) `
  ([System.Drawing.Color]::FromArgb(60, 255, 255, 255)
