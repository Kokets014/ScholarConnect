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
        [HttpPost]
        public async Task<ActionResult<Application>> SubmitApplication(Application application)
        {
            // Add the application to the database
            _context.Applications.Add(application);
            await _context.SaveChangesAsync();

            // Return the created application
            return CreatedAtAction(nameof(SubmitApplication), new { id = application.ApplicationID }, application);
        }
        // GET: api/applications/student/1
        [HttpGet("student/{studentId}")]
        public async Task<IActionResult> GetStudentApplications(int studentId)
        {
            // We join the Application table with the Bursary table to get the names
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
                        ApplicationDate = app.ApplicationDate
                    })
                .ToListAsync();

            return Ok(applications);
        }
    }
}