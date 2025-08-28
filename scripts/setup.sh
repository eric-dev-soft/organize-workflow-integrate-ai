#!/bin/bash
# Project setup script for modern GitLab project with AI integration

set -e

echo "Setting up Modern GitLab Project with AI Integration"
echo "=================================================="

# Check if required tools are installed
check_dependencies() {
    echo "Checking dependencies..."
    
    commands=("git" "node" "npm")
    for cmd in "${commands[@]}"; do
        if ! command -v $cmd &> /dev/null; then
            echo "ERROR: $cmd is not installed. Please install it first."
            exit 1
        else
            echo "OK: $cmd is installed"
        fi
    done
}

# Install project dependencies
install_dependencies() {
    echo "Installing project dependencies..."
    
    if [ -f "package.json" ]; then
        npm ci
        echo "OK: Node.js dependencies installed"
    else
        echo "WARNING: No package.json found, skipping Node.js dependencies"
    fi
    
    if [ -f "requirements.txt" ]; then
        pip install -r requirements.txt
        echo "OK: Python dependencies installed"
    else
        echo "WARNING: No requirements.txt found, skipping Python dependencies"
    fi
}

# Setup Git hooks
setup_git_hooks() {
    echo "Setting up Git hooks..."
    
    # Pre-commit hook
    cat > .git/hooks/pre-commit << 'HOOK'
#!/bin/bash
# Pre-commit hook for code quality checks

echo "Running pre-commit checks..."

# Run linting
if [ -f "package.json" ]; then
    npm run lint:fix || exit 1
    npm run format || exit 1
fi

# Run tests
if [ -f "package.json" ]; then
    npm run test:unit || exit 1
fi

echo "OK: Pre-commit checks passed"
HOOK

    chmod +x .git/hooks/pre-commit
    echo "OK: Git hooks configured"
}

# Setup environment files
setup_environment() {
    echo "Setting up environment configuration..."
    
    if [ ! -f ".env" ]; then
        cp .env.example .env 2>/dev/null || touch .env
        echo "OK: Environment file created"
    else
        echo "WARNING: .env file already exists"
    fi
}

# Setup role-based configuration
setup_roles() {
    echo "Setting up role-based configuration..."
    
    echo "Available roles:"
    ls .cursor/*.mdc | sed 's/.cursor\///g' | sed 's/\.mdc//g' | nl
    
    read -p "Enter your role number (or press Enter to skip): " role_num
    
    if [ ! -z "$role_num" ]; then
        role_file=$(ls .cursor/*.mdc | sed -n "${role_num}p")
        if [ ! -z "$role_file" ]; then
            echo "Selected role: $(basename $role_file .mdc)"
            # Copy role-specific configuration
            cp "$role_file" .cursor/active-role.md
            echo "OK: Role configuration applied"
        fi
    fi
}

# Main setup flow
main() {
    check_dependencies
    install_dependencies
    setup_git_hooks
    setup_environment
    setup_roles
    
    echo ""
    echo "SUCCESS: Setup completed successfully!"
    echo "=================================================="
    echo "Next steps:"
    echo "1. Review and configure your .env file"
    echo "2. Check your role-specific guidelines in .cursor/"
    echo "3. Start developing with: npm run dev"
    echo "4. Run tests with: npm test"
    echo ""
    echo "For more information, see docs/setup.md"
}

main "$@"
