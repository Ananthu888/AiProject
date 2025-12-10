# Expense Claim Portal - Login & Registration System

## ?? Features Implemented

? **Backend (ASP.NET Core 8)**
- User model with UserRole enum (Admin, Employee)
- JWT Authentication
- BCrypt password hashing
- Register and Login endpoints
- Seeded admin and employee users

? **Frontend (Angular)**
- Login page
- Registration page
- Auth service for authentication
- Route guards
- Role-based navigation
- Logout functionality

## ?? How to Run

### Backend

1. Navigate to the backend project:
```bash
cd C:\Users\LENOVO\Documents\DotnetAi\AiProject\AiProject\AiProject
```

2. Run the backend:
```bash
dotnet run
```

The API will be available at: `http://localhost:5000`

### Frontend

1. Navigate to the frontend project:
```bash
cd C:\Users\LENOVO\Documents\DotnetAi\AiProject\expense-claim-frontend
```

2. Install dependencies (if not already done):
```bash
npm install
```

3. Run the frontend:
```bash
ng serve
```

The app will be available at: `http://localhost:4200`

## ?? Demo Credentials

The system comes with two pre-seeded users:

**Admin User:**
- Username: `admin`
- Password: `Admin@123`

**Employee User:**
- Username: `employee`
- Password: `Employee@123`

## ?? User Flow

1. **First Visit** ? User lands on Login page
2. **No Account?** ? Click "Create Account" to register
3. **Registration** ? Choose role (Admin or Employee)
4. **Login** ? Enter credentials
5. **Redirect** ? 
   - Admin users ? Admin Dashboard
   - Employee users ? Submit Claim page
6. **Navigation** ? Header shows username, role badge, and logout button
7. **Logout** ? Returns to login page

## ?? Features

### Login Page
- Username and password fields
- Form validation
- Error messages
- Success messages
- Link to registration page
- Demo credentials display
- Beautiful gradient design

### Registration Page
- Username, email, password fields
- Role selection (Admin/Employee)
- Password confirmation
- Email validation
- Password strength validation
- Error messages
- Success messages
- Link to login page

### Authentication Service
- JWT token management
- Local storage for persistence
- Auto-login on page refresh
- Role-based helpers (isAdmin, isEmployee)
- User state management with BehaviorSubject

### Protected Routes
- Automatic redirect to login if not authenticated
- Role-based navigation in header
- Logout functionality

## ?? Security Features

- ? Password hashing with BCrypt
- ? JWT token authentication
- ? Token expiration (7 days)
- ? Secure password validation
- ? Email format validation
- ? Username uniqueness check
- ? Email uniqueness check

## ?? New Files Created

### Backend
- `AiProject\Models\User.cs` - User model with UserRole enum
- `AiProject\DTOs\AuthDtos.cs` - Register, Login, and Auth response DTOs
- `AiProject\Controllers\AuthController.cs` - Authentication endpoints
- `AiProject\Data\ExpenseDbContext.cs` - Updated with Users DbSet
- `AiProject\Program.cs` - Updated with JWT configuration
- `AiProject\appsettings.json` - Updated with JWT settings

### Frontend
- `expense-claim-frontend\src\app\services\auth.service.ts` - Authentication service
- `expense-claim-frontend\src\app\components\login\login.component.ts`
- `expense-claim-frontend\src\app\components\login\login.component.html`
- `expense-claim-frontend\src\app\components\login\login.component.css`
- `expense-claim-frontend\src\app\components\register\register.component.ts`
- `expense-claim-frontend\src\app\components\register\register.component.html`
- `expense-claim-frontend\src\app\components\register\register.component.css`
- `expense-claim-frontend\src\app\app.routes.ts` - Updated with login/register routes
- `expense-claim-frontend\src\app\app.component.ts` - Updated with auth state
- `expense-claim-frontend\src\app\app.component.html` - Updated with conditional navigation
- `expense-claim-frontend\src\app\app.component.css` - Updated with user info styles

## ?? API Endpoints

### Authentication
- `POST /api/Auth/register` - Register new user
- `POST /api/Auth/login` - Login user

### Request/Response Examples

**Register Request:**
```json
{
  "username": "john",
  "email": "john@example.com",
  "password": "John@123",
  "role": 1
}
```

**Login Request:**
```json
{
  "username": "john",
  "password": "John@123"
}
```

**Auth Response:**
```json
{
  "id": 1,
  "username": "john",
  "email": "john@example.com",
  "role": "Employee",
  "token": "eyJhbGciOiJIUzI1NiIs..."
}
```

## ?? NuGet Packages Added

- `BCrypt.Net-Next` - For password hashing
- `Microsoft.AspNetCore.Authentication.JwtBearer` - For JWT authentication

## ?? Role-Based Access

### Admin Role
- Access to Admin Dashboard
- View all expense claims
- Approve/Reject claims
- See total approved amount

### Employee Role
- Access to Submit Claim page
- Create expense claims
- View own submissions

## ?? UI/UX Features

- **Gradient Background** - Beautiful purple gradient
- **Card Design** - Clean, modern card-based layout
- **Form Validation** - Real-time validation feedback
- **Loading States** - Disabled buttons while processing
- **Error/Success Messages** - Clear user feedback
- **Responsive Design** - Works on mobile and desktop
- **Smooth Animations** - Slide-in animations
- **Role Badges** - Color-coded role indicators
- **Demo Credentials** - Helpful for testing

## ?? Next Steps

You can enhance the system with:
- [ ] Email verification
- [ ] Password reset functionality
- [ ] Remember me checkbox
- [ ] OAuth/Social login
- [ ] User profile management
- [ ] Password change functionality
- [ ] Session timeout handling
- [ ] Refresh token implementation

## ?? Troubleshooting

### Backend not starting?
- Make sure port 5000 is not in use
- Check if .NET 8 SDK is installed
- Delete `expense.db` and restart to recreate database

### Frontend not starting?
- Run `npm install` in the frontend directory
- Make sure Angular CLI is installed: `npm install -g @angular/cli`
- Check if port 4200 is available

### Login not working?
- Make sure backend is running on port 5000
- Check browser console for CORS errors
- Verify JWT configuration in appsettings.json

### Database issues?
- Delete the `expense.db` file
- Restart the backend - it will recreate the database with seed data

## ?? Notes

- Database is automatically created on first run
- Admin and Employee users are seeded automatically
- JWT tokens expire after 7 days
- Passwords must be at least 6 characters
- Usernames and emails must be unique

## ?? Ready to Use!

Your expense claim portal now has a complete authentication system! Users can register, login, and access role-based features.

Enjoy! ??
