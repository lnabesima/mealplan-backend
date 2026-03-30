## ADDED Requirements

### Requirement: CRUD for Meal Slots
The system SHALL allow users to create, read, update, and delete individual meal slots for any given date and meal type (Breakfast, Lunch, Dinner).

#### Scenario: Update a Lunch Slot
- **WHEN** user sends a `PUT /meals` request with a date, meal type, dishes, and notes
- **THEN** the system SHALL update that meal slot and return the updated record

#### Scenario: Retrieve a Week's Plan
- **WHEN** user sends a `GET /meals/week?start=2026-03-30`
- **THEN** the system SHALL return 21 meal slots (7 days * 3 meals) for that week, including empty ones

### Requirement: Meal Notes Support
The system SHALL store and retrieve optional text notes for each meal slot.

#### Scenario: Save notes for Dinner
- **WHEN** user saves a Dinner slot with the note "Defrost chicken by 4 PM"
- **THEN** the system SHALL return that exact note when the slot is retrieved later
