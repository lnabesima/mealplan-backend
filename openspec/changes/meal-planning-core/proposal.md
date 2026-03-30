## Why

Users often face "decision fatigue" or "meal planning anxiety" when deciding what to cook each day. This change establishes the core planning functionality of the backend to allow users to schedule meals for a 7-day week, helping them organize their grocery shopping and daily cooking routines.

## What Changes

- **Meal Planning API:** New endpoints to create, update, and retrieve a 7-day meal plan.
- **Meal Structure:** Each meal (Breakfast, Lunch, Dinner) will support multiple "dishes" with an `isLeftover` flag.
- **Meal Notes:** Ability to add per-meal notes for reminders (e.g., "soak beans").
- **Dish Suggestions:** API to provide autocomplete suggestions based on the user's previous dish names.
- **Grocery List Aggregation:** A simple service to aggregate unique dish names for a given week, excluding dishes marked as leftovers.

## Capabilities

### New Capabilities
- `meal-planning`: Core scheduling of Breakfast, Lunch, and Dinner for a 7-day period.
- `dish-management`: Handling of dish names, leftover status, and dish name suggestions for autocomplete.
- `grocery-list`: Aggregation of planned dishes into a consolidated shopping list.

### Modified Capabilities
- None

## Impact

- **Database:** New `Meal` table in Postgres (with JSONB for dish lists).
- **API:** New Nest.js modules/controllers for `/meals`, `/suggestions`, and `/grocery-list`.
- **Frontend:** Provides the foundation for the 7x3 planning grid.
