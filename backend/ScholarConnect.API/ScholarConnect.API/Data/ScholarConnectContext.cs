using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Models;

namespace ScholarConnect.API.Data
{
    public class ScholarConnectContext : DbContext
    {
        public ScholarConnectContext(DbContextOptions<ScholarConnectContext> options) : base(options)
        {
        }

        // This tells EF Core to create a "Bursaries" table mapping to your SQL table
        public DbSet<Bursary> Bursaries { get; set; }
        public DbSet<Application> Applications { get; set; }
        public DbSet<Student> Students { get; set; }
        public DbSet<Admin> Admins { get; set; }
    }
}
