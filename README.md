# Post CRUD App

Flutter application designed to demonstrate essential CRUD operations using state management and RESTful API integration. The app connects to the publicly available JSONPlaceholder API to simulate interacting with a live web server database

## Technical Architecture

The project is built on a structured architecture that isolates data models, network logic, state management and the UI

- Data Layer (Models): The data layer utilizes a structured Post model that maps raw incoming JSON strings into a typed Dart objects and serializes local data back into JSON 

- Network Layer (Services): External communication is isolated within a dedicated ApiService that uses the http package to execute asynchronous GET, POST, PUT and DELETE network requests based on status code outputs

- State Management Layer (Providers): Application state changes are controlled by a PostProvider class that extends ChangeNotifier to hold local data in memory, manage async execution flows and show reactive update alerts to the UI

- Presentation Layer (UI Screens): The presentation layer uses a two screen layout consisting of a main scrollable lists and a dynamic validated input form that handles both entry creation and record updates
