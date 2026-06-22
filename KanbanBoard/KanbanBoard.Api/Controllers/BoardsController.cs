using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;
using System.Security.Claims;
using KanbanBoard.Api.Models.DTOs;
using KanbanBoard.Api.Services;

namespace KanbanBoard.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    [Authorize]
    public class BoardsController : ControllerBase
    {
        private readonly IBoardService _boardService;
        private readonly ITaskService _taskService;

        public BoardsController(IBoardService boardService, ITaskService taskService)
        {
            _boardService = boardService;
            _taskService = taskService;
        }

        private int GetUserId() => int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? "0");

        // ==================== ДОСКИ ====================

        /// <summary>
        /// Получить все доски текущего пользователя
        /// </summary>
        [HttpGet]
        public async Task<IActionResult> GetMyBoards()
        {
            var boards = await _boardService.GetUserBoards(GetUserId());
            return Ok(boards);
        }

        /// <summary>
        /// Получить доску по ID со всеми колонками и задачами
        /// </summary>
        [HttpGet("{id}")]
        public async Task<IActionResult> GetBoard(int id)
        {
            var board = await _boardService.GetBoard(id, GetUserId());
            if (board == null)
                return NotFound(new { message = "Доска не найдена" });

            return Ok(board);
        }

        /// <summary>
        /// Создать новую доску
        /// </summary>
        /// <remarks>
        /// Пример запроса:
        /// POST /api/boards
        /// {
        ///     "name": "Мой проект",
        ///     "description": "Описание проекта"
        /// }
        /// </remarks>
        [HttpPost]
        public async Task<IActionResult> CreateBoard(CreateBoardDto dto)
        {
            var board = await _boardService.CreateBoard(GetUserId(), dto);
            return CreatedAtAction(nameof(GetBoard), new { id = board?.Id }, board);
        }

        /// <summary>
        /// Обновить доску
        /// </summary>
        [HttpPut("{id}")]
        public async Task<IActionResult> UpdateBoard(int id, UpdateBoardDto dto)
        {
            var board = await _boardService.UpdateBoard(id, GetUserId(), dto);
            if (board == null)
                return NotFound(new { message = "Доска не найдена" });

            return Ok(board);
        }

        /// <summary>
        /// Удалить доску
        /// </summary>
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteBoard(int id)
        {
            var result = await _boardService.DeleteBoard(id, GetUserId());
            if (!result)
                return NotFound(new { message = "Доска не найдена" });

            return NoContent();
        }

        // ==================== ЗАДАЧИ ====================

        /// <summary>
        /// Создать задачу в колонке
        /// </summary>
        /// <remarks>
        /// Пример запроса:
        /// POST /api/boards/1/columns/1/tasks
        /// {
        ///     "title": "Новая задача",
        ///     "description": "Описание",
        ///     "priority": 3,
        ///     "dueDate": "2025-12-31T00:00:00",
        ///     "assigneeId": 1
        /// }
        /// </remarks>
        [HttpPost("{boardId}/columns/{columnId}/tasks")]
        public async Task<IActionResult> CreateTask(int boardId, int columnId, CreateTaskDto dto)
        {
            var task = await _taskService.CreateTask(boardId, columnId, GetUserId(), dto);
            if (task == null)
                return BadRequest(new { message = "Не удалось создать задачу" });

            return Ok(task);
        }

        /// <summary>
        /// Обновить задачу
        /// </summary>
        [HttpPut("tasks/{taskId}")]
        public async Task<IActionResult> UpdateTask(int taskId, UpdateTaskDto dto)
        {
            var task = await _taskService.UpdateTask(taskId, GetUserId(), dto);
            if (task == null)
                return NotFound(new { message = "Задача не найдена" });

            return Ok(task);
        }

        /// <summary>
        /// Переместить задачу (Drag & Drop)
        /// </summary>
        /// <remarks>
        /// Пример запроса:
        /// POST /api/boards/tasks/1/move
        /// {
        ///     "newColumnId": 2,
        ///     "newPosition": 0
        /// }
        /// </remarks>
        [HttpPost("tasks/{taskId}/move")]
        public async Task<IActionResult> MoveTask(int taskId, MoveTaskDto dto)
        {
            var result = await _taskService.MoveTask(taskId, GetUserId(), dto);
            if (!result)
                return BadRequest(new { message = "Не удалось переместить задачу" });

            return Ok(new { message = "Задача перемещена" });
        }

        /// <summary>
        /// Удалить задачу
        /// </summary>
        [HttpDelete("tasks/{taskId}")]
        public async Task<IActionResult> DeleteTask(int taskId)
        {
            var result = await _taskService.DeleteTask(taskId, GetUserId());
            if (!result)
                return NotFound(new { message = "Задача не найдена" });

            return NoContent();
        }
    }
}