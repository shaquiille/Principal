# CLAUDE.md - AI Assistant Guide for Principal Repository

> Last Updated: 2025-11-17
> This document serves as a comprehensive guide for AI assistants working with the Principal codebase.

## Table of Contents
1. [Project Overview](#project-overview)
2. [Repository Structure](#repository-structure)
3. [Development Workflow](#development-workflow)
4. [Code Conventions](#code-conventions)
5. [Git Workflow](#git-workflow)
6. [Testing Guidelines](#testing-guidelines)
7. [Documentation Standards](#documentation-standards)
8. [AI Assistant Guidelines](#ai-assistant-guidelines)

---

## Project Overview

### About Principal
**Status**: New Project (Repository initialized)

This repository is currently in its initial stage. As the project develops, this section should be updated with:
- Project purpose and goals
- Key features and functionality
- Technology stack and dependencies
- Architecture overview
- Team structure and contacts

### Quick Start
```bash
# Clone the repository
git clone <repository-url>
cd Principal

# Install dependencies (once package.json is created)
# npm install / pip install -r requirements.txt / etc.

# Run the project (update as needed)
# npm start / python main.py / etc.
```

---

## Repository Structure

### Current Status
The repository is currently empty. As the project develops, maintain the following structure:

### Recommended Structure
```
Principal/
├── .github/              # GitHub workflows, issue templates, PR templates
│   ├── workflows/        # CI/CD pipelines
│   └── ISSUE_TEMPLATE/   # Issue templates
├── docs/                 # Project documentation
│   ├── architecture/     # Architecture decision records (ADRs)
│   ├── api/             # API documentation
│   └── guides/          # Development guides
├── src/                 # Source code (adjust based on language)
│   ├── core/           # Core business logic
│   ├── utils/          # Utility functions
│   ├── config/         # Configuration files
│   └── tests/          # Unit and integration tests
├── scripts/            # Build, deployment, and utility scripts
├── tests/              # Test files (if not in src/)
├── .gitignore          # Git ignore patterns
├── README.md           # Project overview and setup instructions
├── CLAUDE.md           # This file - AI assistant guide
├── CONTRIBUTING.md     # Contribution guidelines
└── LICENSE             # Project license

```

### File Naming Conventions
- Use lowercase with hyphens for directories: `my-component/`
- Follow language-specific conventions for files:
  - JavaScript/TypeScript: `camelCase.js`, `PascalCase.tsx` for components
  - Python: `snake_case.py`
  - Go: `lowercase.go`
- Test files: `*.test.js`, `*_test.py`, `*_test.go` (based on language)

---

## Development Workflow

### Environment Setup
```bash
# 1. Check out a new branch for your feature
git checkout -b feature/your-feature-name

# 2. Install dependencies (update based on project type)
# [To be filled in as project develops]

# 3. Run development server
# [To be filled in as project develops]

# 4. Run tests
# [To be filled in as project develops]
```

### Development Process
1. **Understand the Issue**: Read the issue/task description carefully
2. **Plan the Implementation**: Break down complex tasks into smaller steps
3. **Write Tests First** (TDD approach when applicable)
4. **Implement the Feature**: Follow code conventions and best practices
5. **Run Tests**: Ensure all tests pass
6. **Document Changes**: Update relevant documentation
7. **Commit Changes**: Use conventional commit messages
8. **Push and Create PR**: Push to feature branch and create pull request

### Common Commands
```bash
# Development (update as needed)
# npm run dev
# python manage.py runserver
# go run main.go

# Testing (update as needed)
# npm test
# pytest
# go test ./...

# Linting (update as needed)
# npm run lint
# flake8 .
# golangci-lint run

# Build (update as needed)
# npm run build
# python setup.py build
# go build
```

---

## Code Conventions

### General Principles
- **KISS (Keep It Simple, Stupid)**: Write simple, readable code
- **DRY (Don't Repeat Yourself)**: Extract common functionality
- **YAGNI (You Aren't Gonna Need It)**: Don't add unnecessary features
- **Single Responsibility**: Each function/class should do one thing well
- **Meaningful Names**: Use descriptive variable and function names

### Code Style
Update this section based on the project's language and style guide:

#### JavaScript/TypeScript
```javascript
// Use const by default, let when reassignment needed
const userName = 'Alice';
let counter = 0;

// Use arrow functions for callbacks
const numbers = [1, 2, 3].map(n => n * 2);

// Use async/await over promises
async function fetchData() {
  try {
    const response = await fetch(url);
    return await response.json();
  } catch (error) {
    console.error('Fetch failed:', error);
  }
}

// Destructure objects and arrays
const { name, age } = user;
const [first, ...rest] = items;
```

#### Python
```python
# Follow PEP 8 style guide
# Use type hints
def calculate_total(items: list[Item]) -> float:
    """Calculate the total price of items.

    Args:
        items: List of Item objects

    Returns:
        Total price as float
    """
    return sum(item.price for item in items)

# Use list comprehensions when appropriate
squared = [x**2 for x in range(10)]

# Use context managers for resources
with open('file.txt', 'r') as f:
    content = f.read()
```

### Error Handling
- Always handle errors gracefully
- Provide meaningful error messages
- Log errors appropriately
- Don't expose sensitive information in error messages

### Comments and Documentation
- Write self-documenting code with clear names
- Add comments for complex logic or non-obvious decisions
- Document public APIs with docstrings/JSDoc
- Keep comments up-to-date with code changes

---

## Git Workflow

### Branch Naming
Follow these conventions for branch names:
- `feature/description` - New features
- `fix/description` - Bug fixes
- `docs/description` - Documentation updates
- `refactor/description` - Code refactoring
- `test/description` - Test additions or modifications
- `chore/description` - Maintenance tasks

### Commit Messages
Follow the Conventional Commits specification:

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, missing semicolons, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Examples**:
```bash
git commit -m "feat(auth): add user login functionality"
git commit -m "fix(api): resolve timeout issue in data fetch"
git commit -m "docs(readme): update installation instructions"
```

### Pull Request Process
1. Create a descriptive PR title following commit message conventions
2. Fill out the PR template with:
   - Summary of changes
   - Related issue numbers
   - Testing performed
   - Screenshots (if UI changes)
3. Request review from relevant team members
4. Address review comments promptly
5. Ensure CI/CD checks pass before merging

---

## Testing Guidelines

### Testing Philosophy
- Write tests for all new features
- Maintain high test coverage (aim for 80%+)
- Write tests that are:
  - **Fast**: Tests should run quickly
  - **Independent**: Tests shouldn't depend on each other
  - **Repeatable**: Tests should give consistent results
  - **Self-validating**: Tests should have clear pass/fail
  - **Timely**: Write tests before or with the code

### Test Structure
```
# Arrange - Set up test data and conditions
# Act - Execute the code being tested
# Assert - Verify the results
```

### Types of Tests
1. **Unit Tests**: Test individual functions/methods in isolation
2. **Integration Tests**: Test interaction between components
3. **End-to-End Tests**: Test complete user workflows
4. **Performance Tests**: Test system performance under load

### Test Naming
- Use descriptive test names that explain what is being tested
- Follow pattern: `test_<what>_<condition>_<expected_result>`
- Examples:
  - `test_user_login_with_valid_credentials_succeeds`
  - `test_calculate_total_with_empty_cart_returns_zero`

---

## Documentation Standards

### README.md
The README should include:
- Project title and description
- Prerequisites and installation instructions
- Usage examples
- Configuration options
- Contributing guidelines link
- License information

### Code Documentation
- Document all public APIs
- Include parameter types and return values
- Provide usage examples for complex functions
- Document any assumptions or limitations

### Architecture Documentation
- Create Architecture Decision Records (ADRs) for significant decisions
- Document system architecture with diagrams
- Maintain API documentation (OpenAPI/Swagger for REST APIs)
- Keep documentation close to the code when possible

---

## AI Assistant Guidelines

### When Working on This Codebase

#### 1. Always Start by Understanding Context
- Read relevant documentation before making changes
- Review existing code patterns and conventions
- Check for similar implementations in the codebase
- Understand the problem before proposing solutions

#### 2. Plan Before Implementing
- Break down complex tasks into smaller steps
- Use the TodoWrite tool to track progress
- Consider edge cases and error scenarios
- Think about testing requirements

#### 3. Follow Existing Patterns
- Match the existing code style and structure
- Use the same libraries and frameworks already in use
- Follow established naming conventions
- Maintain consistency with existing architecture

#### 4. Prioritize Code Quality
- Write clean, readable, maintainable code
- Avoid premature optimization
- Refactor when necessary, but carefully
- Consider performance implications

#### 5. Test Thoroughly
- Write tests for new functionality
- Update existing tests when modifying code
- Run the full test suite before committing
- Test edge cases and error conditions

#### 6. Document Changes
- Update relevant documentation
- Add comments for complex logic
- Update this CLAUDE.md if conventions change
- Include examples in documentation

#### 7. Security Considerations
- Never commit secrets or credentials
- Validate and sanitize user input
- Follow OWASP security guidelines
- Be aware of common vulnerabilities:
  - SQL Injection
  - XSS (Cross-Site Scripting)
  - CSRF (Cross-Site Request Forgery)
  - Authentication/Authorization issues
  - Dependency vulnerabilities

#### 8. Git Best Practices
- Make atomic commits (one logical change per commit)
- Write clear commit messages
- Keep commits focused and small
- Don't commit commented-out code or debug statements
- Review changes before committing

#### 9. Communication
- Ask clarifying questions when requirements are unclear
- Explain your reasoning for technical decisions
- Be transparent about limitations or uncertainties
- Suggest alternatives when appropriate

#### 10. Continuous Learning
- Learn from code reviews and feedback
- Stay updated with project conventions
- Understand the domain and business logic
- Keep this document updated as the project evolves

### Common Pitfalls to Avoid
- ❌ Making changes without understanding the existing codebase
- ❌ Introducing breaking changes without proper migration paths
- ❌ Ignoring error handling and edge cases
- ❌ Writing code without tests
- ❌ Committing without running tests
- ❌ Using outdated or deprecated APIs
- ❌ Hardcoding values that should be configurable
- ❌ Creating tight coupling between components
- ❌ Ignoring performance implications
- ❌ Not documenting complex logic

### Helpful Commands for Analysis
```bash
# Find files by pattern
find . -name "*.js" -o -name "*.py"

# Search for specific code patterns
grep -r "function_name" src/

# Check file structure
tree -L 3 -I 'node_modules|__pycache__|.git'

# View recent changes
git log --oneline -10

# Check what's changed
git diff

# View file history
git log -p filename
```

---

## Updating This Document

This document should be treated as a living guide that evolves with the project. When updating:

1. **Keep it Current**: Update as conventions and practices change
2. **Be Specific**: Provide concrete examples, not just abstract principles
3. **Stay Organized**: Maintain the existing structure
4. **Update the Date**: Change the "Last Updated" date at the top
5. **Document Major Changes**: Add a changelog section if needed

### Changelog
- **2025-11-17**: Initial creation - comprehensive AI assistant guide for new repository

---

## Additional Resources

### Internal Documentation
- [README.md](./README.md) - Project overview and setup (to be created)
- [CONTRIBUTING.md](./CONTRIBUTING.md) - Contribution guidelines (to be created)
- [docs/](./docs/) - Detailed documentation (to be created)

### External Resources
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [OWASP Top 10](https://owasp.org/www-project-top-ten/)
- [Clean Code Principles](https://github.com/ryanmcdermott/clean-code-javascript)

---

**Note**: This document was created for a new repository. As the Principal project develops, update this guide with specific information about:
- Actual technology stack
- Real project structure
- Specific dependencies and tools
- Actual development commands
- Team-specific conventions
- Project-specific guidelines

Keep this document up-to-date to ensure all AI assistants have accurate, helpful guidance when working with this codebase.
