```markdown
# CRED Carousel Assignment

## Overview

This project implements a **swipe-able vertical carousel in Flutter**, inspired by how CRED uses carousel-based experiences in their application.  
The carousel is fully **API-driven**, supports multiple UI states, and focuses heavily on **smooth animations without frame drops**.

The assignment has been implemented with emphasis on:
- Clean architecture (MVVM)
- Clear data flow
- Smooth, custom animations
- Performance awareness
- Practical and honest testing

---

## Architecture

The project follows the **MVVM (Model–View–ViewModel)** architecture pattern.

```text
View  →  ViewModel (Provider)  →  Repository  →  API Service

```

### Why MVVM?

* Clear separation of concerns
* UI remains dumb and reactive
* Business logic and state are isolated
* Easy to test repository and provider layers independently

---

## Project Structure

```text
lib/
│
├── config/
│   └── app_config.dart
│
├── DataModel/
│   ├── api_service/
│   │   └── carousel_api.dart
│   │
│   ├── models/
│   │   ├── card_animation_model.dart
│   │   ├── carousel_card_item.dart
│   │   ├── carousel_section.dart
│   │   └── flipper_config_model.dart
│   │
│   └── repository/
│       └── carousel_repository.dart
│
├── view/
│   ├── screens/
│   │   ├── carousel_screen.dart
│   │   ├── carouselScreen.dart
│   │   └── new_carousel.dart
│   │
│   └── widgets/
│
├── viewmodel/
│   └── provider/
│       └── carousel_provider.dart
│
└── main.dart

```

```text
test/
│
├── mocks/
│   ├── mock_api_service.dart
│   └── mock_carousel_repository.dart
│
├── basic_frame_test.dart
├── carousel_provider_test.dart
└── carousel_repository_test.dart

```

---

## State Management

* **Provider** is used for state management.
* Chosen for:
* Simplicity
* Readability
* Suitability for MVVM
* Ease of testing



The UI listens to changes from `CarouselProvider`, which exposes:
* Loading state
* Error state
* Fetched carousel section data

---

## Features Implemented

### 1. Swipe-able Vertical Carousel

* Vertical swipe interaction
* Stacked card layout
* Depth, scale, and translation animations
* Smooth interaction matching the reference videos

> All **card stacking, scaling, and swipe animations** were implemented manually without relying on third-party animation libraries.

---

### 2. API-Driven Data

* Data fetched via provided mock APIs:
* **Mock 1 (≤ 2 items)**: [https://api.mocklets.com/p26/mock1](https://api.mocklets.com/p26/mock1)
* **Mock 2 (> 2 items)**: [https://api.mocklets.com/p26/mock2](https://api.mocklets.com/p26/mock2)


* Data flows through:
* API Service → Repository → Provider → UI



---

### 3. Conditional Tag Text (Flip / Footer)

* If `flipper_config` is present:
* Bottom tag text flips


* If `flipper_config` is absent:
* Static footer text is shown otherwise final-stage test is shown



#### Flip Text Implementation

* The **animated_text_kit** package is used **only** for flip text animation.
* This was chosen to avoid reinventing text-specific animations.

All other animations (card movement, stacking, depth, swipe interaction) are **custom-built**.

---

## Performance & Animation

* Animations are tuned to some extent to avoid chaos during fast vertical swipes.
* Card animations are lightweight and avoid unnecessary rebuilds.
* Performance was validated visually using **Flutter DevTools (Performance tab)**.

No visible frame drops were observed during:

* Fast scrolling
* Large dataset rendering (mock2)

---

## Testing Strategy

Testing focuses on correctness and performance awareness **without compromising production UI code**.

### 1. Repository Tests

* Validate JSON to model parsing
* Use mock API responses
* Ensure data correctness

### 2. Provider Tests

* Validate loading state transitions
* Validate success and error handling
* Ensure correct state updates

### 3. Performance Awareness Test

* A basic **frame timing widget test** is included
* Demonstrates awareness of Flutter’s frame timing APIs


### UI Widget Testing Decision

* Widget tests for `CarouselScreen` were intentionally **not added**
* Reason:
* Screen tightly couples lifecycle and data loading
* Widget tests would require test-only changes to production UI which can break the main functionality


* UI correctness was validated manually using the provided mock APIs


---

## Assumptions Made

* Mock API responses accurately represent backend contracts
* Animation performance is best validated manually using DevTools
* Widget tests should not force changes to production UI logic
* Repository and provider tests provide sufficient automated coverage

---

## AI Usage Disclosure

AI tools were used **as a development aid**, not as a replacement for implementation or decision-making.

AI assistance was used for:

* Understanding and fine-tuning animation math (scaling and depth calculations)
* Debugging and reasoning about animation behavior
* Guidance while writing a basic frame-timing widget test

All architectural decisions, state management, data flow, UI implementation, and animation logic were implemented and owned by me.

---

## How to Run the Project

```bash
flutter pub get
flutter run

```

---

## Deliverables Included

* Flutter project with clean structure
* Local git repository with micro-commits
* Unit tests for repository and provider layers
* Basic frame timing performance test
* Working APK
* Code walkthrough video covering all app flows

---

---

## Conclusion

This assignment represents the culmination of my journey in Flutter development so far. I have poured my 
entire knowledge into this project—leveraging everything I’ve learned about architecture, state management, 
app development also embracing the challenge of learning new techniques on the fly to meet the requirements.
I truly enjoyed the process of building this. While I recognize that achieving a pixel-perfect replica of complex 
industry animations is a continuous journey, I have given my absolute best to implement a high-quality experience. 
This project has been a valuable realization tool, of my skill gaps, learning gaps and mindset gaps specifically in industry.
I am eager to pursue an internship with your organization because I believe it is the ideal environment to refine my skills.
I want to bridge the gap between my current knowledge and professional industry standards, learning from your experienced team 
while contributing my dedication and problem-solving mindset.This project is a blend of my established foundations, the new 
concepts I mastered for this task, and the professional path I am determined to pursue. Thank you for the opportunity to showcase
my work; I look forward to the possibility of learning and growing with your team.

---                                        AT-LAST A BIG THANK YOU.

```

