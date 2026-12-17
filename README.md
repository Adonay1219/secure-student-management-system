# Secure Student Management System (SSMS)

A secure, web-based application for managing student information and controlling access to sensitive academic records.

## 1. Project Overview

The Secure Student Management System (SSMS) is a Software Security course project designed to demonstrate how security principles can be applied in the development of a student information management application.

The system will provide authorized institutional personnel with a centralized platform for managing and accessing student records while protecting sensitive information against unauthorized access and common web application security threats.

The initial version is an academic prototype built around a hypothetical educational institution. It will use fictional student data.

## 2. Objectives

### General Objective

To design and develop a secure web-based student management system that protects student information through authentication, role-based access control, input validation, and other appropriate security mechanisms.

### Specific Objectives

- Implement secure user authentication.
- Establish administrator and regular-user roles with different permissions.
- Enable authorized administrators to create, view, update, and delete student records.
- Allow regular users to access only permitted student information.
- Protect sensitive information against unauthorized access.
- Apply secure database interaction and input validation practices.
- Maintain audit records of important system activities.
- Evaluate the application through functional and security testing.

## 3. Intended Users

The initial version will support two categories of institutional personnel:

**Administrator**
- Manage user accounts.
- Create, view, update, and delete student records.
- Access administrative functions.
- Review system audit logs.

**Regular User**
- Log in and log out.
- Search and view permitted student records.
- Change their own password.
- Access only the functions allowed by their role.

Student accounts and a student self-service portal are outside the initial project scope.

## 4. Planned Technology Stack

| Component | Technology |
|---|---|
| Programming language | Java (JDK 21) |
| Backend framework | Spring Boot |
| Security framework | Spring Security |
| Database | PostgreSQL |
| Database access | Spring JDBC |
| Frontend | Thymeleaf, HTML, CSS, Bootstrap |
| Build tool | Maven |
| Development environment | Visual Studio Code |
| Version control | Git and GitHub |

## 5. Planned Security Features

- Password hashing using BCrypt.
- Authentication and role-based authorization.
- Server-side input validation.
- Parameterized database queries.
- Cross-Site Request Forgery (CSRF) protection.
- Secure session management.
- Audit logging of important activities.
- Restricted access to sensitive student information.

## 6. Project Structure

```text
secure-student-management-system/
├── docs/
│   ├── proposal/
│   ├── chapter-1/
│   ├── chapter-2/
│   ├── chapter-3/
│   ├── chapter-4/
│   ├── chapter-5/
│   └── chapter-6/
├── diagrams/
├── evidence/
│   ├── functional/
│   └── security/
├── database/
├── src/
├── .gitignore
└── README.md
```

## 7. Project Scope

The initial release will focus on secure authentication, user-role management, student-record management, controlled information access, and security evaluation.

Advanced institutional features such as student self-service, course registration, attendance management, grading, and fee management may be considered in future versions.

## 8. Development and Collaboration

The project will be developed incrementally using Git and GitHub.

Contributors are expected to:
- Work on assigned tasks using separate branches.
- Submit changes through Pull Requests.
- Review and test changes before integration.
- Document significant implementation and security decisions.

The `main` branch will contain stable project versions, while `develop` will be used for integration and testing.

## 9. Academic Context

This project is developed as part of the Software Security course. Its purpose is to demonstrate the application of secure software development principles through the design, implementation, and evaluation of a practical web application.

---

**Project Status:** Initial preparation and planning.
