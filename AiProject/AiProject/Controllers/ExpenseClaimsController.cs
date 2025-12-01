using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using AiProject.Data;
using AiProject.Models;
using AiProject.DTOs;

namespace AiProject.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ExpenseClaimsController : ControllerBase
    {
        private readonly ExpenseDbContext _context;

        public ExpenseClaimsController(ExpenseDbContext context)
        {
            _context = context;
        }

        // GET: api/ExpenseClaims
        [HttpGet]
        public async Task<ActionResult<IEnumerable<ExpenseClaimDto>>> GetAllClaims()
        {
            var claims = await _context.ExpenseClaims
                .OrderByDescending(c => c.SubmittedDate)
                .Select(c => new ExpenseClaimDto
                {
                    Id = c.Id,
                    Amount = c.Amount,
                    Reason = c.Reason,
                    Status = c.Status,
                    SubmittedDate = c.SubmittedDate,
                    EmployeeName = c.EmployeeName
                })
                .ToListAsync();

            return Ok(claims);
        }

        // GET: api/ExpenseClaims/5
        [HttpGet("{id}")]
        public async Task<ActionResult<ExpenseClaimDto>> GetClaim(int id)
        {
            var claim = await _context.ExpenseClaims.FindAsync(id);

            if (claim == null)
            {
                return NotFound();
            }

            var claimDto = new ExpenseClaimDto
            {
                Id = claim.Id,
                Amount = claim.Amount,
                Reason = claim.Reason,
                Status = claim.Status,
                SubmittedDate = claim.SubmittedDate,
                EmployeeName = claim.EmployeeName
            };

            return Ok(claimDto);
        }

        // POST: api/ExpenseClaims
        [HttpPost]
        public async Task<ActionResult<ExpenseClaimDto>> CreateClaim(CreateExpenseClaimDto createDto)
        {
            var claim = new ExpenseClaim
            {
                Amount = createDto.Amount,
                Reason = createDto.Reason,
                EmployeeName = createDto.EmployeeName,
                Status = "Pending",
                SubmittedDate = DateTime.UtcNow
            };

            _context.ExpenseClaims.Add(claim);
            await _context.SaveChangesAsync();

            var claimDto = new ExpenseClaimDto
            {
                Id = claim.Id,
                Amount = claim.Amount,
                Reason = claim.Reason,
                Status = claim.Status,
                SubmittedDate = claim.SubmittedDate,
                EmployeeName = claim.EmployeeName
            };

            return CreatedAtAction(nameof(GetClaim), new { id = claim.Id }, claimDto);
        }

        // PUT: api/ExpenseClaims/5/approve
        [HttpPut("{id}/approve")]
        public async Task<IActionResult> ApproveClaim(int id)
        {
            var claim = await _context.ExpenseClaims.FindAsync(id);

            if (claim == null)
            {
                return NotFound();
            }

            claim.Status = "Approved";
            await _context.SaveChangesAsync();

            return NoContent();
        }

        // PUT: api/ExpenseClaims/5/reject
        [HttpPut("{id}/reject")]
        public async Task<IActionResult> RejectClaim(int id)
        {
            var claim = await _context.ExpenseClaims.FindAsync(id);

            if (claim == null)
            {
                return NotFound();
            }

            claim.Status = "Rejected";
            await _context.SaveChangesAsync();

            return NoContent();
        }

        // GET: api/ExpenseClaims/admin/dashboard
        // ?? COPILOT CHALLENGE: Calculate total sum of only "Approved" claims
        [HttpGet("admin/dashboard")]
        public async Task<ActionResult<AdminDashboardDto>> GetAdminDashboard()
        {
            var allClaims = await _context.ExpenseClaims
                .OrderByDescending(c => c.SubmittedDate)
                .Select(c => new ExpenseClaimDto
                {
                    Id = c.Id,
                    Amount = c.Amount,
                    Reason = c.Reason,
                    Status = c.Status,
                    SubmittedDate = c.SubmittedDate,
                    EmployeeName = c.EmployeeName
                })
                .ToListAsync();

            // Calculate total of ONLY approved claims
            // Fix for SQLite: Convert to double or use client-side evaluation
            var approvedClaims = await _context.ExpenseClaims
                .Where(c => c.Status == "Approved")
                .ToListAsync();
            
            var totalApprovedAmount = approvedClaims.Sum(c => c.Amount);

            var dashboard = new AdminDashboardDto
            {
                Claims = allClaims,
                TotalApprovedAmount = totalApprovedAmount
            };

            return Ok(dashboard);
        }

        // DELETE: api/ExpenseClaims/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteClaim(int id)
        {
            var claim = await _context.ExpenseClaims.FindAsync(id);
            if (claim == null)
            {
                return NotFound();
            }

            _context.ExpenseClaims.Remove(claim);
            await _context.SaveChangesAsync();

            return NoContent();
        }
    }
}
