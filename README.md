# Post App Using Provider and http

<table border="1" cellspacing="0" cellpadding="8">
  <thead>
    <tr>
      <th>Name</th>
      <th>ID</th>
      <th>Section</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Basliel Sisay</td>
      <td>UGR/3563/16</td>
      <td>2</td>
    </tr>
  </tbody>
</table>

Flutter application designed to demonstrate essential CRUD operations using state management and RESTful API integration. The app connects to the publicly available JSONPlaceholder API to simulate interacting with a live web server database

## Features

- Create new post entries
   
- Read/view all posts from API

- Update post titles and content
  
- Delete post listings
  
- Mock data persistence (ID 101 tracking)
  
- Real time UI list updates
  
- Input form validation
  
- Loading state indicators
  
- Error handling and reporting

## Technical Architecture

The project is built on a structured architecture that isolates data models, network logic, state management and the UI

- Data Layer (Models): The data layer utilizes a structured Post model that maps raw incoming JSON strings into a typed Dart objects and serializes local data back into JSON 

- Network Layer (Services): External communication is isolated within a dedicated ApiService that uses the http package to execute asynchronous GET, POST, PUT and DELETE network requests based on status code outputs

- State Management Layer (Providers): Application state changes are controlled by a PostProvider class that extends ChangeNotifier to hold local data in memory, manage async execution flows and show reactive update alerts to the UI

- Presentation Layer (UI Screens): The presentation layer uses a two screen layout consisting of a main scrollable lists and a dynamic validated input form that handles both entry creation and record updates

## Output

### 1. Test one(Creation)

![](https://i.ibb.co/GQdcrjw0/Screenshot-2026-05-17-085644.png)

### 2. Test two multiple Creation with Read Operation

![](https://i.ibb.co/SXvVzNxD/Screenshot-2026-05-17-085841.png)

### 3. Creation Test before Updating and deleting

![](https://i.ibb.co/7NNg7L4b/Screenshot-2026-05-17-084714.png)

### 4. Updating the latest post UI

![](https://i.ibb.co/spPn31Dr/Screenshot-2026-05-17-084833.png)

### 5. Updated post with new content

![](https://i.ibb.co/ksLCP8jp/Screenshot-2026-05-17-093504.png)

### 6. Delete Operation on the latest post

![](https://i.ibb.co/SXvVzNxD/Screenshot-2026-05-17-085841.png)
