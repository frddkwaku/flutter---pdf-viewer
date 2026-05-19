simple PDF Viewer with Dynamic Navigation
A cross-platform desktop and mobile PDF viewer application built using Flutter. The application features an advanced multi-pane layout featuring an interactive side panel for chapter outline navigation, custom page rendering, and an intuitive user interface.

🚀 Key Features
Dynamic Document Loading: Easily select and open any local PDF file using a native system file picker.

State Management with Riverpod: Implements clean, reactive state management using flutter_riverpod to handle document states, chapter outlines, and UI view toggles seamlessly.

Interactive Chapter Navigation: A dedicated, collapsible sidebar designed to parse and display nested document structures and bookmarks for rapid document skimming.

High-Performance Rendering: Utilizes advanced rendering techniques via pdfrx for smooth, low-memory zoom and scroll experiences.

Cross-Platform File System Interaction: Securely handles local application directories and cached files across operating systems.

🛠️ Architecture & Technical Stack
The project adheres to clean code practices and modular UI patterns, keeping UI layout layers strictly separated from document processing states.

Core Dependencies
YAML
dependencies:
  flutter:
    sdk: flutter

  # State Management & Architectural Layer
  flutter_riverpod: ^3.2.1

  # Core PDF Rendering Engine
  pdfrx: ^2.2.24

  # Native System Integration
  file_picker: ^10.3.10
  path_provider: ^2.1.5
  cupertino_icons: ^1.0.8
📖 Application Layout Overview
Sidebar Panel: Handles document metadata extraction, showing the interactive table of contents. If no embedded chapters are discovered in the file metadata, it gracefully defaults to an informative empty-state view.

Primary Viewer Stage: A high-fidelity document layout stage mapping pages smoothly with active zoom capability and page index tracking.

Action Floating Bar: Quick action triggers allowing users to load new documents dynamically without restarting application states.

📝 License
This project is open-source and available under the MIT License.

<img width="956" height="539" alt="Screenshot 2026-05-19 012645" src="https://github.com/user-attachments/assets/08879c3f-c19a-4ad5-8f9a-c6e2bc527252" />
