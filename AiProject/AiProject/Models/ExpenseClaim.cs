namespace AiProject.Models
{
    public class ExpenseClaim
    {
        public int Id { get; set; }
        public decimal Amount { get; set; }
        public string Reason { get; set; } = string.Empty;
        public string Status { get; set; } = "Pending"; // Pending, Approved, Rejected
        public DateTime SubmittedDate { get; set; } = DateTime.UtcNow;
        public string EmployeeName { get; set; } = string.Empty;
    }
}
