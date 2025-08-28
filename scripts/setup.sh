#!/bin/bash
# Project setup script for modern GitLab project with AI integration

set -e

echo "íº€ Setting up Modern GitLab Project with AI Integration"
echo "=================================================="

# Check if required tools are installed
check_dependencies() {
    echo "í³‹ Checking dependencies..."
    
    commands=("git" "node" "npm")
    for cmd in "${commands[@]}"; do
        if ! command -v $cmd &> /dev/null; then
            echo "âŒ $cmd is not installed. Please install it first."
            exit 1
        else
            echo "âœ… $cmd is installed"
        fi
    done
}

# Install project dependencies
install_dependencies() {
    echo "í³¦ Installing project dependencies..."
    
    if [ -f "package.json" ]; then
        npm ci
        echo "âœ… Node.js dependencies installed"
    else
        echo "âš ï¸  No package.json found, skipping Node.js dependencies"
    fi
    
    if [ -f "requirements.txt" ]; then
        pip install -r requirements.txt
        echo "âœ… Python dependencies installed"
    else
        echo "âš ï¸  No requirements.txt found, skipping Python dependencies"
    fi
}

# Setup Git hooks
setup_git_hooks() {
    echo "í´— Setting up Git hooks..."
    
    # Pre-commit hook
    cat > .git/hooks/pre-commit << 'HOOK'
#!/bin/bash
# Pre-commit hook for code quality checks

echo "í´ Running pre-commit checks..."

# Run linting
if [ -f "package.json" ]; then
    npm run lint:fix || exit 1
    npm run format || exit 1
fi

# Run tests
if [ -f "package.json" ]; then
    npm run test:unit || exit 1
fi

echo "âœ… Pre-commit checks passed"
HOOK

    chmod +x .git/hooks/pre-commit
    echo "âœ… Git hooks configured"
}

# Setup environment files
setup_environment() {
    echo "í´§ Setting up environment configuration..."
    
    if [ ! -f ".env" ]; then
        cp .env.example .env 2>/dev/null || touch .env
        echo "âœ… Environment file created"
    else
        echo "âš ï¸  .env file already exists"
    fi
}

# Setup role-based configuration
setup_roles() {
    echo "í±¥ Setting up role-based configuration..."
    
    echo "Available roles:"
    ls roles/*.mdc | sed 's/roles\///g' | sed 's/\.mdc//g' | nl
    
    read -p "Enter your role number (or press Enter to skip): " role_num
    
    if [ ! -z "$role_num" ]; then
        role_file=$(ls roles/*.mdc | sed -n "${role_num}p")
        if [ ! -z "$role_file" ]; then
            echo "Selected role: $(basename $role_file .mdc)"
            # Copy role-specific configuration
            mkdir -p .cursor
            echo "# Include role-specific rules" >> .cursor/role.md
            cat "$role_file" >> .cursor/role.md
            echo "âœ… Role configuration applied"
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
    echo "í¾‰ Setup completed successfully!"
    echo "=================================================="
    echo "Next steps:"
    echo "1. Review and configure your .env file"
    echo "2. Check your role-specific guidelines in roles/"
    echo "3. Start developing with: npm run dev"
    echo "4. Run tests with: npm test"
    echo ""
    echo "For more information, see docs/setup.md"
}

main "$@"
