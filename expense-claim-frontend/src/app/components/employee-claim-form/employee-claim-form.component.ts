import { Component } from '@angular/core';
import { ExpenseClaimService, ExpenseClaim } from '../../services/expense-claim.service';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-employee-claim-form',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './employee-claim-form.component.html',
  styleUrls: ['./employee-claim-form.component.css']
})
export class EmployeeClaimFormComponent {
  claim: ExpenseClaim = {
    amount: 0,
    reason: '',
    employeeName: ''
  };
  
  successMessage = '';
  errorMessage = '';

  constructor(private claimService: ExpenseClaimService) {}

  submitClaim() {
    if (this.claim.amount <= 0 || !this.claim.reason || !this.claim.employeeName) {
      this.errorMessage = 'Please fill in all fields with valid data.';
      return;
    }

    this.claimService.createClaim(this.claim).subscribe({
      next: (response) => {
        this.successMessage = 'Claim submitted successfully!';
        this.errorMessage = '';
        // Reset form
        this.claim = { amount: 0, reason: '', employeeName: '' };
        setTimeout(() => this.successMessage = '', 3000);
      },
      error: (error) => {
        this.errorMessage = 'Failed to submit claim. Please try again.';
        this.successMessage = '';
      }
    });
  }
}
