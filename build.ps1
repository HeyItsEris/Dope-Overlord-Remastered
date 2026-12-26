#! A Windows build script for Dope Overlord: Remastered
$version = "1.1.0"
# The World as we know it
$langGameTitle = "Dope Overlord: Remastered"
$langGameCreator = "Eris"
# Messages from the stars
$langNoPython = "You need Python to both build and run this game."
$langNoBuildTools = "You need Nuitka to build this game."
$langBuildFailed = "Build failed. Please check the output for errors."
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
    "--windows-console-mode=disable",
    $entryScript
)
# for Windows
& $weHavePython.Source @nuitkaArgs

if ($LASTEXITCODE -ne 0) {
    Write-Host $langBuildFailed -ForegroundColor Red
    exit 1
}
