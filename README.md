# Modern GitLab Project with AI Integration

A comprehensive project template featuring AI-powered development workflows, role-based access management, and modern DevOps practices.

## Features

- **AI-Powered Development**: Integration with Cursor AI and intelligent code assistance
- **Role-Based Management**: Comprehensive rules for different team roles
- **Modern DevOps**: GitLab CI/CD, automated testing, and deployment pipelines
- **Best Practices**: Code quality, security, and documentation standards

## Supported Roles

- **Architecture Solution Expert**: System design and technical architecture
- **Project Manager**: Project planning and coordination
- **Lead Developer**: Technical leadership and code review
- **Backend Developer**: Server-side development and APIs
- **Frontend Developer**: User interface and experience
- **Multiplatform Developer**: Cross-platform application development
- **Business Analyst**: Requirements analysis and business logic
- **QC (Quality Control)**: Code quality and standards compliance
- **QA (Quality Assurance)**: Testing strategy and automation
- **Tester**: Manual and automated testing execution

## Project Structure

```
.
├── .gitlab/                    # GitLab CI/CD configuration
├── .cursor/                    # Cursor AI configuration and role rules
├── docs/                       # Project documentation
├── scripts/                    # Automation and utility scripts
├── src/                        # Source code
├── tests/                      # Test suites
└── tools/                      # Development tools and utilities
```

## Quick Start

1. Clone the repository
2. Install dependencies: `./scripts/setup.sh`
3. Configure your role: See `.cursor/` directory
4. Start developing with AI assistance

## Documentation

- [Project Setup Guide](docs/setup.md)
- [Role Guidelines](docs/roles.md)
- [AI Integration Guide](docs/ai-integration.md)
- [Development Workflow](docs/workflow.md)

## AI Integration

This project leverages AI tools for enhanced development:

- **Cursor AI**: Intelligent code completion and assistance
- **Role-based AI Rules**: Customized AI behavior per team role
- **Automated Code Review**: AI-powered quality checks
- **Smart Documentation**: Auto-generated and maintained docs

## How to Chat with Cursor AI Using Role Rules

### Using Role Rules with @ Mentions

Directly reference role-specific rules in your conversations using the "@" mention system:

1. **Reference specific role rules** using `@rule-name` format
2. **Combine multiple roles** in a single conversation
3. **Let AI automatically apply** the appropriate guidelines

### Effective Prompting Strategies

#### Role-Specific Prompts with @ Mentions

**For Architecture Solution Expert:**
```
"@architecture-solution-expert help me design a scalable microservices architecture for user authentication. Consider security, performance, and maintainability."
```

**For Backend Developer:**
```
"@backend-developer implement a RESTful API for user management with proper error handling and security measures."
```

**For Frontend Developer:**
```
"@frontend-developer create a responsive login component using React with accessibility features and proper form validation."
```

**For Multiple Roles:**
```
"@architecture-solution-expert @backend-developer design the overall system architecture and then implement the user authentication API."
```

#### General Best Practices

1. **Use @ Mentions for Role Context**:
   - Start prompts with `@role-name` to activate specific guidelines
   - Combine multiple roles: `@role1 @role2` for cross-functional tasks
   - Let AI automatically apply role-specific best practices

2. **Leverage Rule Context**:
   - Rules are automatically applied when using @ mentions
   - AI will follow role-specific coding standards
   - Security and quality requirements are built-in

3. **Request Role-Appropriate Output**:
   - `@architecture-solution-expert` for system design and diagrams
   - `@backend-developer` for API documentation and server logic
   - `@frontend-developer` for UI/UX patterns and components

#### Sample Conversation Flows

**Code Review Request:**
```
"@lead-developer review this authentication code. Focus on code quality, security, and maintainability."
```

**Problem Solving:**
```
"@qa-quality-assurance design comprehensive test cases for the user authentication flow."
```

**Documentation Request:**
```
"@business-analyst create clear requirements documentation for the new payment feature."
```

**Cross-Role Collaboration:**
```
"@project-manager @lead-developer help me plan the sprint and identify technical risks for the new feature."
```

### Advanced AI Usage

#### Multi-Role Collaboration
Use multiple @ mentions for comprehensive solutions:
```
"@backend-developer @frontend-developer design the API and show how to integrate it on the client side."
```

#### Available Role Mentions
- `@architecture-solution-expert` - System design and architecture
- `@project-manager` - Project planning and coordination  
- `@lead-developer` - Technical leadership and code review
- `@backend-developer` - Server-side development and APIs
- `@frontend-developer` - UI/UX and client-side development
- `@multiplatform-developer` - Cross-platform solutions
- `@business-analyst` - Requirements and business logic
- `@qc-quality-control` - Code quality and standards
- `@qa-quality-assurance` - Testing strategy and automation
- `@tester` - Test execution and validation

#### Quality-Focused Prompts
```
"@qc-quality-control review this implementation for standards compliance."
"@qa-quality-assurance create a testing strategy for this new feature."
```

## License

MIT License - See [LICENSE](LICENSE) for details.
