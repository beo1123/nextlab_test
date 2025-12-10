### What is Flutter?

Flutter is a UI framework from Google that lets me build mobile apps for both iOS and Android using a **single codebase**. Instead of relying on native UI components, Flutter renders everything itself, so the UI looks consistent across platforms. It’s fast, highly customizable, and comes with **hot reload**, which allows me to see changes almost instantly while developing, making the whole process much more convenient.

### 1.2 How does Flutter work?

Basically, I write my app using **Dart**, and Flutter uses that code to build a **widget tree** that describes the entire UI. When the app’s state changes, Flutter doesn’t redraw everything from scratch — it only rebuilds the widgets that actually need to be updated. Under the hood, Flutter uses its own rendering engine to draw pixels directly onto the screen instead of relying on native UI components.  

So the flow is pretty straightforward: **UI → state changes → widgets rebuild → screen updates**.

### 2.1 Source controls you are used to

I mainly use **Git** for source control, along with platforms like **GitHub**. In my usual workflow, I work with feature branches, then open pull requests and review code before merging it into the main branch. This helps keep the codebase clean and makes collaboration much easier.

### 2.2 Do you know about Git? Some commands you often use?

Yes, I use Git on a daily basis in a production team environment. Some of the commands I use most frequently include:

- `git clone` – to clone a remote repository  
- `git status` – to check the current working state and file changes  
- `git add` / `git commit` – to stage and commit changes with clear commit messages  
- `git pull` / `git push` – to synchronize code with the remote repository  
- `git checkout -b` – to create and switch to new feature or bug-fix branches  
- `git log`, `git diff` – to review commit history and inspect code changes  
- `git stash` – to temporarily save uncommitted work when switching contexts  

These commands help me work efficiently with feature branches, collaborate with teammates, and maintain a clean and stable codebase.

### 3.1 What is the BLoC pattern in Flutter?

BLoC stands for **Business Logic Component**. The main idea of this pattern is to clearly separate the UI from the business logic.

In practice, the UI layer is only responsible for displaying data and sending user actions. All business logic is handled inside the BLoC, which receives **events** (user interactions or triggers) and transforms them into **states**. The UI then listens to these state changes and rebuilds automatically when needed.

With this approach, the UI doesn’t need to know how data is fetched or processed — it simply reacts to the current state, making the codebase cleaner, more testable, and easier to maintain in a production environment.

### 3.2 What is the MVVM pattern?

MVVM stands for **Model – View – ViewModel**. It is an architectural pattern that helps separate concerns and makes the code easier to maintain.

- **Model** contains the data and business logic.  
- **View** represents the UI, such as screens or widgets, and is responsible only for displaying data.  
- **ViewModel** manages the UI state and handles user actions, acting as a bridge between the View and the Model.

In this pattern, the View communicates with the ViewModel, and when the underlying data changes, the ViewModel updates the state, which automatically reflects back in the View. This separation helps keep the UI simple and the logic well-organized in a production setup.

### 3.3 Similarities and differences between BLoC and MVVM

**Similarities:**
- Both patterns separate the UI from business logic.
- Both help make the codebase easier to test, scale, and maintain.
- Both follow a reactive approach, where the UI updates automatically when the state changes.

**Differences:**
- **BLoC** is centered around a clear **events → states** flow, where user actions are transformed into states through defined logic.
- **MVVM** focuses on **observable state** in the ViewModel, which the View binds to and reacts to.
- **BLoC** is more opinionated and structured, and is especially popular in Flutter applications.
- **MVVM** is a more general architecture pattern and is commonly used across many platforms, not just Flutter.

Overall, you can think of **BLoC** as a more specific implementation style that fits very well with Flutter’s reactive UI model, while **MVVM** is a broader pattern that can be adapted to different frameworks and ecosystems.

### 3.4 Simple app using BLoC pattern

I have already implemented a simple demo app using the **BLoC pattern**, including **Login** and **Contact List** features with mock data.  
This demo is not production-level, but it is sufficient to demonstrate how I structure the project and apply BLoC for state management, event handling, and UI updates.

You can find the source code on GitHub here:  
👉 https://github.com/beo1123/nextlab_test

### 3.G1 What is Clean Code Architecture?

Clean Architecture, introduced by Uncle Bob, is an architectural approach that focuses on separating concerns and keeping the core business logic independent from frameworks and external details.

The codebase is typically divided into clear layers:
- **Presentation layer**: handles UI-related logic such as widgets, controllers, and state management (BLoCs or ViewModels).
- **Domain layer**: contains the core business logic, including entities and use cases.
- **Data layer**: responsible for data handling, such as repositories, API calls, and local databases.

Clean Architecture follows the **Dependency Rule**, where inner layers (especially the Domain layer) do not depend on outer layers like the UI or frameworks. Instead, outer layers depend on inner layers through abstractions.

The main benefits are high testability, better maintainability, and long-term scalability. It also makes it easy to swap technologies, for example changing a REST API to GraphQL without affecting business logic.

In Flutter projects, this structure is commonly organized as:
- `domain/` – entities and use cases  
- `data/` – repositories and data sources  
- `presentation/` – BLoCs or ViewModels and widgets  

### 3.G2 What is reactive programming?

Reactive programming is a programming paradigm where you work with **streams of data**, meaning values or events that change over time. Instead of manually updating everything, components **subscribe to streams** and automatically react whenever a new value is emitted.

This approach fits very well with UI development, where application state changes frequently and the UI needs to stay in sync with those changes.

In Dart and Flutter, reactive programming is commonly implemented using:
- `Stream` and `StreamController`
- Libraries such as **rxdart** and **bloc**

For example, the UI can listen to a `Stream<AuthState>`. When a new authentication state is emitted, the UI rebuilds automatically based on that state, keeping the interface consistent with the current application logic.

### 3.G3 Can we apply MVVM or BLoC with Clean Architecture?

Yes, absolutely. MVVM and BLoC work very well with Clean Architecture.

Clean Architecture defines the high-level structure of the application by separating it into clear layers:
- **Domain layer**: contains entities and use cases (business rules).
- **Data layer**: contains repository implementations and data sources.
- **Presentation layer**: handles UI and state management.

Within this structure, **BLoC or MVVM is typically used inside the Presentation layer** to manage UI state and user interactions.

For example in a Flutter project:
- `domain/`  
  - `entities/`, `usecases/`  
- `data/`  
  - `repositories/`, `datasources/`  
- `presentation/`  
  - `bloc/` or `viewmodels/`  
  - `pages/`, `widgets/`

The flow usually works like this: UI pages communicate with BLoCs or ViewModels, which then call domain use cases. These use cases interact with repositories, which fetch data from data sources. The result then flows back through the layers and updates the UI in a clean, predictable, and testable way.

