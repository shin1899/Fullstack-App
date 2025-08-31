@echo off
echo ========================================
echo Full-Stack App Setup Script
echo ========================================
echo.

echo Installing root dependencies...
call npm install

echo.
echo Installing backend dependencies...
cd backend
call npm install
cd ..

echo.
echo Installing frontend dependencies...
cd frontend
call npm install
cd ..

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Set up your PostgreSQL database
echo 2. Copy backend/env.example to backend/.env and configure it
echo 3. Update Stripe keys in frontend/src/components/PaymentPage.jsx
echo 4. Run: npm run db:generate
echo 5. Run: npm run db:push
echo 6. Run: npm run dev
echo.
echo For detailed instructions, see README.md
echo.
pause

