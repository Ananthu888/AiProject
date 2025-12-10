import { Routes } from '@angular/router';
import { EmployeeClaimFormComponent } from './components/employee-claim-form/employee-claim-form.component';
import { AdminDashboardComponent } from './components/admin-dashboard/admin-dashboard.component';
import { LoginComponent } from './components/login/login.component';
import { RegisterComponent } from './components/register/register.component';

export const routes: Routes = [
  { path: '', redirectTo: '/login', pathMatch: 'full' },
  { path: 'login', component: LoginComponent },
  { path: 'register', component: RegisterComponent },
  { path: 'employee', component: EmployeeClaimFormComponent },
  { path: 'admin', component: AdminDashboardComponent }
];
