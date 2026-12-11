using System.ComponentModel.DataAnnotations.Schema;

namespace ScholarConnect.API.Models
{
    [Table("Application")] 
    public class Application
    {
        public int ApplicationID { get; set; }
        public int StudentID { get; set; }
        public int BursaryID { get; set; }
        public string ApplicationStatus { get; set; } = "Pending";
        public DateTime ApplicationDate { get; set; } = DateTime.Now;

        public string? Motivation { get; set; }
    }
}
