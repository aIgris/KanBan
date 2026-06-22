using Microsoft.EntityFrameworkCore;
using KanbanBoard.Api.Data;
using KanbanBoard.Api.Models.Entities;
using KanbanBoard.Api.Models.DTOs;

namespace KanbanBoard.Api.Services
{
    public interface ITaskService
    {
        Task<TaskResponseDto?> CreateTask(int boardId, int columnId, int userId, CreateTaskDto dto);
        Task<TaskResponseDto?> UpdateTask(int taskId, int userId, UpdateTaskDto dto);
        Task<bool> MoveTask(int taskId, int userId, MoveTaskDto dto);
        Task<bool> DeleteTask(int taskId, int userId);
    }

    public class TaskService : ITaskService
    {
        private readonly ApplicationDbContext _context;

        public TaskService(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<TaskResponseDto?> CreateTask(int boardId, int columnId, int userId, CreateTaskDto dto)
        {
            var board = await _context.Boards
                .FirstOrDefaultAsync(b => b.Id == boardId && b.OwnerId == userId);

            if (board == null) return null;

            var column = await _context.Columns.FindAsync(columnId);
            if (column == null || column.BoardId != boardId) return null;

            var maxPosition = await _context.TaskItems
                .Where(t => t.ColumnId == columnId)
                .MaxAsync(t => (int?)t.Position) ?? -1;

            var task = new TaskItem
            {
                Title = dto.Title,
                Description = dto.Description,
                Priority = dto.Priority,
                DueDate = dto.DueDate,
                AssigneeId = dto.AssigneeId,
                ColumnId = columnId,
                Position = maxPosition + 1
            };

            _context.TaskItems.Add(task);
            await _context.SaveChangesAsync();

            return await GetTaskResponse(task.Id);
        }

        public async Task<TaskResponseDto?> UpdateTask(int taskId, int userId, UpdateTaskDto dto)
        {
            var task = await GetTaskWithAccess(taskId, userId);
            if (task == null) return null;

            task.Title = dto.Title;
            task.Description = dto.Description;
            task.Priority = dto.Priority;
            task.DueDate = dto.DueDate;
            task.AssigneeId = dto.AssigneeId;
            task.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return await GetTaskResponse(taskId);
        }

        public async Task<bool> MoveTask(int taskId, int userId, MoveTaskDto dto)
        {
            var task = await GetTaskWithAccess(taskId, userId);
            if (task == null) return false;

            var newColumn = await _context.Columns.FindAsync(dto.NewColumnId);
            if (newColumn == null) return false;

            // Переупорядочиваем задачи в старой колонке
            var oldColumnTasks = await _context.TaskItems
                .Where(t => t.ColumnId == task.ColumnId && t.Position > task.Position)
                .ToListAsync();

            foreach (var t in oldColumnTasks)
            {
                t.Position--;
            }

            // Переупорядочиваем задачи в новой колонке
            var newColumnTasks = await _context.TaskItems
                .Where(t => t.ColumnId == dto.NewColumnId && t.Position >= dto.NewPosition)
                .ToListAsync();

            foreach (var t in newColumnTasks)
            {
                t.Position++;
            }

            // Перемещаем задачу
            task.ColumnId = dto.NewColumnId;
            task.Position = dto.NewPosition;
            task.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();
            return true;
        }

        public async Task<bool> DeleteTask(int taskId, int userId)
        {
            var task = await GetTaskWithAccess(taskId, userId);
            if (task == null) return false;

            // Переупорядочиваем оставшиеся задачи
            var remainingTasks = await _context.TaskItems
                .Where(t => t.ColumnId == task.ColumnId && t.Position > task.Position)
                .ToListAsync();

            foreach (var t in remainingTasks)
            {
                t.Position--;
            }

            _context.TaskItems.Remove(task);
            await _context.SaveChangesAsync();
            return true;
        }

        private async Task<TaskItem?> GetTaskWithAccess(int taskId, int userId)
        {
            return await _context.TaskItems
                .Include(t => t.Column)
                    .ThenInclude(c => c!.Board)
                .FirstOrDefaultAsync(t => t.Id == taskId && t.Column!.Board!.OwnerId == userId);
        }

        private async Task<TaskResponseDto?> GetTaskResponse(int taskId)
        {
            var task = await _context.TaskItems
                .Include(t => t.Assignee)
                .FirstOrDefaultAsync(t => t.Id == taskId);

            if (task == null) return null;

            return new TaskResponseDto
            {
                Id = task.Id,
                Title = task.Title,
                Description = task.Description,
                Position = task.Position,
                Priority = task.Priority,
                DueDate = task.DueDate,
                CreatedAt = task.CreatedAt,
                UpdatedAt = task.UpdatedAt,
                ColumnId = task.ColumnId,
                AssigneeId = task.AssigneeId,
                AssigneeName = task.Assignee?.Name
            };
        }
    }
}