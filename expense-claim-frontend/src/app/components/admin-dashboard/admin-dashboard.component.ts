import { Component, OnInit } from '@angular/core';
import { ExpenseClaimService, AdminDashboard } from '../../services/expense-claim.service';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-admin-dashboard',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './admin-dashboard.component.html',
  styleUrls: ['./admin-dashboard.component.css']
})
export class AdminDashboardComponent implements OnInit {
  dashboard: AdminDashboard = {
    claims: [],
    totalApprovedAmount: 0
  };

  constructor(private claimService: ExpenseClaimService) {}

  ngOnInit() {
    this.loadDashboard();
  }

  loadDashboard() {
    this.claimService.getAdminDashboard().subscribe({
      next: (data) => {
        this.dashboard = data;
      },
      error: (error) => {
        console.error('Error loading dashboard:', error);
      }
    });
  }

  approveClaim(id: number | undefined) {
    if (!id) return;
    
    this.claimService.approveClaim(id).subscribe({
      next: () => {
        this.loadDashboard();
      },
      error: (error) => {
        console.error('Error approving claim:', error);
      }
    });
  }

  rejectClaim(id: number | undefined) {
    if (!id) return;
    
    this.claimService.rejectClaim(id).subscribe({
      next: () => {
        this.loadDashboard();
      },
      error: (error) => {
        console.error('Error rejecting claim:', error);
      }
    });
  }

  getStatusClass(status: string): string {
    return status.toLowerCase();
  }
}
