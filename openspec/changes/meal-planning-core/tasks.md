## 1. Database & Schema

- [x] 1.1 Create the `Meal` entity/table with columns: `id`, `userId`, `date`, `type` (Enum: BREAKFAST, LUNCH, DINNER), `notes` (TEXT), and `dishes` (JSONB).
- [x] 1.2 Run database migrations to apply the new schema.
- [x] 1.3 Add a GIN index on the `dishes` column for future performance.
- [x] 1.4 Configure the `.env` file for local development and initialize the `PrismaService` for the backend.

## 2. Core Meal Planning API

- [ ] 2.1 Create the `Meal` module, service, and controller in Nest.js.
- [ ] 2.2 Implement `PUT /meals` to create or update a meal slot (upsert logic based on date, type, and userId).
- [ ] 2.3 Implement `GET /meals/week?start=...` to fetch all meal slots for a 7-day period.
- [ ] 2.4 Add validation DTOs for the `dishes` array (ensure name is present and isLeftover is boolean).

## 3. Dish Suggestions & Autocomplete

- [ ] 3.1 Implement `GET /suggestions?q=...` in the `Meal` service.
- [ ] 3.2 Write the SQL query to extract unique dish names from the `dishes` JSONB column.
- [ ] 3.3 Ensure the suggestions are filtered by the current `userId`.

## 4. Grocery List Generation

- [ ] 4.1 Implement `GET /grocery-list?start=...&end=...` to aggregate dish names.
- [ ] 4.2 Add logic to filter out dishes marked with `isLeftover: true`.
- [ ] 4.3 Return a unique, sorted list of dish names.

## 5. Testing & Validation

- [ ] 5.1 Write unit tests for the `Meal` service logic (upsert, week fetch).
- [ ] 5.2 Write integration tests for the grocery list aggregation (testing leftover filtering).
- [ ] 5.3 Verify autocomplete performance with a small set of mock data.
