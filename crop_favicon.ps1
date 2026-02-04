Add-Type -AssemblyName System.Drawing

$inputPath = "assets/images/profile.jpg"
$outputPath = "assets/images/favicon.png"

# Check if input exists
if (-not (Test-Path $inputPath)) {
    Write-Host "Error: Input file not found."
    exit
}

$image = [System.Drawing.Image]::FromFile($inputPath)
$width = $image.Width
$height = $image.Height
$minDim = [Math]::Min($width, $height)

# Create square bitmap
$target = New-Object System.Drawing.Bitmap($minDim, $minDim)
$graphics = [System.Drawing.Graphics]::FromImage($target)

# Enable high quality
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

# Clear with transparency
$graphics.Clear([System.Drawing.Color]::Transparent)

# Create circular path
$path = New-Object System.Drawing.Drawing2D.GraphicsPath
$path.AddEllipse(0, 0, $minDim, $minDim)
$graphics.SetClip($path)

# Calculate crop coordinates
$x = ($width - $minDim) / 2
$y = ($height - $minDim) / 2
$srcRect = New-Object System.Drawing.Rectangle($x, $y, $minDim, $minDim)
$destRect = New-Object System.Drawing.Rectangle(0, 0, $minDim, $minDim)

# Draw image
$graphics.DrawImage($image, $destRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)

# Save
$target.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)

# Dispose
$graphics.Dispose()
$target.Dispose()
$image.Dispose()

Write-Host "Success: Created $outputPath"
