# Simple MVC Web Application

A beginner-friendly ASP.NET Core MVC web application demonstrating the Model-View-Controller pattern.

## Features

- Create, read, update, and delete tasks
- Mark tasks as complete/incomplete
- Clean and modern user interface
- Responsive design

## Prerequisites

- .NET 8.0 SDK or later
- A code editor (Visual Studio, VS Code, or Rider)

## Getting Started

### 1. Restore Dependencies

```bash
dotnet restore
```

### 2. Run the Application

```bash
dotnet run
```

### 3. Open in Browser

Navigate to `https://localhost:5001` or `http://localhost:5000` (the exact URL will be shown in the console)

## Project Structure

```
SimpleMvcApp/
├── Controllers/
│   └── HomeController.cs      # Handles HTTP requests
├── Models/
│   ├── TaskItem.cs            # Data model
│   └── TaskRepository.cs      # Data access layer
├── Views/
│   ├── Home/
│   │   ├── Index.cshtml       # Task list view
│   │   ├── Create.cshtml     # Create task view
│   │   ├── Edit.cshtml       # Edit task view
│   │   └── About.cshtml      # About page
│   ├── Shared/
│   │   └── _Layout.cshtml    # Main layout
│   ├── _ViewImports.cshtml   # Global imports
│   └── _ViewStart.cshtml     # Layout configuration
├── wwwroot/
│   └── css/
│       └── site.css          # Styles
├── Program.cs                   # Application entry point
└── SimpleMvcApp.csproj       # Project file
```

## MVC Pattern Explained

### Model
- **TaskItem.cs**: Represents a single task with properties (Id, Title, Description, IsCompleted, CreatedDate)
- **TaskRepository.cs**: Manages task data (in-memory storage for this demo)

### View
- **Razor Views (.cshtml)**: HTML templates that display data to users
- Located in the `Views` folder, organized by controller name

### Controller
- **HomeController.cs**: Handles user requests, processes data, and returns views
- Contains action methods like `Index()`, `Create()`, `Edit()`, `Delete()`

## How It Works

1. User makes a request (e.g., clicks a link)
2. Routing sends the request to the appropriate controller action
3. Controller interacts with the model to get/update data
4. Controller returns a view with the data
5. View renders HTML and sends it to the user's browser

## Learning Points

- **Routing**: URLs map to controller actions
- **Model Binding**: Form data automatically maps to model properties
- **Razor Syntax**: `@` symbol is used to embed C# code in views
- **Tag Helpers**: `asp-controller`, `asp-action` generate URLs automatically
- **Dependency Injection**: TaskRepository is injected into HomeController

## Next Steps

- Add database support (Entity Framework Core)
- Add user authentication
- Add validation attributes to models
- Add unit tests
- Deploy to Azure or other hosting platforms

## Troubleshooting

If you encounter issues:

1. Ensure .NET SDK is installed: `dotnet --version`
2. Restore packages: `dotnet restore`
3. Clean and rebuild: `dotnet clean && dotnet build`
4. Check the console for error messages

## License

This is a learning project. Feel free to use and modify as needed.
