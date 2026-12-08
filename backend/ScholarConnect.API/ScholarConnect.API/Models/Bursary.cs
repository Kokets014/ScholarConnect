using System.ComponentModel.DataAnnotations.Schema;

namespace ScholarConnect.API.Models
{
    [Table("Bursary")]
    public class Bursary
    {
        public int BursaryID { get; set; }
        public int AdminID { get; set; }
        public string BursaryName { get; set; } = string.Empty;
        public string Provider { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;
        public DateTime ClosingDate { get; set; }
        public string ApplicationURL { get; set; } = string.Empty;
    }
}