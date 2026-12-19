# System Requirements Specification
## Secure Student Management System (SSMS)

### 1. Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| FR-01 | User Authentication | The system shall allow registered users to log in using a username and password. |
| FR-02 | User Logout | The system shall allow authenticated users to log out securely. |
| FR-03 | User Account Management | The administrator shall be able to create, view, and manage user accounts. |
| FR-04 | Account Activation | The administrator shall be able to activate or deactivate user accounts. |
| FR-05 | Student Registration | The administrator shall be able to create student records. |
| FR-06 | Student Record Viewing | Authorized users shall be able to view student information according to their assigned role. |
| FR-07 | Student Record Updating | The administrator shall be able to update existing student records. |
| FR-08 | Student Record Deletion | The administrator shall be able to delete student records. |
| FR-09 | Student Search | Authorized users shall be able to search for students using permitted search fields, such as registration number and name. |
| FR-10 | Role-Based Access | The system shall enforce different permissions for administrators and regular users. |
| FR-11 | Restricted Information Access | Regular users shall only be able to access basic academic information. |
| FR-12 | Administrator Information Access | Administrators shall be able to access all student information. |
| FR-13 | Password Change | Authenticated users shall be able to change their own passwords securely. |
| FR-14 | Audit Logging | The system shall record important activities, including authentication events and student-record modifications. |
| FR-15 | Audit Log Viewing | Administrators shall be able to view recorded audit activities. |
| FR-16 | Academic Status Management | The administrator shall be able to assign and update a student's academic status using predefined values: Active, Graduated, Withdrawn, and Suspended. |

### 2. Nonfunctional Requirements

| ID | Category | Requirement |
|---|---|---|
| NFR-01 | Security | Passwords shall never be stored in plaintext. |
| NFR-02 | Security | The system shall enforce server-side authentication and authorization. |
| NFR-03 | Security | Database operations shall use parameterized queries or equivalent safe database-access mechanisms. |
| NFR-04 | Security | The system shall validate user input on the server side. |
| NFR-05 | Security | The application shall implement CSRF protection for relevant state-changing requests. |
| NFR-06 | Security | Authenticated sessions shall be managed securely. |
| NFR-07 | Usability | The interface shall be understandable and consistent for institutional personnel. |
| NFR-08 | Maintainability | The application shall use a modular structure that supports future modifications. |
| NFR-09 | Reliability | The application shall handle invalid requests and unexpected errors without exposing sensitive technical information. |
| NFR-10 | Portability | The application shall be deployable on a computer with a compatible Java runtime and the required dependencies. |
| NFR-11 | Performance | Common operations, such as login, student search, and record viewing, should respond within a reasonable time under the expected academic prototype workload. |
| NFR-12 | Data Integrity | The system shall enforce appropriate database constraints to maintain consistent student and user records. |

### 3. Security Requirements

| ID | Requirement |
|---|---|
| SR-01 | Passwords shall be hashed using BCrypt before storage. |
| SR-02 | User permissions shall be enforced using role-based access control (RBAC). |
| SR-03 | Only administrators shall be able to create user accounts. |
| SR-04 | Regular users shall not be able to create, update, or delete student records. |
| SR-05 | Regular users shall not be able to access date of birth, email, or phone number fields. |
| SR-06 | Unauthorized requests to protected resources shall be rejected by the server. |
| SR-07 | SQL injection risks shall be mitigated through parameterized database access. |
| SR-08 | CSRF protection shall be enabled for applicable state-changing operations. |
| SR-09 | Important activities shall be recorded in audit logs without storing passwords or other authentication secrets. |
| SR-10 | Deactivated accounts shall not be permitted to authenticate. |
| SR-11 | Regular users shall be permitted to view academic status but shall not be permitted to modify it. |

### 4. Assumptions and Constraints

- The application is designed for a hypothetical educational institution.
- The initial version is an academic prototype and uses fictional student information.
- The system has two roles: Administrator and Regular User.
- Regular users represent authorized institutional employees, not students.
- User accounts are created by administrators; public registration is not available.
- The initial application does not provide student self-service accounts.
- The application uses Java, Spring Boot, Spring Security, Spring JDBC, PostgreSQL, Thymeleaf, Bootstrap, and Maven.
- The project will be developed and tested using a local development environment before any future deployment.
- Institutional policies, real student records, and production deployment requirements are outside the initial project assumptions.