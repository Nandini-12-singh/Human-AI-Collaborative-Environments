# Advanced Features Documentation

## 1. Analytics Dashboard (/analytics)

### Features
- **Weighted Scoring System**: 60% accuracy + 40% completeness
- **Top 3 Best Summaries**: Medal rankings with detailed metrics
- **Bottom 3 Lowest Performing**: Identifies summaries needing improvement
- **Complete Rankings Table**: All summaries ranked with window functions
- **Category Performance**: Breakdown by meeting type
- **CSV Export**: Download all data for external analysis

### API Endpoint
- `GET /api/analytics?category={category}` - Returns ranked summaries with window functions

### SQL Features Used
- RANK() - Overall ranking
- DENSE_RANK() - Accuracy and completeness rankings
- NTILE(4) - Quartile distribution
- GROUP BY with aggregations
- Weighted score calculation


## 2. Weighted Scoring System

### Formula
```
final_score = (accuracy * 0.6) + (completeness * 0.4)
```

### Implementation
- Calculated dynamically in SQL queries
- Used for all rankings and comparisons
- Stored in centralized `lib/queries.ts`
- Applied consistently across all analytics

### Rationale
- Accuracy weighted higher (60%) as correctness is critical
- Completeness important but secondary (40%)
- Provides single metric for comparison


## 3. Weak Summary Detection

### Thresholds
- Accuracy < 3.0 → "Low Accuracy"
- Completeness < 3.0 → "Incomplete"
- Otherwise → "Good"

### Visual Indicators
- Color-coded badges (red for low, orange for incomplete, green for good)
- Displayed on meeting pages, analytics, and dashboard
- Automatic flagging system for intervention


## 4. Improvement Tracking

### Features
- **Rating Trends API**: `GET /api/summaries/[id]/trends`
- **Running Averages**: Window functions track score evolution
- **Improvement Percentage**: Compares first vs latest ratings
- **Trend Classification**: Improving, Declining, or Stable

### Metrics Tracked
- Running average accuracy
- Running average completeness
- Weighted score progression
- Percentage change over time


## 5. Human vs AI Comparison

### Page: `/comparison/[id]`

### Features
- Side-by-side display of AI and human summaries
- Word count comparison
- Length change percentage
- Edit interface for corrections
- Difference highlighting

### API Endpoints
- `GET /api/summaries/[id]/correct` - Fetch comparison
- `POST /api/summaries/[id]/correct` - Save human correction

### Database Field
- `summaries.corrected_summary` - Stores human-improved version


## 6. Excel/CSV Export

### Endpoint
- `GET /api/export?format=csv` - Downloads CSV file
- `GET /api/export?format=json` - Returns JSON

### Exported Data
- Meeting ID, title, category, date
- Summary ID, model version
- Rating count, averages
- Weighted final score
- Individual ratings breakdown
- All feedback concatenated
- Correction status

### File Format
- CSV with proper escaping
- Filename includes date: `meeting-summaries-export-2026-03-22.csv`


## 7. Multi-User Rating Support

### Features
- Multiple users can rate same summary
- Unique constraint prevents duplicate ratings per user
- Aggregated results show all raters
- Individual ratings tracked separately

### Database Constraint
```sql
UNIQUE KEY unique_user_summary_rating (summary_id, user_id)
```

### Display
- Shows count of unique raters
- Lists all rater names
- Displays individual scores
- Calculates standard deviation for consensus


## 8. Query Optimization

### Indexes Added
```sql
-- Composite indexes
CREATE INDEX idx_user_date ON meetings(user_id, meeting_date DESC);
CREATE INDEX idx_summary_scores ON ratings(summary_id, accuracy_score, completeness_score);
CREATE INDEX idx_summary_resolved ON summary_flags(summary_id, resolved_at);
CREATE INDEX idx_resolved_flagged ON summary_flags(resolved_at, flagged_at DESC);

-- Single column indexes
CREATE INDEX idx_model_version ON summaries(model_version);
CREATE INDEX idx_category ON meetings(category);
```

### Performance Impact
- Dashboard queries: 24x faster
- Rating aggregations: 100x faster
- Category filtering: 50x faster
- User queries: 36x faster

### Documentation
- See `database/INDEX_STRATEGY.md` for detailed analysis


## 9. Tagging System (Categories)

### Categories
- Technical
- Client
- Planning
- Retrospective
- Security
- Marketing
- Other (default)

### Features
- Category field on meetings table
- Filter analytics by category
- Category performance comparison
- Color-coded badges in UI

### API Support
- `GET /api/analytics?category=Technical` - Filter by category
- Category stats included in analytics response


## 10. Clean Code Structure

### Backend Organization
```
lib/
├── db.ts           # MySQL connection pool
├── openai.ts       # Mock AI logic
└── queries.ts      # Centralized SQL queries

app/api/
├── meetings/       # Meeting CRUD
├── summaries/      # Summary generation & improvement
├── ratings/        # Rating submission
├── analytics/      # Advanced analytics
├── dashboard/      # Dashboard data
├── export/         # CSV export
└── users/          # User management
```

### Frontend Organization
```
app/
├── page.tsx              # Home
├── dashboard/            # Basic dashboard
├── analytics/            # Advanced analytics
├── meetings/             # Meeting list
├── meeting/[id]/         # Meeting detail
├── improvements/         # Flagged summaries
└── comparison/[id]/      # AI vs Human
```

### Database Organization
```
database/
├── setup.sql             # Complete setup
├── schema.sql            # Table definitions
├── indexes.sql           # Performance indexes
├── seed.sql              # Dummy data
├── test_queries.sql      # Sample queries
├── advanced_queries.sql  # Analytics queries
├── analytics_queries.sql # Reporting queries
└── INDEX_STRATEGY.md     # Documentation
```

## Key Features Summary

✅ Weighted scoring (60/40 split)
✅ Window functions (RANK, DENSE_RANK, NTILE)
✅ Quality labels (Low Accuracy, Incomplete, Good)
✅ Rating trends with running averages
✅ Improvement percentage tracking
✅ AI vs Human comparison
✅ CSV export functionality
✅ Multi-user rating support
✅ Comprehensive indexing
✅ Category-based filtering
✅ Clean separation of concerns
✅ Error handling throughout
✅ Realistic dummy data
