using Microsoft.AspNetCore.Mvc;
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
    }
}