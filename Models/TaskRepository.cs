namespace SimpleMvcApp.Models
{
    public class TaskRepository
    {
        private List<TaskItem> _tasks;
        private int _nextId = 1;

        public TaskRepository()
        {
            _tasks = new List<TaskItem>
            {
                new TaskItem { Id = _nextId++, Title = "Learn MVC", Description = "Understand Model-View-Controller pattern", IsCompleted = false },
                new TaskItem { Id = _nextId++, Title = "Build Web App", Description = "Create a simple web application", IsCompleted = false },
                new TaskItem { Id = _nextId++, Title = "Deploy Application", Description = "Deploy the app to a server", IsCompleted = true }
            };
        }

        public List<TaskItem> GetAllTasks()
        {
            return _tasks;
        }

        public TaskItem? GetTaskById(int id)
        {
            return _tasks.FirstOrDefault(t => t.Id == id);
        }

        public void AddTask(TaskItem task)
        {
            task.Id = _nextId++;
            task.CreatedDate = DateTime.Now;
            _tasks.Add(task);
        }

        public void UpdateTask(TaskItem task)
        {
            var existingTask = GetTaskById(task.Id);
            if (existingTask != null)
            {
                existingTask.Title = task.Title;
                existingTask.Description = task.Description;
                existingTask.IsCompleted = task.IsCompleted;
            }
        }

        public void DeleteTask(int id)
        {
            var task = GetTaskById(id);
            if (task != null)
            {
                _tasks.Remove(task);
            }
        }

        public void ToggleComplete(int id)
        {
            var task = GetTaskById(id);
            if (task != null)
            {
                task.IsCompleted = !task.IsCompleted;
            }
        }
    }
}
