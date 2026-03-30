# MealPlan Backend 🥗

> Solving the "What should I cook tonight?" anxiety.

A specialized backend for a weekly menu planner and recipe book combo. This project focuses on the logistics of meal planning to help users organize their groceries and reduce the mental load of daily cooking.

---

## 🎯 The Goal
To provide a seamless interface for planning 7 days of meals (Breakfast, Lunch, Dinner) that automatically generates a consolidated grocery list, reducing food waste and decision fatigue.

---

## 🗺️ Roadmap

### Phase 1: Planning Core (Current) 📍
- **7-Day Grid:** CRUD operations for meal slots.
- **Dish Management:** Simple string-based dish entries with a `isLeftover` flag.
- **Smart Suggestions:** Autocomplete based on user history.
- **Basic Grocery List:** Aggregated unique dish names for the week.
- **Meal Notes:** Optional reminders for prep (e.g., "Soak beans").

### Phase 2: Recipe Book & Library 📖
- **Cookbook:** Ability to save structured recipes with ingredients and steps.
- **Web Scraping:** Import recipes from URLs.
- **Linkage:** Assign specific recipes from the library to meal slots.
- **Scaling:** Automatically adjust ingredient quantities based on servings.

### Phase 3: Inventory & Logistics 🍎
- **Pantry Management:** Track staple items (salt, oil, rice) to exclude them from grocery lists.
- **Light Inventory:** Basic tracking to avoid overbuying or letting ingredients spoil.
- **Aisle Mapping:** Categorize grocery items by supermarket section (Produce, Dairy, etc.).

### Phase 4: Mobile & Beyond 📱
- **Mobile API:** Optimization for the upcoming mobile app.
- **Offline Sync:** Robust caching for use in grocery stores with poor reception.
- **Push Notifications:** Reminders for meal prep and defrosting.

---

## 🛠️ Tech Stack
- **Framework:** [Nest.js](https://nestjs.com/) (Node.js)
- **Database:** [PostgreSQL](https://www.postgresql.org/) (Primary Relational Store)
- **ORM:** Prisma or TypeORM (TBD during Implementation)
- **Architecture:** Spec-driven development using OpenSpec.

---

## 🏗️ Development with OpenSpec

This project uses **OpenSpec** for a rigorous, spec-driven workflow.

### Current Active Change
- **Name:** `meal-planning-core`
- **Location:** `openspec/changes/meal-planning-core/`
- **Status:** Planning complete, ready for implementation.

### Workflow
1. **Explore:** Brainstorm ideas and architecture.
2. **Propose:** Define the scope, design, and specs for a change.
3. **Apply:** Implement the code based on the approved specs and tasks.
4. **Archive:** Merge the requirements into the "Living Manual" in `openspec/specs/`.

---

## 🚀 Getting Started

To start implementing the **Planning Core**, run:
```bash
/opsx:apply meal-planning-core
```
