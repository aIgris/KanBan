using System.ComponentModel.DataAnnotations;

namespace KanbanBoard.Api.Models.Entities
{
    public class TaskItem
    {
        [Key]
        public int Id { get; set; }

        [Required]
        [MaxLength(200)]
        public string Title { get; set; } = string.Empty;

        [MaxLength(2000)]
        public string? Description { get; set; }

        public int Position { get; set; }
        public int? Priority { get; set; }

        public DateTime? DueDate { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? UpdatedAt { get; set; }

        public int ColumnId { get; set; }
        public Column? Column { get; set; }

        public int? AssigneeId { get; set; }
        public User? Assignee { get; set; }
    }
}