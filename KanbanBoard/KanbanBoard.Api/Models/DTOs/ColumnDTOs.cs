namespace KanbanBoard.Api.Models.DTOs
{
    public class CreateColumnDto
    {
        public string Name { get; set; } = string.Empty;
        public int Position { get; set; }
        public string? Color { get; set; }
    }

    public class UpdateColumnDto
    {
        public string Name { get; set; } = string.Empty;
        public int Position { get; set; }
        public string? Color { get; set; }
    }

    public class ColumnResponseDto
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public int Position { get; set; }
        public string? Color { get; set; }
        public List<TaskResponseDto> Tasks { get; set; } = new();
    }
}