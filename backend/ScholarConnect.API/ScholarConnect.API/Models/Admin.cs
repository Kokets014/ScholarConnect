using System.ComponentModel.DataAnnotations.Schema;

namespace ScholarConnect.API.Models
{
    [Table("Admin")]
    public class Admin
    {
        public int AdminID { get; set; }
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string PasswordHash { get; set; } = string.Empty;
    }
}