# Full-Stack Web Application with Authentication & Payments

A complete full-stack web application built with React, Node.js, Express, PostgreSQL, and Stripe integration. Features user authentication, payment processing, and subscription management.

## 🚀 Features

### Core Features
- **User Authentication**: Signup, login, logout with JWT tokens
- **Payment Processing**: One-time payments and subscriptions via Stripe
- **User Dashboard**: View payment history and subscription status
- **Secure API**: Protected routes with authentication middleware
- **Modern UI**: Responsive design with Tailwind CSS

### Tech Stack
- **Frontend**: React 18 with Vite, Tailwind CSS, React Router
- **Backend**: Node.js with Express, JWT authentication
- **Database**: PostgreSQL with Prisma ORM
- **Payments**: Stripe integration for payments and subscriptions
- **Security**: bcrypt password hashing, rate limiting, CORS

## 📋 Prerequisites

Before running this application, make sure you have:

- **Node.js** (v16 or higher)
- **PostgreSQL** database
- **Stripe account** (for payment processing)
- **Git** (for cloning the repository)

## 🛠️ Installation & Setup

### 1. Clone the Repository
```bash
git clone <repository-url>
cd fullstack-app
```

### 2. Install Dependencies
```bash
# Install root dependencies
npm install

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install

# Return to root
cd ..
```

### 3. Database Setup

#### Option A: Local PostgreSQL
1. Install PostgreSQL on your system
2. Create a new database:
```sql
CREATE DATABASE fullstack_app;
```

#### Option B: Cloud Database (Recommended)
Use a cloud PostgreSQL service like:
- [Supabase](https://supabase.com/) (Free tier available)
- [Neon](https://neon.tech/) (Free tier available)
- [Railway](https://railway.app/) (Free tier available)

### 4. Environment Configuration

#### Backend Environment Variables
Create a `.env` file in the `backend` directory:

```bash
# Copy the example file
cp backend/env.example backend/.env
```

Edit `backend/.env` with your actual values:

```env
# Database
DATABASE_URL="postgresql://username:password@localhost:5432/fullstack_app"

# JWT
JWT_SECRET="your-super-secret-jwt-key-change-this-in-production"

# Stripe
STRIPE_SECRET_KEY="sk_test_your_stripe_secret_key"
STRIPE_PUBLISHABLE_KEY="pk_test_your_stripe_publishable_key"
STRIPE_WEBHOOK_SECRET="whsec_your_webhook_secret"

# Server
PORT=5000
NODE_ENV="development"

# CORS
FRONTEND_URL="http://localhost:3000"
```

#### Frontend Environment Variables
Update the Stripe publishable key in `frontend/src/components/PaymentPage.jsx`:

```javascript
const stripePromise = loadStripe('pk_test_your_stripe_publishable_key');
```

### 5. Database Migration
```bash
# Generate Prisma client
npm run db:generate

# Push schema to database
npm run db:push
```

### 6. Stripe Setup

1. **Create a Stripe Account**: Sign up at [stripe.com](https://stripe.com)
2. **Get API Keys**: 
   - Go to Stripe Dashboard → Developers → API Keys
   - Copy your publishable and secret keys
3. **Create Products & Prices** (for subscriptions):
   - Go to Stripe Dashboard → Products
   - Create products with recurring prices
   - Update the `priceId` values in `frontend/src/components/PaymentPage.jsx`

### 7. Start the Application

#### Development Mode
```bash
# Start both frontend and backend
npm run dev
```

#### Production Mode
```bash
# Build frontend
npm run build

# Start backend
npm run server
```

The application will be available at:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000

## 📁 Project Structure

```
fullstack-app/
├── backend/
│   ├── config/
│   │   └── database.js          # Prisma client configuration
│   ├── middleware/
│   │   └── auth.js              # JWT authentication middleware
│   ├── routes/
│   │   ├── auth.js              # Authentication routes
│   │   └── payments.js          # Payment routes
│   ├── prisma/
│   │   └── schema.prisma        # Database schema
│   ├── server.js                # Express server
│   ├── package.json
│   └── .env                     # Environment variables
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Dashboard.jsx    # User dashboard
│   │   │   ├── Login.jsx        # Login form
│   │   │   ├── Navbar.jsx       # Navigation
│   │   │   ├── PaymentPage.jsx  # Payment forms
│   │   │   └── Register.jsx     # Registration form
│   │   ├── contexts/
│   │   │   └── AuthContext.jsx  # Authentication context
│   │   ├── App.jsx              # Main app component
│   │   ├── main.jsx             # React entry point
│   │   └── index.css            # Global styles
│   ├── package.json
│   └── vite.config.js           # Vite configuration
├── package.json                 # Root package.json
└── README.md
```

## 🔧 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user (protected)

### Payments
- `POST /api/payments/create-payment-intent` - Create one-time payment
- `POST /api/payments/create-subscription` - Create subscription
- `GET /api/payments/payments` - Get user payments (protected)
- `GET /api/payments/subscriptions` - Get user subscriptions (protected)
- `POST /api/payments/cancel-subscription/:id` - Cancel subscription (protected)
- `POST /api/payments/webhook` - Stripe webhook handler

## 🧪 Testing

### Test Cards
Use these Stripe test card numbers:

| Card Number | Description |
|-------------|-------------|
| 4242 4242 4242 4242 | Successful payment |
| 4000 0000 0000 0002 | Declined payment |
| 4000 0000 0000 9995 | Insufficient funds |

### Testing Flow
1. Register a new account
2. Navigate to the payment page
3. Use test card numbers to make payments
4. Check the dashboard for payment history

## 🔒 Security Features

- **Password Hashing**: bcrypt with salt rounds
- **JWT Authentication**: Secure token-based auth
- **Rate Limiting**: API request throttling
- **CORS Protection**: Cross-origin request security
- **Input Validation**: Express-validator middleware
- **SQL Injection Protection**: Prisma ORM

## 🚀 Deployment

### Backend Deployment
1. **Railway** (Recommended):
   ```bash
   # Install Railway CLI
   npm install -g @railway/cli
   
   # Deploy
   railway login
   railway init
   railway up
   ```

2. **Heroku**:
   ```bash
   # Install Heroku CLI
   heroku create your-app-name
   heroku addons:create heroku-postgresql
   heroku config:set NODE_ENV=production
   git push heroku main
   ```

### Frontend Deployment
1. **Vercel** (Recommended):
   ```bash
   npm install -g vercel
   vercel
   ```

2. **Netlify**:
   - Connect your GitHub repository
   - Build command: `npm run build`
   - Publish directory: `frontend/dist`

### Environment Variables for Production
Update your production environment variables:
- Set `NODE_ENV=production`
- Use production Stripe keys
- Set production database URL
- Update CORS origins

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Error**:
   - Verify DATABASE_URL is correct
   - Ensure PostgreSQL is running
   - Check firewall settings

2. **Stripe Payment Fails**:
   - Verify Stripe keys are correct
   - Check webhook endpoint configuration
   - Ensure test mode is enabled for development

3. **CORS Errors**:
   - Update FRONTEND_URL in backend .env
   - Check browser console for specific errors

4. **JWT Token Issues**:
   - Verify JWT_SECRET is set
   - Check token expiration settings

### Debug Mode
Enable debug logging:
```bash
# Backend
DEBUG=* npm run dev

# Frontend
npm run dev -- --debug
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📞 Support

If you encounter any issues or have questions:

1. Check the [Troubleshooting](#-troubleshooting) section
2. Search existing [Issues](../../issues)
3. Create a new issue with detailed information

## 🔄 Updates

To update the application:

```bash
# Pull latest changes
git pull origin main

# Update dependencies
npm run install-all

# Run database migrations
npm run db:push

# Restart the application
npm run dev
```

---

**Happy Coding! 🎉**

