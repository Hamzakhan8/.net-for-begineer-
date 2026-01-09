# How to Run the Application

## Problem: "localhost refused to connect"

This error means the application server is not running. Follow these steps to fix it:

## Step 1: Install .NET SDK

The .NET SDK is required to run this application.

### Download and Install:
1. Go to: **https://dotnet.microsoft.com/download**
2. Download **.NET 8.0 SDK** (or later)
3. Run the installer
4. **IMPORTANT**: Restart your terminal/IDE after installation

### Verify Installation:
Open a **new** terminal window and run:
```bash
dotnet --version
```

You should see something like: `8.0.xxx`

## Step 2: Run the Application

### Option A: Using the Batch File (Windows)
Double-click `run-app.bat` or run:
```bash
run-app.bat
```

### Option B: Using Command Line
```bash
# Navigate to project directory
cd "c:\Users\hamza.khan\Desktop\.net basic"

# Restore dependencies (first time only)
dotnet restore

# Run the application
dotnet run
```

## Step 3: Access the Application

After running `dotnet run`, you'll see output like:
```
Now listening on: https://localhost:5001
Now listening on: http://localhost:5000
```

Open your browser and go to:
- **https://localhost:5001** (recommended)
- OR **http://localhost:5000**

## Troubleshooting

### "dotnet: command not found"
- .NET SDK is not installed
- OR .NET SDK is not in your system PATH
- **Solution**: Install .NET SDK and restart your terminal

### "Port already in use"
- Another application is using port 5000 or 5001
- **Solution**: Stop the other application or change the port in `Program.cs`

### "Certificate error" (HTTPS)
- First time running, you may need to trust the development certificate
- **Solution**: Run `dotnet dev-certs https --trust` (Windows/Mac)

### Still having issues?
1. Make sure you're in the correct directory (where `SimpleMvcApp.csproj` is located)
2. Check that all project files are present
3. Try `dotnet clean` then `dotnet restore` then `dotnet build`
4. Check the error messages in the terminal for specific issues

## Alternative: Using Visual Studio

If you have Visual Studio installed:
1. Open `SimpleMvcApp.csproj` in Visual Studio
2. Press F5 or click the "Run" button
3. Visual Studio will handle everything automatically
