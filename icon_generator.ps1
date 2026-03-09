# icon_generator.ps1
Write-Host "Generating app icons for TriviaX..." -ForegroundColor Green

 = "assets/images/logo.png"
 = "android/app/src/main/res"

# Android icon sizes
 = @(
    @{size=48; folder="mipmap-mdpi"},
    @{size=72; folder="mipmap-hdpi"},
    @{size=96; folder="mipmap-xhdpi"},
    @{size=144; folder="mipmap-xxhdpi"},
    @{size=192; folder="mipmap-xxxhdpi"}
)

# iOS icon sizes
 = @(
    @{size=20; name="Icon-20@1x.png"},
    @{size=40; name="Icon-20@2x.png"},
    @{size=60; name="Icon-20@3x.png"},
    @{size=29; name="Icon-29@1x.png"},
    @{size=58; name="Icon-29@2x.png"},
    @{size=87; name="Icon-29@3x.png"},
    @{size=40; name="Icon-40@1x.png"},
    @{size=80; name="Icon-40@2x.png"},
    @{size=120; name="Icon-40@3x.png"},
    @{size=120; name="Icon-60@2x.png"},
    @{size=180; name="Icon-60@3x.png"},
    @{size=76; name="Icon-76@1x.png"},
    @{size=152; name="Icon-76@2x.png"},
    @{size=167; name="Icon-83.5@2x.png"},
    @{size=1024; name="Icon-1024.png"}
)

Write-Host "NOTE: This script requires ImageMagick to be installed." -ForegroundColor Yellow
Write-Host "Please install ImageMagick from: https://imagemagick.org/script/download.php#windows" -ForegroundColor Yellow
Write-Host ""
Write-Host "Or manually create icons using an online tool like: https://appicon.co/" -ForegroundColor Cyan

