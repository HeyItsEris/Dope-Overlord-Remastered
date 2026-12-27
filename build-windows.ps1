#! A Windows build script for Dope Overlord: Remastered
$version = "1.0.0"
# The World as we know it
$langGameTitle = "Dope Overlord: Remastered"
$langGameExecutable = "DopeOverlordRemastered"
$langGameCreator = "Eris"
$langGameSPDXLicense = "LicenseRef-MIT-HumanDev"
# Messages from the stars
$langNoPython = "You need Python to both build and run $langGameTitle."
$langNoBuildTools = "You need Nuitka to build $langGameTitle."
$langBuildStarted = "Starting build of $langGameTitle..."
$langBuildFailed = "Build failed. Please check the output for errors."
$langBuildSucceeded = "Build succeeded! Enjoy $langGameTitle!"
$langOfferInstall = "Would you like to install it now? [y/N]"
$langOfferInstallAccepted = "Attempting to install it for you..."
$LangOfferInstallFailed = "Installation failed. Please install the software manually."

# Check for Python
$weHavePython = Get-Command python -ErrorAction SilentlyContinue

if (-not $weHavePython) {
    Write-Host $langNoPython -ForegroundColor Red
    exit 1
}

# Check for Nuitka
& $weHavePython.Source -m pip show Nuitka >$null 2>&1
$weHaveBuildTools = ($LASTEXITCODE -eq 0)

if (-not $weHaveBuildTools) {
    Write-Host $langNoBuildTools -ForegroundColor Red

    $offerToInstall = Read-Host $langOfferInstall
    if ($offerToInstall -match 'y') {
        Write-Host $langOfferInstallAccepted -ForegroundColor Cyan
        & $weHavePython.Source -m pip install "Nuitka[app]"
        if ($LASTEXITCODE -ne 0) {
            Write-Host $LangOfferInstallFailed -ForegroundColor Red
            exit 1
        }
    } else {
        exit 1
    }
}

#! Compile Dope Overlord
$entryScript = "game.py"

$nuitkaArgs = @(
    "-m", "nuitka",
    "--onefile",
    "--product-version=$version",
    "--product-name=$langGameTitle",
    "--company-name=$langGameCreator",
    "--copyright=$langGameCreator",
    "--output-filename=$langGameExecutable",
    "--file-description=$langGameTitle",
    "--windows-icon-from-ico=icon.png",
    "--enable-plugin=tk-inter",
    "--windows-console-mode=disable",
    $entryScript
)
# for Windows
Write-Host $langBuildStarted -ForegroundColor Cyan
& $weHavePython.Source @nuitkaArgs

if ($LASTEXITCODE -ne 0) {
    Write-Host $langBuildFailed -ForegroundColor Red
    exit 1
}
# All is well.
Write-Host $langBuildSucceeded -ForegroundColor Green
