# Contributing Guidelines

Thank you for contributing to the Secure Student Management System (SSMS).

These guidelines establish a consistent workflow for collaboration, code quality, documentation, and project security.

## 1. Branch Strategy

The project uses the following branch structure:

- `main`: Stable versions of the project. Changes must be submitted through Pull Requests.
- `develop`: Integration branch for features, fixes, and documentation.
- Feature branches: Used for individual tasks and contributions.

### Branch Naming Convention

Use descriptive branch names with the following prefixes:

| Prefix | Purpose | Example |
|---|---|---|
| `feature/` | New functionality | `feature/authentication` |
| `fix/` | Bug fixes | `fix/login-validation` |
| `security/` | Security improvements | `security/csrf-protection` |
| `docs/` | Documentation | `docs/chapter-1` |
| `test/` | Testing | `test/authentication-tests` |

## 2. Development Workflow

1. Obtain the latest changes from `develop`.
2. Create a separate branch for your assigned task.
3. Implement your changes.
4. Test your work before submitting it.
5. Commit your changes with a meaningful message.
6. Push your branch to GitHub.
7. Open a Pull Request targeting `develop`.
8. Respond to review comments and make requested corrections.
9. Wait for approval before merging.

Contributors should not directly push changes to `main` or `develop` once the collaborative workflow is established.

## 3. Commit Message Convention

Write short, descriptive commit messages.

Examples:

- `feat: implement user authentication`
- `feat: add student registration`
- `fix: correct login validation`
- `security: enforce role-based access`
- `docs: add chapter one`
- `test: add authentication test cases`
- `chore: update project configuration`

## 4. Pull Request Requirements

Every Pull Request should:

- Have a clear title and description.
- Explain what was changed and why.
- Reference the related task or issue when applicable.
- Include relevant screenshots for interface changes.
- Include test results where applicable.
- Avoid unrelated changes.
- Address review feedback before merging.

## 5. Code Quality

Contributors should:

- Write readable and maintainable code.
- Use meaningful class, method, and variable names.
- Avoid unnecessary duplication.
- Validate user input on the server.
- Use parameterized database queries.
- Follow the agreed project architecture.
- Test changes before submitting them.

## 6. Security Requirements

Never commit:

- Real student information.
- Passwords or password hashes from real accounts.
- Database credentials.
- API keys, access tokens, or private keys.
- Private institutional information.

All project demonstrations and tests must use fictional or anonymized data.

Report security concerns privately to the project lead rather than publishing sensitive details in an issue.

## 7. Documentation

Significant features and design decisions should be documented.

Contributors responsible for documentation should ensure that their work is accurate, consistent, and supported by actual implementation or research.

Do not invent test results, institutional interviews, or implementation claims.

## 8. Review and Integration

The project lead coordinates integration and reviews submitted contributions.

A Pull Request may be:

- Approved and merged.
- Returned for corrections.
- Rejected if it does not meet project requirements.

All contributors are expected to understand the overall system, not only their assigned modules.

---

Thank you for helping build a secure and maintainable Student Management System.