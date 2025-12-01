import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ExpenseClaim {
  id?: number;
  amount: number;
  reason: string;
  status?: string;
  submittedDate?: Date;
  employeeName: string;
}

export interface AdminDashboard {
  claims: ExpenseClaim[];
  totalApprovedAmount: number;
}

@Injectable({
  providedIn: 'root'
})
export class ExpenseClaimService {
  private apiUrl = 'http://localhost:5000/api/ExpenseClaims';

  constructor(private http: HttpClient) { }

  getAllClaims(): Observable<ExpenseClaim[]> {
    return this.http.get<ExpenseClaim[]>(this.apiUrl);
  }

  getClaim(id: number): Observable<ExpenseClaim> {
    return this.http.get<ExpenseClaim>(`${this.apiUrl}/${id}`);
  }

  createClaim(claim: ExpenseClaim): Observable<ExpenseClaim> {
    return this.http.post<ExpenseClaim>(this.apiUrl, claim);
  }

  approveClaim(id: number): Observable<void> {
    return this.http.put<void>(`${this.apiUrl}/${id}/approve`, {});
  }

  rejectClaim(id: number): Observable<void> {
    return this.http.put<void>(`${this.apiUrl}/${id}/reject`, {});
  }

  getAdminDashboard(): Observable<AdminDashboard> {
    return this.http.get<AdminDashboard>(`${this.apiUrl}/admin/dashboard`);
  }

  deleteClaim(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`);
  }
}
