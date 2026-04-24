#!/usr/bin/env bash
# =============================================================================
# AbletonTelekeneesis — One-Command Setup Script
# Tested: macOS 13.7.1 Ventura, Intel Core i7, MacBookPro14,3
# Run: bash setup.sh
# =============================================================================
set -e

echo ""
echo "================================================"
echo "  AbletonTelekeneesis Setup"
echo "  macOS Ventura Intel Edition"
echo "================================================"
echo ""

# --- STEP 1: Check Homebrew ---
if ! command -v brew &>/dev/null; then
  echo "[1/9] Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "[1/9] Homebrew found: $(brew --version | head -1)"
fi

# --- STEP 2: Install pyenv + Python 3.11.9 ---
echo "[2/9] Checking pyenv and Python 3.11..."
if ! command -v pyenv &>/dev/null; then
  echo "  Installing pyenv..."
  brew install pyenv
  echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.zshrc
  echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.zshrc
  echo 'eval "$(pyenv init -)"' >> ~/.zshrc
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init -)"
fi

PYTHON_VERSION="3.11.9"
if ! pyenv versions | grep -q "$PYTHON_VERSION"; then
  echo "  Installing Python $PYTHON_VERSION via pyenv..."
  pyenv install "$PYTHON_VERSION"
fi
pyenv local "$PYTHON_VERSION"
echo "  Python: $(python3 --version)"

# --- STEP 3: Install libsndfile (required by soundfile) ---
echo "[3/9] Installing libsndfile via Homebrew..."
brew install libsndfile 2>/dev/null || echo "  libsndfile already installed"

# --- STEP 4: Install NVM + Node 22 ---
echo "[4/9] Checking NVM and Node.js..."
if ! command -v nvm &>/dev/null 2>&1; then
  if [ ! -d "$HOME/.nvm" ]; then
    echo "  Installing NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
  fi
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
fi
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
nvm install 22 2>/dev/null || true
nvm use 22
echo "  Node: $(node --version) | npm: $(npm --version)"

# --- STEP 5: Create Python virtual environment ---
echo "[5/9] Creating Python virtual environment (.venv)..."
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install --upgrade pip --quiet

# --- STEP 6: Install torch CPU-only FIRST (avoids 2GB GPU download) ---
echo "[6/9] Installing PyTorch CPU-only (Intel Mac optimized)..."
pip install torch==2.2.2 --index-url https://download.pytorch.org/whl/cpu --quiet

# --- STEP 7: Install all Python dependencies ---
echo "[7/9] Installing Python requirements..."
DYLD_LIBRARY_PATH=$(brew --prefix libsndfile)/lib pip install -r requirements.txt --quiet

# --- STEP 8: Install Node dependencies ---
echo "[8/9] Installing Node.js dependencies (for npx launcher)..."
npm install --silent

# --- STEP 9: Create Perplexity MCP config ---
echo "[9/9] Writing Perplexity Desktop MCP configuration..."
MCP_CONFIG_DIR="$HOME/Library/Application Support/Perplexity"
mkdir -p "$MCP_CONFIG_DIR"
PROJECT_DIR=$(pwd)

cat > "$MCP_CONFIG_DIR/mcp_servers.json" << EOF
{
  "mcpServers": {
    "AbletonTelekeneesis": {
      "command": "$HOME/.nvm/versions/node/$(node --version)/bin/node",
      "args": ["$PROJECT_DIR/bin/livepilot.js"],
      "env": {
        "DYLD_LIBRARY_PATH": "$(brew --prefix libsndfile)/lib"
      }
    }
  }
}
EOF

echo ""
echo "================================================"
echo "  Setup Complete!"
echo "================================================"
echo ""
echo "  Venv:    $PROJECT_DIR/.venv"
echo "  Python:  $(python3 --version)"
echo "  Node:    $(node --version)"
echo "  MCP cfg: $MCP_CONFIG_DIR/mcp_servers.json"
echo ""
echo "NEXT STEPS:"
echo "  1. Copy remote_script/LivePilot/ to:"
echo "     ~/Music/Ableton/User Library/Remote Scripts/"
echo "  2. Open Ableton Live 12 Preferences:"
echo "     Link/Tempo/MIDI > Control Surface > LivePilot"
echo "  3. Open Perplexity Desktop App"
echo "     Settings > Connectors > AbletonTelekeneesis should appear"
echo ""
echo "  To test MCP server manually:"
echo "  source .venv/bin/activate && node bin/livepilot.js"
echo ""
