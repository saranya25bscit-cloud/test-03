$ErrorActionPreference = "Stop"
$sourceDir = Join-Path $PSScriptRoot "Source-Code"
$apkDir = Join-Path $PSScriptRoot "apk"

if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: Flutter SDK is not installed or not on PATH." -ForegroundColor Red
    Write-Host "Install Flutter + Java 17 + Android SDK, or push to GitHub to build via .github/workflows/build-apk.yml"
    exit 1
}

Push-Location $sourceDir
try {
    if (-not (Test-Path "android")) {
        Write-Host "Generating Android & Web platform folders..."
        flutter create . --project-name listenly --org com.example --platforms=android,web
    }
    flutter pub get
    flutter analyze
    flutter test
    flutter build apk --release

    $builtApk = Join-Path $sourceDir "build\app\outputs\flutter-apk\app-release.apk"
    $destApk = Join-Path $apkDir "listenly-1.0.0.apk"
    New-Item -ItemType Directory -Force -Path $apkDir | Out-Null
    Copy-Item -Force $builtApk $destApk
    $sizeMb = [Math]::Round((Get-Item $destApk).Length / 1MB, 2)
    Write-Host "SUCCESS: Built $destApk ($sizeMb MB)" -ForegroundColor Green
} finally {
    Pop-Location
}
