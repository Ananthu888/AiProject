# ?? Expense Claim Portal

A full-stack web application for managing employee expense claims with admin approval workflow.

## ?? Project Overview

**Scenario**: Employees submit expense claims (e.g., client lunch, taxi) and managers approve reimbursements.

**Workflow**:
- **Employee**: Submits claim with amount, reason, and name
- **Admin**: Views all claims, approves/rejects, sees total approved amount

## ?? Copilot Challenge - COMPLETED! ?

The admin dashboard calculates and displays the **total sum of ONLY approved claims** using:
```csharp
var totalApprovedAmount = await _context.ExpenseClaims
    .Where(c => c.Status == "Approved")
    .SumAsync(c => c.Amount);
```

## ??? Technology Stack

### Backend
- **.NET 8** - Web API
- **Entity Framework Core** - ORM
- **SQLite** - Database (no separate installation needed!)
- **Swagger** - API documentation

### Frontend
- **Angular** - SPA Framework
- **TypeScript** - Programming language
- **CSS** - Styling

## ?? Project Structure

```
ExpenseClaimPortal/
??? server/
?   ??? AiProject/
?       ??? AiProject/               # .NET 8 Web API
?           ??? Controllers/         # API endpoints
?           ??? Data/                # Database context
?           ??? DTOs/                # Data transfer objects
?           ??? Models/              # Database models
?           ??? Program.cs           # App configuration
?           ??? expense.db           # SQLite database (auto-created)
?
??? expense-claim-frontend/          # Angular application (to be created)
?   ??? src/
?       ??? app/
?           ??? components/          # UI components
?           ??? services/            # HTTP services
?           ??? app.routes.ts        # Routing configuration
?
??? SETUP_GUIDE.md                   # Detailed setup instructions
??? START_HERE.ps1                   # Quick start script
??? README.md                        # This file
```

## ?? Quick Start

### Prerequisites Check
- ? .NET 8 SDK (you have this!)
- ? Node.js (need to install)
- ? Angular CLI (will auto-install)

### Option 1: Automated Setup (Recommended)

1. **Open PowerShell** in this directory
2. Run the quick start script:
   ```powershell
   .\START_HERE.ps1
   ```
3. Follow the on-screen instructions

### Option 2: Manual Setup

#### Step 1: Install Node.js
1. Download from https://nodejs.org/ (LTS version)
2. Run installer with default settings
3. Verify installation:
   ```powershell
   node --version
   npm --version
   ```

#### Step 2: Install Angular CLI
```powershell
npm install -g @angular/cli
```

#### Step 3: Start Backend
```powershell
cd AiProject
dotnet run --urls="http://localhost:5000"
```

Backend will be available at:
- API: http://localhost:5000
- Swagger: http://localhost:5000/swagger

#### Step 4: Create Angular Frontend
Open a new terminal:
```powershell
cd ..
ng new expense-claim-frontend --routing --style=css
```

#### Step 5: Complete Frontend Setup
Follow the detailed instructions in `SETUP_GUIDE.md`

## ?? API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/ExpenseClaims` | Get all claims |
| GET | `/api/ExpenseClaims/{id}` | Get claim by ID |
| POST | `/api/ExpenseClaims` | Submit new claim |
| PUT | `/api/ExpenseClaims/{id}/approve` | Approve claim |
| PUT | `/api/ExpenseClaims/{id}/reject` | Reject claim |
| GET | `/api/ExpenseClaims/admin/dashboard` | Get dashboard with total |
| DELETE | `/api/ExpenseClaims/{id}` | Delete claim |

## ?? Features

### Employee View
- ? Submit expense claims
- ? Input amount, reason, and name
- ? Real-time form validation
- ? Success/error notifications

### Admin Dashboard
- ? View all submitted claims
- ? Approve/reject pending claims
- ? See claim status (Pending/Approved/Rejected)
- ? **Calculate total of approved claims** ??
- ? Color-coded status badges
- ? Real-time updates

## ?? Testing the Application

### 1. Test Backend API (using Swagger)
1. Navigate to http://localhost:5000/swagger
2. Try the endpoints:
   - POST `/api/ExpenseClaims` - Create a test claim
   - GET `/api/ExpenseClaims/admin/dashboard` - See total approved

### 2. Test Frontend (Full Flow)
1. Open http://localhost:4200
2. Go to "Submit Claim" page
3. Fill in form and submit
4. Go to "Admin Dashboard"
5. See the new claim listed
6. Click "Approve"
7. Watch the **Total Approved Amount** update! ??

## ?? Database

**SQLite Database** (`expense.db`)
- Automatically created on first run
- Located in: `AiProject/expense.db`
- Pre-seeded with sample data

**Schema**:
```sql
ExpenseClaims
??? Id (Primary Key)
??? Amount (decimal)
??? Reason (string)
??? Status (string)
??? SubmittedDate (datetime)
??? EmployeeName (string)
```

## ?? Development Tools

### Recommended: Visual Studio Code
- Better Angular support
- Integrated terminal
- Extensions:
  - C# Dev Kit
  - Angular Language Service
  - ESLint
  - Prettier

### Alternative: Visual Studio 2022
- Better .NET debugging
- Built-in SQL tools

## ?? Troubleshooting

### Backend won't start
```powershell
cd AiProject
dotnet clean
dotnet build
dotnet run
```

### Frontend errors
```powershell
cd expense-claim-frontend
npm install
ng serve
```

### CORS errors
- Ensure backend runs on `http://localhost:5000`
- Ensure frontend runs on `http://localhost:4200`
- Check `Program.cs` CORS configuration

### Database issues
- Delete `expense.db` file
- Restart backend (will recreate with seed data)

## ?? Learning Resources

- [.NET 8 Documentation](https://docs.microsoft.com/dotnet/)
- [Angular Documentation](https://angular.io/docs)
- [Entity Framework Core](https://docs.microsoft.com/ef/core/)
- [SQLite Documentation](https://www.sqlite.org/docs.html)

## ?? Next Steps / Enhancements

### Security
- [ ] Add authentication (JWT)
- [ ] Role-based authorization
- [ ] Input validation

### Features
- [ ] Receipt upload functionality
- [ ] Email notifications
- [ ] Export to PDF/Excel
- [ ] Claim comments/notes
- [ ] Claim history tracking

### DevOps
- [ ] Docker containerization
- [ ] CI/CD pipeline
- [ ] Unit tests
- [ ] Integration tests

## ?? Notes

- **SQLite** is embedded - no separate installation needed
- Database file is created automatically on first run
- Sample data is pre-seeded for testing
- Backend includes **Swagger UI** for API testing
- Frontend uses **standalone components** (Angular 17+ style)

## ? Project Checklist

- [x] .NET 8 Web API setup
- [x] SQLite database integration
- [x] Entity Framework Core configured
- [x] REST API endpoints created
- [x] CORS enabled for Angular
- [x] **Copilot Challenge**: Calculate approved claims total
- [ ] Install Node.js
- [ ] Install Angular CLI
- [ ] Create Angular project
- [ ] Build frontend components
- [ ] Connect frontend to backend
- [ ] Test complete workflow

## ?? Tips

1. **Run both servers** (backend on 5000, frontend on 4200)
2. **Use Swagger** to test API before building frontend
3. **Check browser console** for errors
4. **Use VS Code** for easier full-stack development
5. **Read SETUP_GUIDE.md** for detailed instructions

## ?? Support

If you encounter issues:
1. Check the troubleshooting section
2. Review `SETUP_GUIDE.md` for detailed steps
3. Verify all prerequisites are installed
4. Check terminal output for errors

## ?? License

This is an educational project for learning full-stack development.

---

**Built with ?? using .NET 8, Angular, and SQLite**

?? **Happy Coding!** ??
