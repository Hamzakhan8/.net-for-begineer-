# .NET Beginner Guidelines

## Table of Contents
1. [Introduction](#introduction)
2. [Getting Started](#getting-started)
3. [Basic Concepts](#basic-concepts)
4. [Project Structure](#project-structure)
5. [Common Tasks](#common-tasks)
6. [Best Practices](#best-practices)
7. [Resources](#resources)

## Introduction

This guide is designed to help beginners understand and work with .NET projects. .NET is a free, cross-platform, open-source developer platform for building many different types of applications.

## Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

1. **.NET SDK** - Download from [dotnet.microsoft.com](https://dotnet.microsoft.com/download)
   - Verify installation: `dotnet --version`
2. **Code Editor** - Recommended options:
   - Visual Studio (Windows/Mac)
   - Visual Studio Code (Cross-platform)
   - Rider (Cross-platform)

### Creating Your First Project

```bash
# Create a new console application
dotnet new console -n MyFirstApp

# Navigate to the project directory
cd MyFirstApp

# Run the application
dotnet run
```

### Common .NET Commands

```bash
# Create a new project
dotnet new <project-type> -n <project-name>

# Restore dependencies
dotnet restore

# Build the project
dotnet build

# Run the project
dotnet run

# Add a package
dotnet add package <package-name>

# List installed packages
dotnet list package
```

## Basic Concepts

### What is .NET?

.NET is a platform that includes:
- **Runtime** - Executes your code
- **Libraries** - Pre-built code you can use
- **Languages** - C#, F#, VB.NET
- **Tools** - Command-line tools and IDEs

### Key Terminology

- **Solution (.sln)** - Container for one or more projects
- **Project (.csproj)** - Contains code files and dependencies
- **Namespace** - Organizes code into logical groups
- **Class** - Blueprint for creating objects
- **Method** - Function that performs an action
- **NuGet** - Package manager for .NET

### Basic C# Syntax

```csharp
using System;

namespace MyApp
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Hello, World!");
        }
    }
}
```

## Project Structure

### Typical .NET Project Structure

```
MyProject/
├── Program.cs          # Main entry point
├── MyProject.csproj    # Project file (dependencies, settings)
├── appsettings.json    # Configuration file (if applicable)
└── bin/                # Compiled output
    └── Debug/
        └── net8.0/
```

### Understanding the .csproj File

The `.csproj` file defines:
- Target framework (e.g., net8.0, net6.0)
- Dependencies (NuGet packages)
- Build settings
- Project references

Example:
```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
  </PropertyGroup>
</Project>
```

## Common Tasks

### Working with Variables

```csharp
// Declaring variables
int number = 10;
string name = "John";
bool isActive = true;
double price = 19.99;

// Using var (type inference)
var age = 25;
var message = "Hello";
```

### Working with Collections

```csharp
// Arrays
int[] numbers = { 1, 2, 3, 4, 5 };

// Lists
List<string> names = new List<string>();
names.Add("Alice");
names.Add("Bob");

// Dictionaries
Dictionary<string, int> ages = new Dictionary<string, int>();
ages["Alice"] = 25;
ages["Bob"] = 30;
```

### Error Handling

```csharp
try
{
    // Code that might throw an exception
    int result = 10 / 0;
}
catch (DivideByZeroException ex)
{
    Console.WriteLine($"Error: {ex.Message}");
}
catch (Exception ex)
{
    Console.WriteLine($"General error: {ex.Message}");
}
finally
{
    // Code that always runs
    Console.WriteLine("Cleanup code");
}
```

### Working with Classes

```csharp
public class Person
{
    // Properties
    public string Name { get; set; }
    public int Age { get; set; }
    
    // Constructor
    public Person(string name, int age)
    {
        Name = name;
        Age = age;
    }
    
    // Method
    public void Introduce()
    {
        Console.WriteLine($"Hi, I'm {Name} and I'm {Age} years old.");
    }
}

// Usage
Person person = new Person("John", 25);
person.Introduce();
```

## Best Practices

### Code Organization

1. **Use meaningful names** - Variables, methods, and classes should have clear, descriptive names
   ```csharp
   // Good
   int userAge = 25;
   void CalculateTotalPrice() { }
   
   // Bad
   int x = 25;
   void Calc() { }
   ```

2. **Follow naming conventions**
   - Classes: PascalCase (e.g., `UserAccount`)
   - Methods: PascalCase (e.g., `GetUserData()`)
   - Variables: camelCase (e.g., `userName`)
   - Constants: UPPER_CASE (e.g., `MAX_SIZE`)

3. **Keep methods focused** - Each method should do one thing well

4. **Add comments** - Explain why, not what
   ```csharp
   // Good comment
   // Calculate discount based on membership tier
   decimal discount = CalculateDiscount(membershipTier);
   
   // Bad comment (obvious from code)
   // Set discount to 10
   discount = 10;
   ```

### Error Handling

- Always handle exceptions appropriately
- Use specific exception types when possible
- Don't catch exceptions you can't handle
- Log errors for debugging

### Performance Tips

- Use `StringBuilder` for string concatenation in loops
- Dispose of resources properly (use `using` statements)
- Avoid unnecessary object creation
- Use appropriate collection types

## Resources

### Official Documentation

- [.NET Documentation](https://learn.microsoft.com/dotnet/)
- [C# Guide](https://learn.microsoft.com/dotnet/csharp/)
- [.NET API Reference](https://learn.microsoft.com/dotnet/api/)

### Learning Resources

- [Microsoft Learn](https://learn.microsoft.com/) - Free interactive tutorials
- [C# Yellow Book](http://www.csharpcourse.com/) - Free beginner book
- [.NET Foundation](https://dotnetfoundation.org/) - Community resources

### Tools and Extensions

- **NuGet Package Manager** - Manage dependencies
- **.NET CLI** - Command-line tools
- **IntelliSense** - Code completion in IDEs
- **Debugger** - Step through code execution

### Common NuGet Packages

- **Newtonsoft.Json** - JSON serialization
- **Entity Framework Core** - Database access
- **Serilog** - Logging
- **xUnit** - Unit testing

## Next Steps

1. **Practice** - Build small projects to reinforce concepts
2. **Read Code** - Study open-source .NET projects
3. **Join Community** - Participate in forums and discussions
4. **Build Projects** - Start with simple console apps, then web apps
5. **Learn Patterns** - Study design patterns and best practices

## Troubleshooting

### Common Issues

**Issue**: "dotnet command not found"
- **Solution**: Ensure .NET SDK is installed and added to PATH

**Issue**: Build errors
- **Solution**: Run `dotnet restore` and `dotnet clean`, then rebuild

**Issue**: Package not found
- **Solution**: Check NuGet package name and version, ensure internet connection

**Issue**: Version conflicts
- **Solution**: Check TargetFramework in .csproj matches installed SDK version

### Getting Help

- Check error messages carefully - they often contain solutions
- Search Stack Overflow for specific error messages
- Review official documentation
- Ask in .NET community forums

## Conclusion

This guide provides a foundation for .NET development. Remember:
- Start simple and build complexity gradually
- Practice regularly
- Read and understand error messages
- Don't hesitate to experiment
- Use the community resources available

Happy coding!
