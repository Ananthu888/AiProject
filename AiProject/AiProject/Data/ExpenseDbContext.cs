using Microsoft.EntityFrameworkCore;
using AiProject.Models;

namespace AiProject.Data
{
    public class ExpenseDbContext : DbContext
    {
        public ExpenseDbContext(DbContextOptions<ExpenseDbContext> options) : base(options)
        {
        }

        public DbSet<ExpenseClaim> ExpenseClaims { get; set; }
        public DbSet<User> Users { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // Seed some initial data
            modelBuilder.Entity<ExpenseClaim>().HasData(
                new ExpenseClaim 
                { 
                    Id = 1, 
                    Amount = 50.00m, 
                    Reason = "Client lunch at restaurant", 
                    Status = "Pending",
                    EmployeeName = "John Doe",
                    SubmittedDate = DateTime.UtcNow.AddDays(-2)
                },
                new ExpenseClaim 
                { 
                    Id = 2, 
                    Amount = 25.50m, 
                    Reason = "Taxi to client meeting", 
                    Status = "Approved",
                    EmployeeName = "Jane Smith",
                    SubmittedDate = DateTime.UtcNow.AddDays(-5)
                },
                new ExpenseClaim 
                { 
                    Id = 3, 
                    Amount = 75.00m, 
                    Reason = "Business dinner", 
                    Status = "Approved",
                    EmployeeName = "Bob Johnson",
                    SubmittedDate = DateTime.UtcNow.AddDays(-3)
                }
            );

            // Seed default admin and employee users
            modelBuilder.Entity<User>().HasData(
                new User
                {
                    Id = 1,
                    Username = "admin",
                    Email = "admin@example.com",
                    // Password: "Admin@123" (hashed)
                    PasswordHash = BCrypt.Net.BCrypt.HashPassword("Admin@123"),
                    Role = UserRole.Admin,
                    CreatedAt = DateTime.UtcNow
                },
                new User
                {
                    Id = 2,
                    Username = "employee",
                    Email = "employee@example.com",
                    // Password: "Employee@123" (hashed)
                    PasswordHash = BCrypt.Net.BCrypt.HashPassword("Employee@123"),
                    Role = UserRole.Employee,
                    CreatedAt = DateTime.UtcNow
                }
            );
        }
    }
}
