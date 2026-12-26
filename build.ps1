# TODO: Actually build lol

# Messages from the stars
$langNoPython = "You need Python to both build and run this game."
$langNoBuildTools = "You need Nuitka to build this game."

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
  exit 1
}
