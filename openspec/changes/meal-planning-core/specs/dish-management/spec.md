## ADDED Requirements

### Requirement: Dish Structure with Leftovers
Each meal slot SHALL contain a list of dishes, where each dish consists of a `name` (String) and an `isLeftover` flag (Boolean).

#### Scenario: Mark dish as leftover
- **WHEN** user adds "Gazpacho" to Tuesday Lunch and sets `isLeftover` to `true`
- **THEN** the system SHALL store that dish with the `isLeftover` property as `true`

### Requirement: Autocomplete Suggestions
The system SHALL provide a list of unique dish names previously entered by the user to assist with data entry.

#### Scenario: Autocomplete search
- **WHEN** user sends a `GET /suggestions?q=Gaz`
- **THEN** the system SHALL return a list of unique dish names (e.g., ["Gazpacho"]) that match the query
