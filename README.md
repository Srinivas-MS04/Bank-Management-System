# Bank-Management-System
A web-based Bank Management System built with Spring Boot, Spring MVC, Spring Data JPA (Hibernate), MySQL, JSP, CSS, and JavaScript, supporting full CRUD operations for managing SAVINGS and CURRENT bank accounts.
Core Features: Create new bank accounts, view all accounts sorted by ID, update existing account details (accountNumber, holderName, accountType, balance), and delete accounts with confirmation prompts and flash error messages.

Architecture:

Model (Bank): JPA entity mapped to the bank_accounts table in MySQL with automatic whitespace trimming on account numbers and holder names.

Repository (BankRepository): Spring Data JpaRepository interface handling database persistence and ordered queries.

Controller (BankController): Spring MVC controller handling GET and POST routes and forwarding/redirecting to JSP views.

Frontend (bank.jsp, accounts.jsp, bank.css): Styled JSP pages with responsive action buttons, client-side balance validation, and clean form/table alignment.
