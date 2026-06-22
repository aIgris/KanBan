namespace KanbanBoard.Api.Models.DTOs
{
    public class CreateBoardDto
    {
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
    }

    public class UpdateBoardDto
    {
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
    }

    public class BoardResponseDto
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
        public int OwnerId { get; set; }
        public string OwnerName { get; set; } = string.Empty;
        public DateTime CreatedAt { get; set; }
        public List<ColumnResponseDto> Columns { get; set; } = new();
    }
}