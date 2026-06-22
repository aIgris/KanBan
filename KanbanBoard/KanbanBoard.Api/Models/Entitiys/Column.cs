using System.ComponentModel.DataAnnotations;

namespace KanbanBoard.Api.Models.Entities
{
    public class Column
    {
        [Key]
        public int Id { get; set; }

        [Required]
        [MaxLength(50)]
        public string Name { get; set; } = string.Empty;

        public int Position { get; set; }
        public string? Color { get; set; }

        public int BoardId { get; set; }
        public Board? Board { get; set; }

        public ICollection<TaskItem> Tasks { get; set; } = new List<TaskItem>();
    }
}