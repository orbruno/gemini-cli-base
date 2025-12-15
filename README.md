# Gemini CLI Base 🚀

**Gemini CLI Base** is a robust Docker boilerplate designed to create self-contained, context-aware development environments for the Gemini CLI. It streamlines the setup of projects where preserving context (memory, project data, and configurations) across sessions and between the host and container is critical.

## 🎯 Purpose

The primary goal is to provide a standardized, portable environment that:
1.  **Encapsulates Context:** Keeps all project-specific memory and data within a dedicated structure.
2.  **Synchronizes State:** Ensures seamless bidirectional sync between your local machine and the Docker container.
3.  **Enables Extensibility:** Provides a dedicated space for custom Gemini extensions.

## 📂 Project Structure

The core of the boilerplate revolves around the `project_data` directory, which serves as the single source of truth for your project's persistent state.

```
gemini-cli-base/
├── 🐳 Dockerfile               # Defines the container image (Ubuntu + Node.js + Gemini CLI + Vim)
├── 🔧 .devcontainer/           # VS Code Dev Container configuration
│   └── devcontainer.json       # Mounts and container settings
├── 📄 .env                     # API Keys (Excluded from git)
├── 📜 shell_config.sh          # Shell startup script (sources .env)
├── 📁 project_data/            # THE SYNCED ROOT FOLDER
│   ├── 🧠 .gemini/             # Gemini Context & Extensions
│   │   ├── GEMINI.md           # Active context file (symlinked)
│   │   └── ...                 # Custom extensions and agent memory
│   └── 📚 [Your Content]       # Your project's READMEs, docs, and code
└── 📄 README.md                # This file
```

### Key Directories

*   **`project_data/`**: This is your workspace root. Everything inside here is bind-mounted to `/project_data` inside the container.
    *   **Use this folder** for all your project files, documentation, and data that you want to persist and access from both the host and the container.

*   **`project_data/.gemini/`**: This special directory is mounted to `/root/.gemini` in the container.
    *   **Context:** Contains the `GEMINI.md` memory file.
    *   **Extensions:** Place your custom Gemini CLI extensions here.
    *   **Config:** Stores session state and settings.

## 🚀 Getting Started

### 1. Prerequisites
*   Docker Desktop installed and running.
*   VS Code with the **Dev Containers** extension installed.
*   A Gemini API Key.

### 2. Setup

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/gemini-cli-base.git
    cd gemini-cli-base
    ```

2.  **Configure API Key:**
    *   The project includes a `.env` file (generated from `.env.example` if applicable, or created manually).
    *   Add your key:
        ```env
        GEMINI_API_KEY=your_actual_api_key_here
        ```

3.  **Launch Dev Container:**
    *   Open the folder in VS Code (`code .`).
    *   Click the "Reopen in Container" button in the popup, or run **Dev Containers: Reopen in Container** from the Command Palette (`Cmd+Shift+P`).

### 3. Usage

Once inside the container:
*   **Context:** Your `GEMINI.md` context is active.
*   **Sync:** Any file you create in `/project_data` inside the container appears in `project_data/` on your host machine.
*   **CLI:** The `gemini` command is installed and ready to use.

## 🛠️ Customization

*   **Adding Extensions:** Drop your extension scripts into `project_data/.gemini/`.
*   **Modifying Context:** Edit `Gemini-CLI-Base__DevOps--ProjectContext.md` (or your project's equivalent context file) in the root. The system automatically symlinks this to the active agent memory.

## 📝 License
[MIT](LICENSE)
