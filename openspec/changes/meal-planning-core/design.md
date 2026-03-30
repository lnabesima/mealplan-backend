## Context

The backend for the meal planner needs to handle 7-day planning periods for multiple users. We are using Nest.js (Node) and Postgres for the database. The core challenge is balancing flexibility (users can type anything for a "dish") with utility (we want to help with grocery lists and autocomplete).

## Goals / Non-Goals

**Goals:**
- Provide a simple CRUD API for meal slots (Breakfast, Lunch, Dinner).
- Support a list of "dishes" with an `isLeftover` flag in each meal slot.
- Include a "notes" field for each meal.
- Create an aggregation for grocery lists based on the plan.
- Implement an efficient autocomplete/suggestion system based on previous user input.

**Non-Goals:**
- **Recipe Management:** We are NOT storing full recipes (ingredients, instructions) in this phase.
- **Scraping:** Automated recipe scraping is out of scope.
- **Nutrition:** Calculating calories or macros is out of scope.

## Decisions

### 1. Database Schema: JSONB for Dishes
**Decision:** Store the list of dishes for each meal in a `JSONB` column named `dishes`.
**Rationale:** 
- Each dish has only a `name` and an `isLeftover` flag.
- A separate `Dish` table with foreign keys would be overkill for an MVP and create unnecessary joins for every 7x3 grid fetch.
- `JSONB` allows for flexible objects if we add more metadata later (like portion size).
- **Alternatives:** 
  - `TEXT[]`: Loss of `isLeftover` flag metadata.
  - Separate `Dish` table: Increased complexity for the current scope.

### 2. Autocomplete: History-based Query
**Decision:** The `/suggestions` endpoint will query the `Meal` table for unique dish names associated with the `user_id`.
**Rationale:** 
- No extra storage or synchronization logic needed.
- For early users, the performance hit is negligible.
- **Alternatives:**
  - `DishHistory` table: More robust but adds overhead to every `POST` / `PUT` operation.

### 3. Grocery List: Unique Dish Filter
**Decision:** The grocery list is a flat array of unique dish names from the planned period, filtering out any dish where `isLeftover: true`.
**Rationale:**
- Since we don't have ingredients, the "dish name" *is* the grocery item for the MVP.
- Leftovers don't require new groceries, so they are excluded.

## Risks / Trade-offs

- **[Risk]** The `JSONB` query for autocomplete might slow down as a user's plan history grows. 
  - **Mitigation:** Add a GIN index on the `dishes` column if needed, or implement a separate `DishLibrary` table in a future phase.
- **[Risk]** Without full ingredients, the grocery list is only a "reminder" list.
  - **Mitigation:** Clear documentation in the UI that "Dish names" are what appear on the list.
