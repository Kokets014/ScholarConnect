using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Data;
using ScholarConnect.API.Models;

namespace ScholarConnect.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ApplicationsController : ControllerBase
    {
        private readonly ScholarConnectContext _context;

        public ApplicationsController(ScholarConnectContext context)
        {
            _context = context;
        }

        // POST: api/applications
        // POST: api/applications
        [HttpPost]
        public async Task<ActionResult<Application>> SubmitApplication(Application application)
        {
            // 1. Check if the bursary exists
            var bursary = await _context.Bursaries.FindAsync(application.BursaryID);
            if (bursary == null)
            {
                return NotFound(new { message = "Bursary not found." });
            }

            // 2. Check if the closing date has passed
            if (bursary.ClosingDate.Date < DateTime.Now.Date)
            {
                return BadRequest(new { message = "The application deadline for this bursary has passed." });
            }

            // 3. Save the application
            _context.Applications.Add(application);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(SubmitApplication), new { id = application.ApplicationID }, application);
        }
        // GET: api/applications/student
        [HttpGet("student/{studentId}")]
        public async Task<IActionResult> GetStudentApplications(int studentId)
        {
            var applications = await _context.Applications
                .Where(a => a.StudentID == studentId)
                .Join(_context.Bursaries,
                    app => app.BursaryID,
                    bursary => bursary.BursaryID,
                    (app, bursary) => new
                    {
                        ApplicationID = app.ApplicationID,
                        BursaryName = bursary.BursaryName,
                        Provider = bursary.Provider,
                        ApplicationStatus = app.ApplicationStatus,
                        ApplicationDate = app.ApplicationDate,
                        Motivation = app.Motivation 
                    })
                .ToListAsync();

            return Ok(applications);
        }
    }
}