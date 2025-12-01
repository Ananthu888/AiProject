namespace AiProject.DTOs
{
    public class CreateExpenseClaimDto
    {
        public decimal Amount { get; set; }
        public string Reason { get; set; } = string.Empty;
        public string EmployeeName { get; set; } = string.Empty;
    }

    public class UpdateClaimStatusDto
    {
        public string Status { get; set; } = string.Empty; // Approved, Rejected
    }

    public class AdminDashboardDto
    {
        public List<ExpenseClaimDto> Claims { get; set; } = new();
        public decimal TotalApprovedAmount { get; set; }
    }

    public class ExpenseClaimDto
    {
        public int Id { get; set; }
        public decimal Amount { get; set; }
        public string Reason { get; set; } = string.Empty;
        public string Status { get; set; } = string.Empty;
        public DateTime SubmittedDate { get; set; }
        public string EmployeeName { get; set; } = string.Empty;
    }
}
