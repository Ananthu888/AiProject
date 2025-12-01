import { Routes } from '@angular/router';
import { EmployeeClaimFormComponent } from './components/employee-claim-form/employee-claim-form.component';
import { AdminDashboardComponent } from './components/admin-dashboard/admin-dashboard.component';

export const routes: Routes = [
  { path: '', redirectTo: '/employee', pathMatch: 'full' },
  { path: 'employee', component: EmployeeClaimFormComponent },
  { path: 'admin', component: AdminDashboardComponent }
];
