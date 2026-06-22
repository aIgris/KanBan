using Microsoft.EntityFrameworkCore;
using KanbanBoard.Api.Data;
using KanbanBoard.Api.Models.Entities;
using KanbanBoard.Api.Models.DTOs;

namespace KanbanBoard.Api.Services
{
    public interface IBoardService
    {
        Task<BoardResponseDto?> CreateBoard(int userId, CreateBoardDto dto);
        Task<BoardResponseDto?> GetBoard(int boardId, int userId);
        Task<List<BoardResponseDto>> GetUserBoards(int userId);
        Task<BoardResponseDto?> UpdateBoard(int boardId, int userId, UpdateBoardDto dto);
        Task<bool> DeleteBoard(int boardId, int userId);
        Task<Column> AddColumn(int boardId, int userId, CreateColumnDto dto);
    }

    public class BoardService : IBoardService
    {
        private readonly ApplicationDbContext _context;

        public BoardService(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<BoardResponseDto?> CreateBoard(int userId, CreateBoardDto dto)
        {
            var user = await _context.Users.FindAsync(userId);
            if (user == null) return null;

            var board = new Board
            {
                Name = dto.Name,
                Description = dto.Description,
                OwnerId = userId
            };

            _context.Boards.Add(board);
            await _context.SaveChangesAsync();

            // Создаём стандартные колонки
            var defaultColumns = new[]
            {
                new Column { Name = "To Do", Position = 0, BoardId = board.Id },
                new Column { Name = "In Progress", Position = 1, BoardId = board.Id },
                new Column { Name = "Done", Position = 2, BoardId = board.Id }
            };

            _context.Columns.AddRange(defaultColumns);
            await _context.SaveChangesAsync();

            return await GetBoard(board.Id, userId);
        }

        public async Task<BoardResponseDto?> GetBoard(int boardId, int userId)
        {
            var board = await _context.Boards
                .Include(b => b.Owner)
                .Include(b => b.Columns.OrderBy(c => c.Position))
                    .ThenInclude(c => c.Tasks.OrderBy(t => t.Position))
                        .ThenInclude(t => t.Assignee)
                .FirstOrDefaultAsync(b => b.Id == boardId && b.OwnerId == userId);

            if (board == null) return null;

            return new BoardResponseDto
            {
                Id = board.Id,
                Name = board.Name,
                Description = board.Description,
                OwnerId = board.OwnerId,
                OwnerName = board.Owner?.Name ?? string.Empty,
                CreatedAt = board.CreatedAt,
                Columns = board.Columns.Select(c => new ColumnResponseDto
                {
                    Id = c.Id,
                    Name = c.Name,
                    Position = c.Position,
                    Color = c.Color,
                    Tasks = c.Tasks.Select(t => new TaskResponseDto
                    {
                        Id = t.Id,
                        Title = t.Title,
                        Description = t.Description,
                        Position = t.Position,
                        Priority = t.Priority,
                        DueDate = t.DueDate,
                        CreatedAt = t.CreatedAt,
                        UpdatedAt = t.UpdatedAt,
                        ColumnId = t.ColumnId,
                        AssigneeId = t.AssigneeId,
                        AssigneeName = t.Assignee?.Name
                    }).ToList()
                }).ToList()
            };
        }

        public async Task<List<BoardResponseDto>> GetUserBoards(int userId)
        {
            var boards = await _context.Boards
                .Include(b => b.Owner)
                .Where(b => b.OwnerId == userId)
                .Select(b => new BoardResponseDto
                {
                    Id = b.Id,
                    Name = b.Name,
                    Description = b.Description,
                    OwnerId = b.OwnerId,
                    OwnerName = b.Owner != null ? b.Owner.Name : string.Empty,
                    CreatedAt = b.CreatedAt,
                    Columns = new List<ColumnResponseDto>()
                })
                .ToListAsync();

            return boards;
        }

        public async Task<BoardResponseDto?> UpdateBoard(int boardId, int userId, UpdateBoardDto dto)
        {
            var board = await _context.Boards
                .FirstOrDefaultAsync(b => b.Id == boardId && b.OwnerId == userId);

            if (board == null) return null;

            board.Name = dto.Name;
            board.Description = dto.Description;
            board.UpdatedAt = DateTime.UtcNow;

            await _context.SaveChangesAsync();

            return await GetBoard(boardId, userId);
        }

        public async Task<bool> DeleteBoard(int boardId, int userId)
        {
            var board = await _context.Boards
                .FirstOrDefaultAsync(b => b.Id == boardId && b.OwnerId == userId);

            if (board == null) return false;

            _context.Boards.Remove(board);
            await _context.SaveChangesAsync();
            return true;
        }

        public async Task<Column> AddColumn(int boardId, int userId, CreateColumnDto dto)
        {
            var board = await _context.Boards
                .FirstOrDefaultAsync(b => b.Id == boardId && b.OwnerId == userId);

            if (board == null) throw new Exception("Board not found");

            var column = new Column
            {
                Name = dto.Name,
                Position = dto.Position,
                Color = dto.Color,
                BoardId = boardId
            };

            _context.Columns.Add(column);
            await _context.SaveChangesAsync();

            return column;
        }
    }
}