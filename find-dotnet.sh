#!/bin/bash

echo "Searching for .NET SDK installation..."
echo ""

# Common installation paths
PATHS=(
    "/c/Program Files/dotnet"
    "/c/Program Files (x86)/dotnet"
    "/c/Program Files/Microsoft/dotnet"
    "$HOME/.dotnet"
    "/usr/local/share/dotnet"
)

FOUND=0

for path in "${PATHS[@]}"; do
    if [ -f "$path/dotnet.exe" ] || [ -f "$path/dotnet" ]; then
        echo "Found .NET SDK at: $path"
        echo ""
        echo "To use it in this session, run:"
        echo "export PATH=\"$path:\$PATH\""
        echo ""
        echo "Then try: dotnet --version"
        echo ""
        FOUND=1
        break
    fi
done

if [ $FOUND -eq 0 ]; then
    echo ".NET SDK not found in common locations."
    echo ""
    echo "Please install .NET 8.0 SDK from:"
    echo "https://dotnet.microsoft.com/download"
    echo ""
    echo "After installation:"
    echo "1. Restart your terminal"
    echo "2. Run: dotnet --version"
    echo "3. If still not found, add the installation path to your system PATH"
fi
