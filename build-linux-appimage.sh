#!/usr/bin/env bash

set -o errexit
set -o pipefail
set -o nounset

#! A Linux build script for Dope Overlord: Remastered
version="1.0.0"
# The World as we know it
langGameTitle="Dope Overlord: Remastered"
langGameExecutable="DopeOverlordRemastered.AppImage"
langGameCreator="Eris"
langGameSPDXLicense="LicenseRef-MIT-HumanDev"
# Messages from the stars
langNoPython="You need Python to both build and run langGameTitle."
langNoBuildTools="You need Nuitka to build $langGameTitle."
langBuildStarted="Starting build of $langGameTitle..."
langBuildFailed="Build failed. Please check the output for errors."
langBuildSucceeded="Build succeeded! Enjoy $langGameTitle!"
langOfferInstall="Would you like to install it now? [y/N]"
langOfferInstallAccepted="Attempting to install it for you..."
LangOfferInstallFailed="Installation failed. Please install the software manually."

# My niece wanted me to put this heart here :)

# /\/\
# \  /
#  \/

# Check for Python
if command -v python3 &>/dev/null 2>&1; then
    PYTHON=python3
elif command -v python &>/dev/null 2>&1; then
    PYTHON=python
else
    echo "$langNoPython"
    exit 1
fi

# Check for Nuitka
if ! "$PYTHON" -m pip show nuitka &>/dev/null 2>&1; then
    echo "$langNoBuildTools"
    read -r -p "$langOfferInstall " offerToInstall
    if [[ "$offerToInstall" =~ ^[Yy]$ ]]; then
        echo "$langOfferInstallAccepted"
        if ! "$PYTHON" -m pip install nuitka; then
            echo "$LangOfferInstallFailed"
            exit 1
        fi
    else
        exit 1
    fi
fi

entryScript="game.py"

nuitkaArgs=(
    -m nuitka
    --mode=app-dist
    --linux-create-installer
    "--product-version=$version"
    "--product-name=$langGameTitle"
    "--company-name=$langGameCreator"
    "--copyright=$langGameCreator"
    "--linux-app-license=$langGameSPDXLicense"
    "--output-filename=$langGameExecutable"
    "--linux-installer-output=$langGameExecutable"
    "--file-description=$langGameTitle"
    --linux-app-icon=icon.png
    --enable-plugin=tk-inter
    --linux-app-console-mode=disable
    "$entryScript"
)
# for Linux
echo "$langBuildStarted"

if ! "$PYTHON" "${nuitkaArgs[@]}"; then
    echo "$langBuildFailed"
    exit 1
fi

# All is well.
echo "$langBuildSucceeded"
