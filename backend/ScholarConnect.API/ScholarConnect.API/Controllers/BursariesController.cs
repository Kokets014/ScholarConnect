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
        // POST: api/bursaries
        [HttpPost]
        public async Task<ActionResult<Bursary>> CreateBursary(Bursary bursary)
        {
            _context.Bursaries.Add(bursary);
            await _context.SaveChangesAsync();
            return CreatedAtAction(nameof(GetBursaries), new { id = bursary.BursaryID }, bursary);
        }

        // DELETE: api/bursaries/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteBursary(int id)
        {
            var bursary = await _context.Bursaries.FindAsync(id);
            if (bursary == null) return NotFound();

            // Delete linked applications and favourites first (to avoid foreign key errors)
            var linkedApps = _context.Applications.Where(a => a.BursaryID == id);
            _context.Applications.RemoveRange(linkedApps);

            _context.Bursaries.Remove(bursary);
            await _context.SaveChangesAsync();

            return NoContent();
        }
    }
}