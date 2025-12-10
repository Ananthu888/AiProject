# ?? Quick Start Guide - Login System

## Step 1: Start the Backend

Open a terminal and run:

```bash
cd C:\Users\LENOVO\Documents\DotnetAi\AiProject\AiProject\AiProject
dotnet run
```

? Backend will start at: `http://localhost:5000`

## Step 2: Start the Frontend

Open another terminal and run:

```bash
cd C:\Users\LENOVO\Documents\DotnetAi\AiProject\expense-claim-frontend
npm install
ng serve
```

? Frontend will start at: `http://localhost:4200`

## Step 3: Test the Application

1. **Open browser**: `http://localhost:4200`
2. **You'll see the Login page**

### Test Login with Demo Credentials

**Admin Login:**
- Username: `admin`
- Password: `Admin@123`
- You'll be redirected to Admin Dashboard

**Employee Login:**
- Username: `employee`  
- Password: `Employee@123`
- You'll be redirected to Submit Claim page

### Test Registration

1. Click "Create Account" on login page
2. Fill in:
   - Username: `testuser`
   - Email: `test@example.com`
   - Role: Select "Admin" or "Employee"
   - Password: `Test@123`
   - Confirm Password: `Test@123`
3. Click "Create Account"
4. You'll be automatically logged in and redirected!

## ?? What You'll See

### Login Page
- Clean login form
- Demo credentials shown
- Link to registration

### Registration Page
- Full registration form
- Role selection dropdown
- Password confirmation
- Link back to login

### After Login
- Header with username and role badge
- Navigation based on role:
  - **Admin** sees "Admin Dashboard"
  - **Employee** sees "Submit Claim"
- Logout button in header

## ?? Features to Try

1. **Login** with admin ? See admin dashboard
2. **Logout** ? Returns to login
3. **Login** with employee ? See submit claim form
4. **Register** new user ? Auto-login after registration
5. **Try wrong password** ? See error message
6. **Try duplicate username** ? See error message

## ? That's It!

Your login and registration system is now fully functional! ??

Happy testing! ??
