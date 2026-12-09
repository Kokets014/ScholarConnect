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

        // GET: api/bursaries?search=sasol
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Bursary>>> GetBursaries([FromQuery] string? search)
        {
            // Start with all bursaries
            var query = _context.Bursaries.AsQueryable();

            // If the user typed a search term, filter the results
            if (!string.IsNullOrEmpty(search))
            {
                search = search.ToLower();
                query = query.Where(b => b.BursaryName.ToLower().Contains(search)
                                      || b.Provider.ToLower().Contains(search)
                                      || b.Description.ToLower().Contains(search));
            }

            return await query.ToListAsync();
        }
    }
}