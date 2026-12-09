using Microsoft.AspNetCore.Identity.Data;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ScholarConnect.API.Data;
using ScholarConnect.API.Models;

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
        // POST: api/students/register
        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterRequest request)
        {
            // 1. Check if the email already exists in the database
            var existingStudent = await _context.Students
                .FirstOrDefaultAsync(s => s.Email.ToLower() == request.Email.ToLower());

            if (existingStudent != null)
            {
                return BadRequest(new { message = "A student with this email already exists." });
            }

            // 2. Create a new Student object
            var newStudent = new Student
            {
                FullName = request.FullName,
                Email = request.Email,
                PasswordHash = request.Password, // In a real app, hash this password!
                Institution = request.Institution,
                StudyField = request.StudyField
            };

            // 3. Save to the database
            _context.Students.Add(newStudent);
            await _context.SaveChangesAsync();

            // 4. Return success
            return Ok(new { message = "Registration successful!", studentId = newStudent.StudentID });
        }
    }

    // A simple class to receive the login data from Flutter
    public class LoginRequest
    {
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
    }
    public class RegisterRequest
    {
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
        public string Institution { get; set; } = string.Empty;
        public string StudyField { get; set; } = string.Empty;
    }
}