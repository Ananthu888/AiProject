# ? SETUP CHECKLIST

Use this checklist to track your progress!

## ?? Phase 1: Prerequisites

- [ ] **Install Node.js**
  - Download from: https://nodejs.org/
  - Choose LTS version
  - Verify: `node --version` and `npm --version`

- [ ] **Install Angular CLI**
  ```powershell
  npm install -g @angular/cli
  ```
  - Verify: `ng version`

## ?? Phase 2: Backend (Already Done! ?)

- [x] .NET 8 Web API project created
- [x] SQLite packages installed
- [x] Models created (ExpenseClaim)
- [x] Database context created (ExpenseDbContext)
- [x] DTOs created (ExpenseClaimDtos)
- [x] Controller created (ExpenseClaimsController)
- [x] Program.cs configured (CORS + EF Core)
- [x] appsettings.json updated
- [x] **Copilot Challenge implemented**: Total approved claims calculation
- [x] Project builds successfully

## ?? Phase 3: Frontend Setup

- [ ] **Create Angular project**
  ```powershell
  ng new expense-claim-frontend --routing --style=css
  ```

- [ ] **Navigate to project**
  ```powershell
  cd expense-claim-frontend
  ```

- [ ] **Generate components and service**
  ```powershell
  ng generate component components/employee-claim-form
  ng generate component components/admin-dashboard
  ng generate service services/expense-claim
  ```

- [ ] **Copy code from SETUP_GUIDE.md**:
  - [ ] expense-claim.service.ts
  - [ ] employee-claim-form.component.ts
  - [ ] employee-claim-form.component.html
  - [ ] employee-claim-form.component.css
  - [ ] admin-dashboard.component.ts
  - [ ] admin-dashboard.component.html
  - [ ] admin-dashboard.component.css
  - [ ] app.component.ts
  - [ ] app.component.html
  - [ ] app.component.css
  - [ ] app.routes.ts
  - [ ] app.config.ts

## ?? Phase 4: Running the Application

### Terminal 1: Backend
- [ ] Open Terminal/PowerShell
- [ ] Navigate to backend:
  ```powershell
  cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\AiProject\AiProject
  ```
- [ ] Run backend:
  ```powershell
  dotnet run --urls="http://localhost:5000"
  ```
- [ ] Verify Swagger: http://localhost:5000/swagger

### Terminal 2: Frontend
- [ ] Open new Terminal/PowerShell
- [ ] Navigate to frontend:
  ```powershell
  cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\expense-claim-frontend
  ```
- [ ] Run frontend:
  ```powershell
  ng serve
  ```
- [ ] Verify app: http://localhost:4200

## ?? Phase 5: Testing

### Backend API Testing (Swagger)
- [ ] Open http://localhost:5000/swagger
- [ ] Test GET /api/ExpenseClaims
- [ ] Test POST /api/ExpenseClaims (create a claim)
- [ ] Test GET /api/ExpenseClaims/admin/dashboard
- [ ] Verify total approved amount is calculated

### Frontend Testing
- [ ] Open http://localhost:4200
- [ ] Navigate to "Submit Claim"
- [ ] Fill out form:
  - [ ] Employee Name: "Test User"
  - [ ] Amount: 100.00
  - [ ] Reason: "Test expense"
- [ ] Click "Submit Claim"
- [ ] Verify success message appears

### Admin Dashboard Testing
- [ ] Navigate to "Admin Dashboard"
- [ ] Verify claims list appears
- [ ] Verify **Total Approved Amount** is displayed at top
- [ ] Click "Approve" on a pending claim
- [ ] Verify status changes to "Approved"
- [ ] Verify total approved amount updates
- [ ] Test "Reject" button
- [ ] Verify status changes to "Rejected"
- [ ] Verify total approved amount doesn't include rejected claims

## ?? Success Criteria

? **Backend Running**: Swagger UI accessible at http://localhost:5000/swagger
? **Frontend Running**: Angular app accessible at http://localhost:4200
? **Database Working**: SQLite database created and seeded
? **CORS Working**: No CORS errors in browser console
? **Submit Works**: Can submit new expense claims
? **Admin Dashboard**: Can view all claims
? **Approve/Reject**: Status updates work
? **Total Calculation**: Total approved amount displays correctly
? **Copilot Challenge**: Only approved claims are included in total

## ?? Common Issues

### Issue: "dotnet command not found"
**Solution**: Install .NET 8 SDK from https://dotnet.microsoft.com/download

### Issue: "ng command not found"
**Solution**: 
```powershell
npm install -g @angular/cli
```

### Issue: Port already in use
**Solution**:
- Backend: Use different port `dotnet run --urls="http://localhost:5001"`
- Frontend: `ng serve --port 4201`

### Issue: CORS errors
**Solution**: 
- Make sure backend is running on port 5000
- Make sure frontend is running on port 4200
- Check browser console for exact error

### Issue: Database not created
**Solution**:
- Delete expense.db if it exists
- Restart backend
- Check for errors in terminal

## ?? Project Status Dashboard

### Backend Status: ? COMPLETE
- API Endpoints: ? Working
- Database: ? Configured
- CORS: ? Enabled
- Swagger: ? Available
- Copilot Challenge: ? Implemented

### Frontend Status: ? PENDING
- Project Created: ? To do
- Components: ? To do
- Services: ? To do
- Routing: ? To do
- Styling: ? To do

### Integration Status: ? PENDING
- Backend ? Frontend: ? To test
- CORS: ? To verify
- Data Flow: ? To test

## ?? Next Session Checklist

Before ending your session:
- [ ] Stop backend server (Ctrl+C)
- [ ] Stop frontend server (Ctrl+C)
- [ ] Commit changes to git (optional)
- [ ] Document any issues encountered

To resume work:
1. Open two terminals
2. Start backend: `cd AiProject && dotnet run --urls="http://localhost:5000"`
3. Start frontend: `cd expense-claim-frontend && ng serve`

## ?? Quick Reference

### Backend Commands
```powershell
# Navigate to backend
cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\server\AiProject\AiProject

# Run backend
dotnet run --urls="http://localhost:5000"

# Build backend
dotnet build

# Clean backend
dotnet clean
```

### Frontend Commands
```powershell
# Navigate to frontend
cd C:\Users\LENOVO\Documents\GitHub\ExpenseClaimPortal\expense-claim-frontend

# Install dependencies
npm install

# Run frontend
ng serve

# Build frontend
ng build
```

### Useful URLs
- Frontend: http://localhost:4200
- Backend Swagger: http://localhost:5000/swagger
- Backend API: http://localhost:5000/api/ExpenseClaims

---

## ?? Final Steps

Once everything is checked off:

1. Take a screenshot of the working application
2. Test all features thoroughly
3. Celebrate your success! ??

**You've built a complete full-stack application!** ??

Good luck with your project! ??
