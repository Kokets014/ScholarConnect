using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Data;
using ScholarConnect.API.Models;

namespace ScholarConnect.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class BursariesController : ControllerBase
    {
        private readonly ScholarConnectContext _context;

        // This is Dependency Injection bringing in your database connection
        public BursariesController(ScholarConnectContext context)
        {
            _context = context;
        }

        // GET: api/bursaries
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Bursary>>> GetBursaries()
        {
            // This translates to: SELECT * FROM Bursary
            return await _context.Bursaries.ToListAsync();
        }
    }
}