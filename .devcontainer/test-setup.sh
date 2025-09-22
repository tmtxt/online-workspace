#!/bin/bash

# Test script to verify the devcontainer setup
echo "🧪 Testing Online Workspace Development Container Setup"
echo "=" $(printf '=%.0s' {1..50})

# Test Node.js
echo -n "📦 Node.js: "
if command -v node &> /dev/null; then
    echo "✅ $(node --version)"
else
    echo "❌ Not installed"
fi

# Test Python
echo -n "🐍 Python: "
if command -v python3 &> /dev/null; then
    echo "✅ $(python3 --version)"
else
    echo "❌ Not installed"
fi

# Test Git
echo -n "📚 Git: "
if command -v git &> /dev/null; then
    echo "✅ $(git --version | cut -d' ' -f3)"
else
    echo "❌ Not installed"
fi

# Test GitHub CLI
echo -n "🐙 GitHub CLI: "
if command -v gh &> /dev/null; then
    echo "✅ $(gh --version | head -n1 | cut -d' ' -f3)"
else
    echo "❌ Not installed"
fi

# Test Docker
echo -n "🐳 Docker: "
if command -v docker &> /dev/null; then
    echo "✅ $(docker --version | cut -d' ' -f3 | sed 's/,//')"
else
    echo "❌ Not installed"
fi

# Test essential Python packages
echo "📋 Python packages:"
for pkg in requests flask fastapi pandas numpy; do
    echo -n "   $pkg: "
    if python3 -c "import $pkg" &> /dev/null; then
        echo "✅"
    else
        echo "❌"
    fi
done

# Test essential Node.js global packages
echo "📋 Node.js global packages:"
for pkg in typescript eslint prettier; do
    echo -n "   $pkg: "
    if command -v "$pkg" &> /dev/null; then
        echo "✅"
    else
        echo "❌"
    fi
done

echo "=" $(printf '=%.0s' {1..50})
echo "✨ Setup verification complete!"