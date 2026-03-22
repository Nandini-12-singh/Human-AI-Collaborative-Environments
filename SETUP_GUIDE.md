# Complete Setup Guide

## Prerequisites
- Node.js 18+ installed
- MySQL 8.0+ installed and running
- MySQL root access

## Step-by-Step Setup

### 1. Install Dependencies
```bash
npm install
```

### 2. Database Setup

#### Option A: All-in-One Setup (Recommended)
```bash
mysql -u root -p < database/setup.sql
mysql -u root -p meeting_evaluator < database/seed.sql
```

#### Option B: Step-by-Step Setup
```bash
# Create schema
mysql -u root -p < database/schema.sql

# Add performance indexes
mysql -u root -p meeting_evaluator < database/indexes.sql

# Load dummy data
mysql -u root -p meeting_evaluator < database/seed.sql
```

#### Option C: Using MySQL Workbench
1. Open MySQL Workbench
2. Connect to your MySQL server
3. Open and execute files in this order:
   - `database/setup.sql` (or `schema.sql`)
   - `database/indexes.sql` (if using schema.sql)
   - `database/seed.sql`

### 3. Configure Environment
The `.env.local` file is already created. Update if needed:
```
DATABASE_HOST=localhost
DATABASE_USER=root
DATABASE_PASSWORD=your_password_here
DATABASE_NAME=meeting_evaluator
OPENAI_API_KEY=mock-key-not-needed
```

### 4. Start Development Server
```bash
npm run dev
```

### 5. Access the Application
- Home: http://localhost:3000
- Dashboard: http://localhost:3000/dashboard
- Meetings: http://localhost:3000/meetings
- Improvements: http://localhost:3000/improvements

## Verify Setup

### Check Database
```bash
mysql -u root -p meeting_evaluator < database/test_queries.sql
```

### Test API Endpoints
```bash
# Get all meetings
curl http://localhost:3000/api/meetings

# Get all users
curl http://localhost:3000/api/users

# Get dashboard data
curl http://localhost:3000/api/dashboard
```

## Dummy Data Included

- **7 users** with realistic names and emails
- **8 meetings** with detailed transcripts covering:
  - Q4 Planning
  - Sprint Retrospectives
  - Client Feedback
  - Product Roadmap
  - Security Incidents
  - Marketing Campaigns
  - Engineering Syncs
  - Customer Success Reviews
- **8 AI-generated summaries** (one per meeting)
- **30+ ratings** with varied scores and feedback
- **2 low-rated summaries** that will be flagged for improvement

## Features to Test

1. **Create Meeting** - Add new meeting transcript
2. **Generate Summary** - Click button to create AI summary
3. **Rate Summary** - Use 1-5 buttons for accuracy and completeness
4. **View Dashboard** - See analytics and top-rated summaries
5. **Flag System** - Click "Run Flagging System" on improvements page
6. **Retrain** - Generate improved summaries from flagged ones

## Troubleshooting

### MySQL Connection Error
- Verify MySQL is running: `mysql -u root -p -e "SELECT 1"`
- Check credentials in `.env.local`
- Ensure database exists: `mysql -u root -p -e "SHOW DATABASES"`

### Port 3000 Already in Use
```bash
# Kill process on port 3000
npx kill-port 3000
npm run dev
```

### TypeScript Errors
```bash
npm run build
```

## Project Structure
```
├── app/
│   ├── api/              # Backend API routes
│   ├── dashboard/        # Analytics dashboard
│   ├── improvements/     # Flagged summaries & retraining
│   ├── meeting/[id]/     # Meeting detail page
│   ├── meetings/         # All meetings list
│   └── page.tsx          # Home page
├── lib/
│   ├── db.ts            # MySQL connection pool
│   └── openai.ts        # Mock AI logic
├── database/
│   ├── setup.sql        # Complete setup (schema + indexes)
│   ├── schema.sql       # Table definitions
│   ├── indexes.sql      # Performance indexes
│   ├── seed.sql         # Dummy data
│   ├── test_queries.sql # Sample queries
│   └── analytics_queries.sql # Advanced analytics
└── .env.local           # Environment configuration
```
