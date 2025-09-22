# Development Container Configuration

This directory contains the development container configuration for the Online Workspace project. It provides a consistent development environment that can be used locally with VS Code or in cloud-based development environments like GitHub Codespaces.

## Configuration Files

### `devcontainer.json`
The main configuration file that defines:
- **Base Environment**: Uses a custom Dockerfile based on the Microsoft Universal dev container
- **VS Code Extensions**: Pre-installed extensions for various development tasks
- **Settings**: Default VS Code settings optimized for development
- **Features**: Additional tools and utilities installed via dev container features
- **Port Forwarding**: Common development ports (3000, 5000, 8000, 8080, 9000)

### `Dockerfile`
Custom Docker image that includes:
- **System packages**: Essential development tools and utilities
- **Node.js tools**: Global npm packages for web development
- **Python packages**: Data science, web frameworks, and utility libraries
- **Development utilities**: Database clients, text editors, network tools

### `docker-compose.yml`
Optional Docker Compose configuration that includes:
- **Main workspace container**: The development environment
- **PostgreSQL database**: For database-driven applications
- **Redis cache**: For caching and session storage

### `devcontainer-compose.json`
Alternative configuration that uses Docker Compose, providing:
- **Database services**: PostgreSQL and Redis
- **Environment variables**: Pre-configured database connections
- **Additional extensions**: Database client extensions

## Usage

### Option 1: Simple Configuration (Default)
Uses `devcontainer.json` with the custom Dockerfile for a complete development environment.

### Option 2: With Database Services
1. Rename `devcontainer-compose.json` to `devcontainer.json`
2. This will start the workspace along with PostgreSQL and Redis services

## Included Tools and Languages

### Languages and Runtimes
- **Python 3.11**: With popular packages for web development and data science
- **Node.js LTS**: With package managers (npm, yarn, pnpm)
- **TypeScript**: Latest version with development tools

### Development Tools
- **Git**: Latest version with GitHub CLI
- **Docker**: Docker-in-Docker for containerized development
- **Database Clients**: PostgreSQL and MySQL command-line clients
- **Text Editors**: Vim, Nano
- **Utilities**: curl, wget, jq, tree, and more

### VS Code Extensions
- **Git and Collaboration**: GitLens, GitHub integration, Copilot
- **Languages**: Python, TypeScript, Markdown support
- **Web Development**: Tailwind CSS, ESLint, Prettier
- **Utilities**: Live Share, spell checker, auto-rename tags
- **Database**: PostgreSQL and Redis clients (in compose version)

### Python Packages
- **Web Frameworks**: Django, Flask, FastAPI, Streamlit
- **Data Science**: Jupyter, Pandas, NumPy, Matplotlib, Seaborn, Plotly, Scikit-learn
- **Utilities**: Requests, BeautifulSoup4, PyYAML, python-dotenv
- **Testing**: Pytest with coverage

### Node.js Packages
- **Package Managers**: Yarn, pnpm
- **Development Tools**: ESLint, Prettier, Nodemon, PM2
- **Servers**: http-server, json-server, live-server
- **Frameworks**: Angular CLI, Vue CLI, Create React App
- **Utilities**: Concurrently, TypeScript, ts-node

## Customization

You can customize the development environment by:

1. **Modifying `devcontainer.json`**: Add/remove VS Code extensions, change settings, or modify features
2. **Updating `Dockerfile`**: Install additional system packages or tools
3. **Extending `docker-compose.yml`**: Add more services like MongoDB, Elasticsearch, etc.
4. **Environment Variables**: Add project-specific environment variables in the devcontainer configuration

## Getting Started

1. **With VS Code**: Open the project in VS Code and click "Reopen in Container" when prompted
2. **With GitHub Codespaces**: Click "Code" → "Create codespace on main" in the GitHub repository
3. **Manual**: Use the Dev Containers extension in VS Code or run `docker compose up` in the `.devcontainer` directory

The initial setup may take a few minutes as it downloads and builds the container images and installs all the tools and packages.