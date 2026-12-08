using System.ComponentModel.DataAnnotations.Schema;

namespace ScholarConnect.API.Models
{
    [Table("Student")]
    public class Student
    {
        public int StudentID { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string PasswordHash { get; set; } = string.Empty;
        public string Institution { get; set; } = string.Empty;
        public string StudyField { get; set; } = string.Empty;
    }
}