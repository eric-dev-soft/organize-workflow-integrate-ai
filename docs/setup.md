# Project Setup Guide

This guide will help you set up and configure the Modern GitLab Project with AI Integration.

## Prerequisites

Before starting, ensure you have the following installed:

- **Node.js** (v18 or higher)
- **npm** (v8 or higher)
- **Git** (latest version)
- **Docker** (optional, for containerized development)

## Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd organize-workflow-integrate-ai
   ```

2. **Run the setup script**:
   ```bash
   ./scripts/setup.sh
   ```

3. **Configure your environment**:
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

4. **Start development**:
   ```bash
   npm run dev
   ```

## Manual Setup

If you prefer to set up the project manually:

### 1. Install Dependencies

```bash
npm install
```

### 2. Configure Environment

Create a `.env` file based on `.env.example`:

```env
NODE_ENV=development
PORT=3000
DATABASE_URL=postgresql://user:password@localhost:5432/dbname
REDIS_URL=redis://localhost:6379
JWT_SECRET=your-jwt-secret-here
```

### 3. Set Up Database

```bash
npm run db:migrate
npm run db:seed
```

### 4. Configure Git Hooks

```bash
npm run prepare
```

## Role-Based Configuration

This project supports role-based development workflows. Configure your role:

1. **Choose your role** from the `.cursor/` directory
2. **Apply role-specific settings**:
   ```bash
   # Example for Backend Developer
   cp .cursor/backend-developer.mdc .cursor/active-role.md
   ```

### Available Roles

- **Architecture Solution Expert** (`.cursor/architecture-solution-expert.mdc`)
- **Project Manager** (`.cursor/project-manager.mdc`)
- **Lead Developer** (`.cursor/lead-developer.mdc`)
- **Backend Developer** (`.cursor/backend-developer.mdc`)
- **Frontend Developer** (`.cursor/frontend-developer.mdc`)
- **Multiplatform Developer** (`.cursor/multiplatform-developer.mdc`)
- **Business Analyst** (`.cursor/business-analyst.mdc`)
- **QC (Quality Control)** (`.cursor/qc-quality-control.mdc`)
- **QA (Quality Assurance)** (`.cursor/qa-quality-assurance.mdc`)
- **Tester** (`.cursor/tester.mdc`)

## AI Integration

### Cursor AI Configuration

The project includes comprehensive AI rules in `.cursorrules` and role-specific configurations in the `.cursor/` directory.

### Using AI Assistance

1. **Code Generation**: AI helps with boilerplate code and patterns
2. **Code Review**: AI suggests improvements and best practices
3. **Documentation**: AI assists with maintaining documentation
4. **Testing**: AI helps generate test cases and scenarios

## Development Workflow

### 1. Feature Development

```bash
# Create feature branch
git checkout -b feature/your-feature-name

# Make changes and commit
git add .
git commit -m "feat: add new feature"

# Push and create merge request
git push origin feature/your-feature-name
```

### 2. Code Quality

```bash
# Run linting
npm run lint

# Fix linting issues
npm run lint:fix

# Format code
npm run format

# Type checking
npm run type-check
```

### 3. Testing

```bash
# Run all tests
npm test

# Run specific test types
npm run test:unit
npm run test:integration
npm run test:e2e

# Run tests in watch mode
npm run test:watch

# Generate coverage report
npm run test:coverage
```

### 4. Building

```bash
# Build for production
npm run build

# Build documentation
npm run build:docs
```

## Docker Development

### Using Docker Compose

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Building Docker Image

```bash
# Build image
npm run docker:build

# Run container
npm run docker:run
```

## GitLab CI/CD

The project includes a comprehensive GitLab CI/CD pipeline with:

- **Code quality checks**
- **Security scanning**
- **Automated testing**
- **Build and deployment**
- **Notifications**

### Pipeline Stages

1. **Validate**: Code quality, linting, type checking
2. **Build**: Application and documentation build
3. **Test**: Unit, integration, and E2E tests
4. **Security**: Vulnerability scanning and security checks
5. **Deploy**: Staging and production deployment
6. **Notify**: Team notifications and reporting

## Troubleshooting

### Common Issues

1. **Node version mismatch**:
   ```bash
   nvm use 18
   ```

2. **Permission issues with scripts**:
   ```bash
   chmod +x scripts/*.sh
   ```

3. **Database connection issues**:
   - Check your `.env` configuration
   - Ensure database is running
   - Run migrations: `npm run db:migrate`

4. **Port already in use**:
   ```bash
   # Kill process using port 3000
   lsof -ti:3000 | xargs kill
   ```

### Getting Help

- Check the FAQ documentation
- Review troubleshooting guide
- Create an issue in the project repository
- Contact the development team

## Next Steps

After setup, explore:

- [Development Workflow](workflow.md)
- [Role Guidelines](roles.md)
- [AI Integration Guide](ai-integration.md)
- [API Documentation](api/)
