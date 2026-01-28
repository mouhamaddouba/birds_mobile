# Prevention Grouped Response DTO Analysis

## Overview

This document analyzes how the `PreventionGroupedResponseDto` data structure flows from API response to UI display in the `PreventionsListView`.

## Data Structure Hierarchy

### 1. DTO Classes Structure

The `prevention_grouped_response_dto.dart` defines a three-level hierarchical structure:

```dart
class PreventionGroupedResponseDto {
  final PreventionType type;                           // Level 1: Prevention type grouping
  final List<PreventionAdministeredGroupDto> administeredGroups;  // Level 2: Administered date grouping
  final int count;                                     // Total count for this type group
}

class PreventionAdministeredGroupDto {
  final String date;                                   // Administered date (YYYY-MM-DD)
  final List<PreventionNextDueGroupDto> nextDueGroups; // Level 3: Next due date grouping
  final int count;                                     // Count for this administered group
}

class PreventionNextDueGroupDto {
  final String? date;                                  // Next due date (YYYY-MM-DD)
  final String? datetime;                              // Full datetime string
  final List<Prevention> records;                      // Actual prevention records (leaf nodes)
  final int count;                                     // Count for this next due group
}
```

### 2. JSON Structure Example

```json
[
  {
    "type": {
      "id": 1,
      "name": { "en": "Vaccination", "ar": "تطعيم" },
      "description": { "en": "Vaccination description", "ar": "وصف التطعيم" }
    },
    "administeredGroups": [
      {
        "administered_date": "2024-01-15",
        "nextDueGroups": [
          {
            "date": "2024-07-15",
            "datetime": "2024-07-15T10:00:00Z",
            "records": [
              {
                "id": 1,
                "bird_id": 101,
                "prevention_type_id": 1,
                "administered_at": "2024-01-15T10:00:00Z",
                "next_due_date": "2024-07-15T10:00:00Z",
                "dosage": "1ml",
                "notes": "First vaccination"
              }
            ],
            "count": 1
          }
        ],
        "count": 1
      }
    ],
    "count": 1
  }
]
```

## Data Flow Path

### 1. API Response Processing

```
API Response (JSON Array)
↓
NetworkResponse.fromJson<PreventionGroupedResponseDto>()
↓
PreventionGroupedResponseDto.fromJson() for each item
↓
Stored in PreventionsUiState.groupedData
```

### 2. Controller Processing

In `PreventionsController.getAll()`:

```dart
// Parse API response
final networkResponse = NetworkResponse.fromJson<PreventionGroupedResponseDto>(
  data,
  PreventionGroupedResponseDto.fromJson,
);

// Store grouped data structure
final groupedData = networkResponse.dataList;

// Convert to flat domain list for other views
final flatList = groupedData.toDomain(); // Uses PreventionGroupedResponseListMapper

// Update state with both structures
state = state.copyWith(
  isLoading: false,
  groupedData: groupedData,           // Hierarchical structure for grouped view
  viewModels: flatList.map(...),      // Flat structure for other views
);
```

### 3. UI State Storage

```dart
class PreventionsUiState {
  final List<PreventionGroupedResponseDto> groupedData;  // Hierarchical data
  final List<PreventionViewModel> viewModels;            // Flat data for other views
  // ... other fields
}
```

## ListView Implementation

### 1. Data Consumption

```dart
// In PreventionsListView.build()
final groupedData = ref.watch(
  preventionsControllerProvider.select(
    (value) => value.groupedData,  // Watching the hierarchical data
  ),
);
```

### 2. Hierarchical Rendering Logic

The ListView uses a manual index tracking approach to render the hierarchical structure:

```dart
itemBuilder: (BuildContext context, int index) {
  int currentIndex = 0;

  for (var typeGroup in groupedData) {
    // Level 1: Type Header
    if (index == currentIndex) {
      return PreventionGroupHeaderWidget(
        type: typeGroup.type,
        count: typeGroup.count,
      );
    }
    currentIndex++;

    // Level 2: Administered Date Groups
    for (var adminGroup in typeGroup.administeredGroups) {
      if (index == currentIndex) {
        return PreventionDateGroupHeaderWidget(
          administeredDate: adminGroup.date,
          count: adminGroup.count,
        );
      }
      currentIndex++;

      // Level 3: Next Due Date Groups
      for (var nextDueGroup in adminGroup.nextDueGroups) {
        if (index == currentIndex) {
          return PreventionNextDueGroupHeaderWidget(
            nextDueDate: nextDueGroup.date,
            nextDueDateTime: nextDueGroup.datetime,
            count: nextDueGroup.count,
          );
        }
        currentIndex++;

        // Level 4: Individual Records (Leaf Nodes)
        for (int i = 0; i < nextDueGroup.records.length; i++) {
          if (index == currentIndex) {
            return PreventionWidget(  // Actually uses PreventionWidget, not PreventionListItemWidget
              prevention: nextDueGroup.records[i],
            );
          }
          currentIndex++;
        }
      }
    }
  }
}
```

### 3. Item Count Calculation

```dart
int _calculateMainItems(List<dynamic> groupedData) {
  int count = 0;
  for (var typeGroup in groupedData) {
    count++; // Type header

    for (var adminGroup in typeGroup.administeredGroups) {
      count++; // Administered date header

      for (var nextDueGroup in adminGroup.nextDueGroups) {
        count++; // Next due date header
        count += nextDueGroup.records.length; // Individual records
      }
    }
  }
  return count;
}
```

## Widget Components

### 1. PreventionGroupHeaderWidget

- Displays: Prevention type information with localized name
- Features: Gradient background, type-specific icons, count badge
- Data Source: `typeGroup.type` and `typeGroup.count`

### 2. PreventionDateGroupHeaderWidget

- Displays: Administered date grouping
- Features: Calendar icon, date display, item count
- Data Source: `adminGroup.date` and `adminGroup.count`

### 3. PreventionNextDueGroupHeaderWidget

- Displays: Next due date grouping with urgency indication
- Features: Time icon, overdue detection, colored badges
- Data Source: `nextDueGroup.date`, `nextDueGroup.datetime`, `nextDueGroup.count`

### 4. PreventionWidget (Individual Records)

- Displays: Individual prevention records with full details
- Features: Bird information, prevention type, due date, urgency levels
- Data Source: `nextDueGroup.records[i]` (actual Prevention objects)

## Key Design Patterns

### 1. Three-Level Grouping Strategy

The DTO implements a hierarchical grouping strategy:

1. **Type Level**: Group by prevention type (Vaccination, Deworming, Health Check)
2. **Administered Date Level**: Group by when the prevention was administered
3. **Next Due Date Level**: Group by when the next prevention is due

### 2. Dual Data Structure Approach

- **Hierarchical Structure**: Used for grouped display in ListView
- **Flat Structure**: Converted via `toDomain()` mapper for other views/components

### 3. Manual Index Tracking

Instead of nested ListViews, uses a single flat ListView with manual index calculation to maintain proper scroll behavior and performance.

### 4. Lazy Loading Support

Includes pagination handling with loading indicators and "no more data" states.

## Benefits of This Approach

1. **Performance**: Single ListView with calculated indices performs better than nested ListViews
2. **Consistency**: Unified data structure across the application
3. **Flexibility**: Same data can be consumed in both grouped and flat formats
4. **Maintainability**: Clear separation between data structure and presentation logic
5. **Scalability**: Efficient handling of large datasets with pagination

## Usage Context

This hierarchical structure is particularly useful for:

- Bird health management dashboards
- Veterinary record keeping systems
- Preventive care scheduling
- Compliance tracking for breeding programs

The three-level grouping provides intuitive navigation while maintaining efficient data access patterns for both display and business logic operations.
