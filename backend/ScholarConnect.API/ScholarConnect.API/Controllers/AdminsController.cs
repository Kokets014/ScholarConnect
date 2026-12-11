using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Data;

namespace ScholarConnect.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AdminsController : ControllerBase
    {
        private readonly ScholarConnectContext _context;

        public AdminsController(ScholarConnectContext context)
        {
            _context = context;
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] AdminLoginRequest request)
        {
            var admin = await _context.Admins
                .FirstOrDefaultAsync(a => a.Email.Trim().ToLower() == request.Email.Trim().ToLower()
                                       && a.PasswordHash == request.Password);

            if (admin == null) return Unauthorized(new { message = "Invalid admin credentials." });

            return Ok(new { adminId = admin.AdminID, fullName = admin.FullName });
        }
    }

    public class AdminLoginRequest
    {
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
    }
}