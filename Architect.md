# 5ire Software Architecture

## Introduction

5ire is a desktop AI assistant built with a modern technology stack. It leverages Electron to create a cross-platform desktop application, with a React-based user interface. This document provides a detailed overview of the software architecture, technologies, and design patterns used in the 5ire project.

## Core Technologies

The following technologies are the foundation of the 5ire application:

- **Electron:** A framework for creating native desktop applications with web technologies like JavaScript, HTML, and CSS. It enables the use of a single codebase for Windows, macOS, and Linux.
- **React:** A JavaScript library for building user interfaces. It is used to create the renderer process, which is the user-facing part of the application.
- **TypeScript:** A statically typed superset of JavaScript that adds type safety and improves code quality.
- **Webpack:** A module bundler that is used to compile and bundle the application's code and assets.
- **Tailwind CSS:** A utility-first CSS framework that is used for styling the application.
- **Fluent UI:** A collection of UX frameworks for creating beautiful, cross-platform apps that look and feel natural on each platform.
- **Jest:** A JavaScript testing framework used for writing and running unit and integration tests.
- **ESLint:** A static code analysis tool for identifying and reporting on patterns found in ECMAScript/JavaScript code.
- **Prettier:** An opinionated code formatter that enforces a consistent code style.
- **Electron Builder:** A complete solution to package and build a ready for distribution Electron app for macOS, Windows and Linux with "auto update" support out of the box.
- **Zustand:** A small, fast and scalable bearbones state-management solution using simplified flux principles. Has a comfy api based on hooks, isn't boilerplatey or opinionated.
- **i18next:** An internationalization-framework written in and for JavaScript.
- **Sentry:** A developer-first error tracking and performance monitoring platform.
- **Supabase:** An open source Firebase alternative.
- **LanceDB:** An open-source database for vector-search.
- **Model-Context-Protocol (MCP):** A protocol for interacting with AI models and tools.

## Project Structure

The project is based on the `electron-react-boilerplate` and follows a well-defined directory structure:

- **`.erb/`:** Contains the webpack configuration files for the main, renderer, and preload processes.
- **`assets/`:** Contains static assets such as images and icons.
- **`release/`:** Contains the packaged application and build artifacts.
- **`src/`:** The main source code directory, which is further divided into:
  - **`main/`:** The entry point for the Electron main process. This process manages the application's lifecycle, creates windows, and handles native integrations.
  - **`renderer/`:** The entry point for the React-based renderer process. This process is responsible for the user interface.
  - **`hooks/`:** Custom React hooks.
  - **`intellichat/`:** Components and logic related to the chat functionality.
  - **`libs/`:** Third-party libraries that are not available as npm packages.
  - **`providers/`:** React context providers.
  - **`stores/`:** Zustand stores for state management.
  - **`types/`:** TypeScript type definitions.
  - **`utils/`:** Utility functions.
- **`test/`:** Contains the test files.

## Main Process

The main process is the backbone of the application. Its responsibilities include:

- **Window Management:** Creating and managing the application's windows using Electron's `BrowserWindow` API.
- **Application Lifecycle:** Handling application lifecycle events such as `ready`, `window-all-closed`, and `activate`.
- **Inter-Process Communication (IPC):** Communicating with the renderer process using Electron's `ipcMain` and `ipcRenderer` modules.
- **Native Integrations:** Accessing native desktop features such as menus, dialogs, and notifications.
- **Auto-updates:** Handling application updates using `electron-updater`.
- **Deep Linking:** Handling custom protocol URLs to open the application and perform specific actions.
- **MCP Initialization:** Initializing the Model-Context-Protocol (MCP) client.

## Renderer Process

The renderer process is the user interface of the application. It is a single-page application built with React.

- **Component Structure:** The UI is built with a component-based architecture. The main component is `App.tsx`, which is the root of the component tree.
- **Routing:** The application uses `react-router-dom` for routing.
- **Styling:** Styling is handled with Tailwind CSS and Fluent UI.
- **State Management:** The application uses Zustand for state management.
- **IPC:** The renderer process communicates with the main process using the `ipcRenderer` module to access native features and perform background tasks.

## Styling

- **Tailwind CSS:** A utility-first CSS framework that provides a set of low-level utility classes to build custom designs.
- **Fluent UI:** A collection of UX frameworks for creating beautiful, cross-platform apps that look and feel natural on each platform.

## State Management

The application uses Zustand for state management. Zustand is a small, fast, and scalable state management solution that is easy to use with React hooks.

## Data Persistence

- **`electron-store`:** A simple data persistence library for Electron that stores data in a JSON file. It is used to store user settings and preferences.
- **SQLite:** A C-language library that implements a small, fast, self-contained, high-reliability, full-featured, SQL database engine.
- **LanceDB:** An open-source database for vector-search.

## Build and Packaging

The application is built and packaged using `electron-builder`. The build process is configured in the `package.json` file.

## Testing

The application uses Jest for testing. Jest is a JavaScript testing framework that is easy to set up and use. The tests are located in the `test/` directory.
