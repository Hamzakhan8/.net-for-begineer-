#!/bin/bash

# Add .NET to PATH if found
if [ -d "/c/Users/hamza.khan/.dotnet" ]; then
    export PATH="/c/Users/hamza.khan/.dotnet:$PATH"
elif [ -d "/c/Program Files/dotnet" ]; then
    export PATH="/c/Program Files/dotnet:$PATH"
elif [ -d "/c/Program Files (x86)/dotnet" ]; then
    export PATH="/c/Program Files (x86)/dotnet:$PATH"
fi

echo "Checking for .NET SDK..."
if ! dotnet --version > /dev/null 2>&1; then
    echo ""
    echo "ERROR: .NET SDK is not installed or not in PATH"
    echo ""
    echo "Please install .NET 8.0 SDK from:"
    echo "https://dotnet.microsoft.com/download"
    echo ""
    exit 1
fi

echo ".NET SDK found: $(dotnet --version)"
echo ""
echo "Restoring dependencies..."
dotnet restore

if [ $? -ne 0 ]; then
    echo "Failed to restore dependencies"
    exit 1
fi

echo ""
echo "Starting the application..."
echo ""
echo "The application will be available at:"
echo "  - https://localhost:5001"
echo "  - http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""
dotnet run
