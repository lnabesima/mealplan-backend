## ADDED Requirements

### Requirement: Grocery List Aggregation
The system SHALL aggregate unique dish names from all planned meals within a specified date range, excluding dishes marked as `isLeftover: true`.

#### Scenario: Aggregation with leftovers
- **WHEN** user plans "Gazpacho" (isLeftover: false) on Monday and "Gazpacho" (isLeftover: true) on Tuesday
- **THEN** the system SHALL return "Gazpacho" only once in the grocery list aggregation

#### Scenario: Aggregation for multiple days
- **WHEN** user plans "Coffee" and "Bread" across several days
- **THEN** the system SHALL return a unique list of these items (e.g., ["Coffee", "Bread"]) for the given week
