using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Data;

namespace ScholarConnect.API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class StudentsController : ControllerBase
    {
        private readonly ScholarConnectContext _context;

        public StudentsController(ScholarConnectContext context)
        {
            _context = context;
        }

        // POST: api/students/login
        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginRequest request)
        {
            // We use .Trim() and .ToLower() to avoid errors if the user accidentally leaves a space
            var student = await _context.Students
                .FirstOrDefaultAsync(s => s.Email.Trim().ToLower() == request.Email.Trim().ToLower()
                                       && s.PasswordHash == request.Password);

            if (student == null)
            {
                return Unauthorized(new { message = "Invalid email or password." });
            }

            return Ok(new { studentId = student.StudentID, fullName = student.FullName });
        }
    }

    // A simple class to receive the login data from Flutter
    public class LoginRequest
    {
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
    }
}