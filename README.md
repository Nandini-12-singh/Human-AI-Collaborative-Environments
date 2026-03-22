# Meeting Summarization Evaluator

A full-stack application for storing meeting transcripts, generating AI summaries, and collecting user ratings.

## Tech Stack

- Frontend: Next.js 14 with TypeScript
- Backend: Next.js API Routes
- Database: MySQL
- AI: OpenAI GPT-3.5

## Setup

1. Install dependencies:
```bash
npm install
```

2. Set up MySQL database:
```bash
mysql -u root -p < database/schema.sql
mysql -u root -p < database/indexes.sql
```

3. Create `.env.local` file (copy from `.env.local.example`):
```
DATABASE_HOST=localhost
DATABASE_USER=root
DATABASE_PASSWORD=your_password
DATABASE_NAME=meeting_evaluator
OPENAI_API_KEY=your_openai_api_key
```

4. Run development server:
```bash
npm run dev
```

5. Open [http://localhost:3000](http://localhost:3000)

## Features

- Create and store meeting transcripts
- Generate AI-powered summaries using mock logic
- Rate summaries with accuracy (1-5) and completeness (1-5) scores
- Provide feedback on summaries
- View all meetings and summaries
- Dashboard with analytics and top-rated summaries
- Automatic flagging of low-rated summaries
- Simulated retraining to generate improved summaries

## Project Structure

```
├── app/
│   ├── api/
│   │   ├── meetings/         # Meeting CRUD operations
│   │   ├── summaries/        # Summary generation & improvement
│   │   ├── ratings/          # Rating submission
│   │   ├── dashboard/        # Dashboard analytics
│   │   └── users/            # User management
│   ├── meeting/[id]/         # Meeting detail page
│   ├── meetings/             # All meetings page
│   ├── dashboard/            # Analytics dashboard
│   ├── improvements/         # Flagged summaries & retraining
│   └── page.tsx              # Home page
├── lib/
│   ├── db.ts                 # MySQL connection pool
│   └── openai.ts             # AI integration (mock)
└── database/
    ├── schema.sql            # Database schema (3NF)
    ├── indexes.sql           # Performance indexes
    ├── analytics_queries.sql # Analytics & reporting queries
    └── INDEX_STRATEGY.md     # Indexing documentation
```

## Database Optimization

The database uses strategic indexing for optimal performance:
- **Foreign key indexes** on all relationships
- **Composite indexes** for multi-column queries
- **Covering indexes** for aggregation queries
- **24-125x performance improvement** on critical queries

See `database/INDEX_STRATEGY.md` for detailed analysis.
