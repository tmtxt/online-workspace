# Use the Microsoft universal dev container as base
FROM mcr.microsoft.com/devcontainers/universal:2

# Install additional system packages
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    # System utilities
    curl \
    wget \
    unzip \
    tree \
    jq \
    # Build tools
    build-essential \
    # Network tools
    net-tools \
    iputils-ping \
    # Text editors
    vim \
    nano \
    # Database clients
    postgresql-client \
    mysql-client \
    # Clean up
    && apt-get autoremove -y && apt-get clean -y && rm -rf /var/lib/apt/lists/*

# Install additional global npm packages
RUN npm install -g \
    yarn \
    pnpm \
    eslint \
    prettier \
    http-server \
    json-server \
    concurrently \
    pm2

# Install additional Python packages
RUN pip3 install --no-cache-dir \
    # Web frameworks
    django \
    flask \
    fastapi \
    streamlit \
    # Data science
    jupyter \
    pandas \
    numpy \
    matplotlib \
    seaborn \
    plotly \
    scikit-learn \
    # Utilities
    requests \
    beautifulsoup4 \
    python-dotenv \
    pyyaml \
    # Testing
    pytest \
    pytest-cov

# Create workspace directory
RUN mkdir -p /workspaces

# Set the default user
USER codespace

# Configure git (will be overridden by user settings)
RUN git config --global init.defaultBranch main \
    && git config --global pull.rebase false

# Set up shell aliases and environment
RUN echo 'alias ll="ls -alF"' >> ~/.bashrc \
    && echo 'alias la="ls -A"' >> ~/.bashrc \
    && echo 'alias l="ls -CF"' >> ~/.bashrc \
    && echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

# Set working directory
WORKDIR /workspaces