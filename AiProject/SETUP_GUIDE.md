# Expense Claim Portal - Complete Setup Guide

## ?? BACKEND (.NET 8 + SQLite) - ? COMPLETE!

Your backend is ready at: `C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\AiProject\AiProject`

### Backend Features:
- ? SQLite database (auto-creates `expense.db` on first run)
- ? REST API with Swagger documentation
- ? CORS enabled for Angular
- ? **Copilot Challenge**: Total sum of approved claims in Admin Dashboard

### Backend API Endpoints:
```
GET    /api/ExpenseClaims              - Get all claims
GET    /api/ExpenseClaims/{id}         - Get claim by ID
POST   /api/ExpenseClaims              - Submit new claim
PUT    /api/ExpenseClaims/{id}/approve - Approve claim
PUT    /api/ExpenseClaims/{id}/reject  - Reject claim
GET    /api/ExpenseClaims/admin/dashboard - Get dashboard with total approved amount
DELETE /api/ExpenseClaims/{id}         - Delete claim
```

---

## ?? FRONTEND SETUP (Angular)

### Step 2.1: Install Node.js and Angular CLI

1. **Install Node.js** (if not already installed):
   - Download from: https://nodejs.org/
   - Choose LTS version (Long Term Support)
   - Run installer and follow prompts

2. **Verify Node.js installation**:
   ```powershell
   node --version
   npm --version
   ```

3. **Install Angular CLI globally**:
   ```powershell
   npm install -g @angular/cli
   ```

4. **Verify Angular installation**:
   ```powershell
   ng version
   ```

### Step 2.2: Create Angular Project

1. **Navigate to parent directory**:
   ```powershell
   cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal
   ```

2. **Create Angular app**:
   ```powershell
   ng new expense-claim-frontend --routing --style=css
   ```
   - When prompted:
     - "Would you like to add Angular routing?" ? **Yes**
     - "Which stylesheet format would you like to use?" ? **CSS**

3. **Navigate to Angular project**:
   ```powershell
   cd expense-claim-frontend
   ```

### Step 2.3: Install Required Packages

```powershell
npm install @angular/common @angular/forms
npm install --save-dev @types/node
```

### Step 2.4: Generate Angular Components

```powershell
ng generate component components/employee-claim-form
ng generate component components/admin-dashboard
ng generate service services/expense-claim
```

### Step 2.5: Create the Service

**File: `src/app/services/expense-claim.service.ts`**

```typescript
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
```

### Step 2.6: Employee Claim Form Component

**File: `src/app/components/employee-claim-form/employee-claim-form.component.ts`**

```typescript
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
```

**File: `src/app/components/employee-claim-form/employee-claim-form.component.html`**

```html
<div class="claim-form-container">
  <h2>Submit Expense Claim</h2>
  
  <div *ngIf="successMessage" class="alert alert-success">
    {{ successMessage }}
  </div>
  
  <div *ngIf="errorMessage" class="alert alert-error">
    {{ errorMessage }}
  </div>

  <form (ngSubmit)="submitClaim()">
    <div class="form-group">
      <label for="employeeName">Employee Name:</label>
      <input 
        type="text" 
        id="employeeName" 
        [(ngModel)]="claim.employeeName" 
        name="employeeName" 
        required
        placeholder="Enter your name">
    </div>

    <div class="form-group">
      <label for="amount">Amount ($):</label>
      <input 
        type="number" 
        id="amount" 
        [(ngModel)]="claim.amount" 
        name="amount" 
        required
        min="0.01"
        step="0.01"
        placeholder="0.00">
    </div>

    <div class="form-group">
      <label for="reason">Reason:</label>
      <textarea 
        id="reason" 
        [(ngModel)]="claim.reason" 
        name="reason" 
        required
        rows="4"
        placeholder="Describe the expense (e.g., Client lunch, Taxi fare)"></textarea>
    </div>

    <button type="submit" class="btn-submit">Submit Claim</button>
  </form>
</div>
```

**File: `src/app/components/employee-claim-form/employee-claim-form.component.css`**

```css
.claim-form-container {
  max-width: 600px;
  margin: 2rem auto;
  padding: 2rem;
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

h2 {
  color: #333;
  margin-bottom: 1.5rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  color: #555;
  font-weight: 500;
}

input, textarea {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

input:focus, textarea:focus {
  outline: none;
  border-color: #4CAF50;
}

.btn-submit {
  width: 100%;
  padding: 1rem;
  background: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background 0.3s;
}

.btn-submit:hover {
  background: #45a049;
}

.alert {
  padding: 1rem;
  border-radius: 4px;
  margin-bottom: 1rem;
}

.alert-success {
  background: #d4edda;
  color: #155724;
  border: 1px solid #c3e6cb;
}

.alert-error {
  background: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}
```

### Step 2.7: Admin Dashboard Component

**File: `src/app/components/admin-dashboard/admin-dashboard.component.ts`**

```typescript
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
```

**File: `src/app/components/admin-dashboard/admin-dashboard.component.html`**

```html
<div class="dashboard-container">
  <h2>Admin Dashboard</h2>
  
  <!-- Total Approved Amount Display - COPILOT CHALLENGE -->
  <div class="total-approved">
    <h3>?? Total Approved Amount: ${{ dashboard.totalApprovedAmount.toFixed(2) }}</h3>
  </div>

  <div class="claims-table">
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Employee</th>
          <th>Amount</th>
          <th>Reason</th>
          <th>Status</th>
          <th>Date</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <tr *ngFor="let claim of dashboard.claims">
          <td>{{ claim.id }}</td>
          <td>{{ claim.employeeName }}</td>
          <td>${{ claim.amount.toFixed(2) }}</td>
          <td>{{ claim.reason }}</td>
          <td>
            <span class="status-badge" [ngClass]="getStatusClass(claim.status!)">
              {{ claim.status }}
            </span>
          </td>
          <td>{{ claim.submittedDate | date:'short' }}</td>
          <td class="action-buttons">
            <button 
              *ngIf="claim.status === 'Pending'" 
              (click)="approveClaim(claim.id)" 
              class="btn-approve">
              ? Approve
            </button>
            <button 
              *ngIf="claim.status === 'Pending'" 
              (click)="rejectClaim(claim.id)" 
              class="btn-reject">
              ? Reject
            </button>
            <span *ngIf="claim.status !== 'Pending'" class="status-label">
              {{ claim.status }}
            </span>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
```

**File: `src/app/components/admin-dashboard/admin-dashboard.component.css`**

```css
.dashboard-container {
  max-width: 1200px;
  margin: 2rem auto;
  padding: 2rem;
}

h2 {
  color: #333;
  margin-bottom: 1.5rem;
}

.total-approved {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 2rem;
  border-radius: 10px;
  margin-bottom: 2rem;
  box-shadow: 0 4px 15px rgba(0,0,0,0.2);
}

.total-approved h3 {
  margin: 0;
  font-size: 1.8rem;
  text-align: center;
}

.claims-table {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

table {
  width: 100%;
  border-collapse: collapse;
}

thead {
  background: #f8f9fa;
}

th, td {
  padding: 1rem;
  text-align: left;
  border-bottom: 1px solid #dee2e6;
}

th {
  font-weight: 600;
  color: #495057;
}

.status-badge {
  padding: 0.25rem 0.75rem;
  border-radius: 20px;
  font-size: 0.875rem;
  font-weight: 500;
}

.status-badge.pending {
  background: #fff3cd;
  color: #856404;
}

.status-badge.approved {
  background: #d4edda;
  color: #155724;
}

.status-badge.rejected {
  background: #f8d7da;
  color: #721c24;
}

.action-buttons {
  display: flex;
  gap: 0.5rem;
}

.btn-approve, .btn-reject {
  padding: 0.5rem 1rem;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 0.875rem;
  transition: all 0.3s;
}

.btn-approve {
  background: #28a745;
  color: white;
}

.btn-approve:hover {
  background: #218838;
}

.btn-reject {
  background: #dc3545;
  color: white;
}

.btn-reject:hover {
  background: #c82333;
}

.status-label {
  color: #6c757d;
  font-style: italic;
}
```

### Step 2.8: Update App Component

**File: `src/app/app.component.ts`**

```typescript
import { Component } from '@angular/core';
import { RouterOutlet, RouterLink, RouterLinkActive } from '@angular/router';
import { CommonModule } from '@angular/common';
import { HttpClientModule } from '@angular/common/http';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet, RouterLink, RouterLinkActive, HttpClientModule],
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'Expense Claim Portal';
}
```

**File: `src/app/app.component.html`**

```html
<div class="app-container">
  <header>
    <h1>?? {{ title }}</h1>
    <nav>
      <a routerLink="/employee" routerLinkActive="active">Submit Claim</a>
      <a routerLink="/admin" routerLinkActive="active">Admin Dashboard</a>
    </nav>
  </header>

  <main>
    <router-outlet></router-outlet>
  </main>

  <footer>
    <p>Expense Claim Portal © 2025 | Built with Angular & .NET 8</p>
  </footer>
</div>
```

**File: `src/app/app.component.css`**

```css
.app-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  background: #f5f7fa;
}

header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1.5rem 2rem;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

header h1 {
  margin: 0 0 1rem 0;
  font-size: 2rem;
}

nav {
  display: flex;
  gap: 1rem;
}

nav a {
  color: white;
  text-decoration: none;
  padding: 0.5rem 1rem;
  border-radius: 4px;
  transition: background 0.3s;
}

nav a:hover {
  background: rgba(255,255,255,0.2);
}

nav a.active {
  background: rgba(255,255,255,0.3);
  font-weight: 600;
}

main {
  flex: 1;
  padding: 2rem;
}

footer {
  background: #343a40;
  color: white;
  text-align: center;
  padding: 1rem;
}

footer p {
  margin: 0;
}
```

### Step 2.9: Configure Routes

**File: `src/app/app.routes.ts`**

```typescript
import { Routes } from '@angular/router';
import { EmployeeClaimFormComponent } from './components/employee-claim-form/employee-claim-form.component';
import { AdminDashboardComponent } from './components/admin-dashboard/admin-dashboard.component';

export const routes: Routes = [
  { path: '', redirectTo: '/employee', pathMatch: 'full' },
  { path: 'employee', component: EmployeeClaimFormComponent },
  { path: 'admin', component: AdminDashboardComponent }
];
```

### Step 2.10: Update App Config

**File: `src/app/app.config.ts`**

```typescript
import { ApplicationConfig } from '@angular/core';
import { provideRouter } from '@angular/router';
import { provideHttpClient } from '@angular/common/http';
import { routes } from './app.routes';

export const appConfig: ApplicationConfig = {
  providers: [
    provideRouter(routes),
    provideHttpClient()
  ]
};
```

---

## ?? RUNNING THE APPLICATION

### Terminal 1: Run Backend (.NET)
```powershell
cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\AiProject\AiProject
dotnet run --urls="http://localhost:5000"
```

### Terminal 2: Run Frontend (Angular)
```powershell
cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\expense-claim-frontend
ng serve
```

### Access the Application:
- **Frontend**: http://localhost:4200
- **Backend API**: http://localhost:5000/swagger

---

## ?? TESTING CHECKLIST

1. ? Open http://localhost:4200
2. ? Submit a new claim from "Submit Claim" page
3. ? Go to "Admin Dashboard"
4. ? See the **Total Approved Amount** displayed (Copilot Challenge!)
5. ? Click "Approve" on a pending claim
6. ? Watch the total update automatically

---

## ?? COPILOT CHALLENGE - COMPLETED! ?

The Admin Dashboard shows the **Total Approved Amount** calculated by:
```csharp
var totalApprovedAmount = await _context.ExpenseClaims
    .Where(c => c.Status == "Approved")
    .SumAsync(c => c.Amount);
```

This calculates ONLY the sum of claims with "Approved" status!

---

## ?? PROJECT STRUCTURE

```
ExpenseClaimPortal/
??? server/
?   ??? AiProject/
?       ??? AiProject/
?           ??? Controllers/
?           ?   ??? ExpenseClaimsController.cs
?           ??? Data/
?           ?   ??? ExpenseDbContext.cs
?           ??? DTOs/
?           ?   ??? ExpenseClaimDtos.cs
?           ??? Models/
?           ?   ??? ExpenseClaim.cs
?           ??? Program.cs
?           ??? appsettings.json
?           ??? expense.db (auto-created)
??? expense-claim-frontend/
    ??? src/
        ??? app/
            ??? components/
            ?   ??? employee-claim-form/
            ?   ??? admin-dashboard/
            ??? services/
            ?   ??? expense-claim.service.ts
            ??? app.component.ts
            ??? app.routes.ts
```

---

## ??? TROUBLESHOOTING

### Backend won't start:
```powershell
dotnet clean
dotnet build
dotnet run
```

### Frontend errors:
```powershell
npm install
ng serve
```

### CORS errors:
- Make sure backend is running on port 5000
- Make sure frontend is running on port 4200

---

## ?? YOU'RE DONE!

Your Expense Claim Portal is now fully functional with:
- ? Employee claim submission
- ? Admin approval/rejection workflow
- ? Real-time dashboard
- ? **Total approved claims calculation**
- ? SQLite database
- ? Angular + .NET 8 integration
