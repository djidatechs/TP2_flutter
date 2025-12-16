# Mobile Development & Architecture - Lab 2

This repository documents the technical implementations for Lab 2 of the IoT & Mobile module. The project focuses on evaluating diverse state management paradigms—specifically Provider and BLoC—and the integration of asynchronous REST APIs within the Flutter ecosystem.

**Author:** Djida Issam  
**Academic Level:** Master 2 (M2)

## Project Structure

The repository is organized into three distinct Flutter environments, each targeting a specific architectural pattern:

- **exo1_q1-provider:** Quiz application leveraging the Provider package (MVVM).
- **exo1_q2-bloc:** Quiz application leveraging the BLoC pattern (Event-Driven).
- **exo2:** Weather forecasting system integrated with the OpenWeatherMap API.

## Exercise 1: State Management via Provider (exo1_q1-provider)

This iteration focuses on the Model-View-ViewModel (MVVM) pattern. By utilizing the provider package, the application achieves a clean decoupling of business logic from the UI layer.

### Technical Highlights
- **Architecture:** Decoupled MVVM structure for improved testability.
- **Logic:** Centralized state management for score tracking and quiz progression.
- **UI/UX:** Dynamic asset rendering and real-time visual feedback via SnackBar components.

### Setup & Deployment
```bash
cd exo1_q1-provider
flutter pub get
flutter run
````

## Exercise 2: Reactive Programming with BLoC (q2-bloc)

This module implements the Business Logic Component (BLoC) pattern. It transitions the application to a stream-based architecture where state changes are triggered strictly by specific events.

### Technical Highlights

* **Event-Driven:** Strict separation between events (inputs) and states (outputs) using flutter_bloc.
* **Predictability:** Immutable state management, ideal for complex application lifecycles.
* **Feature Parity:** Maintains all functionality from the Provider implementation while enhancing architectural rigor.

### Setup & Deployment

```bash
cd exo1_q2-bloc
flutter pub get
flutter run
```

## Exercise 3: Weather Integration & API Consumption (exo2)

A sophisticated weather monitoring application designed to demonstrate real-time data fetching, JSON serialization, and dynamic UI rendering.

### Technical Highlights

* **Networking:** Asynchronous HTTP requests to the OpenWeatherMap REST endpoint.
* **Data Modeling:** Robust JSON parsing and error handling for city-specific queries.
* **UI Design:** Modern interface featuring animated transitions and adaptive gradients.
* **Metrics:** Comprehensive display of temperature, humidity, wind velocity, and multi-day forecasts.

### Setup & Deployment

**[!IMPORTANT] API Configuration Required:** To initialize the service, you must provide a valid OpenWeatherMap API key.
Navigate to `lib/services/weather_service.dart` and replace the placeholder `'API_KEY'` with your credentials.

```bash
cd exo2
flutter pub get
flutter run
```

