# online-workspace

A ready-to-use development workspace with a comprehensive development container configuration.

## 🚀 Quick Start

### Option 1: GitHub Codespaces (Recommended)
1. Click the "Code" button on GitHub
2. Select "Create codespace on main"
3. Wait for the environment to initialize (2-3 minutes)

### Option 2: Local Development with VS Code
1. Install [VS Code](https://code.visualstudio.com/) and the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
2. Clone this repository
3. Open the project in VS Code
4. Click "Reopen in Container" when prompted

## 🛠️ What's Included

The development container comes pre-configured with:

### Languages & Runtimes
- **Python 3.11** with popular data science and web development packages
- **Node.js LTS** with npm, yarn, and pnpm
- **TypeScript** with development tools

### Development Tools
- **Git** with GitHub CLI
- **Docker** (Docker-in-Docker)
- **Database clients** for PostgreSQL and MySQL
- **Text editors**: Vim, Nano
- **Utilities**: curl, wget, jq, tree, and more

### VS Code Extensions
- GitHub Copilot and GitLens for enhanced coding
- Python, TypeScript, and web development extensions
- Database clients, REST client, and more utilities

### Optional Services
Switch to the compose configuration to include:
- **PostgreSQL 15** database
- **Redis 7** cache/session storage

## 📁 Project Structure

```
.devcontainer/
├── devcontainer.json          # Main dev container configuration
├── Dockerfile                 # Custom development environment
├── docker-compose.yml         # Optional services (DB, Redis)
├── devcontainer-compose.json  # Alternative config with services
└── README.md                  # Detailed documentation
```

## 🔧 Customization

The development environment can be easily customized by modifying:
- **Extensions**: Edit the `extensions` array in `devcontainer.json`
- **Tools**: Add packages to the `Dockerfile`
- **Services**: Extend `docker-compose.yml` with additional services
- **Settings**: Adjust VS Code settings in the `customizations` section

See [.devcontainer/README.md](.devcontainer/README.md) for detailed documentation.

## 📝 Usage

Once the development container is running, you have access to:
- All pre-installed development tools
- Port forwarding for common development ports (3000, 5000, 8000, 8080, 9000)
- Integrated terminal with zsh and oh-my-zsh
- Git configuration ready for development

Start coding immediately without any additional setup!