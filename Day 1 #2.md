# Day 01 – Role-Based Access Control & Administrative Units

## 1. Project Overview

On Day 01, I expanded the Identity and Access Management (IAM) infrastructure established for Mone General Hospital (MGH) by implementing Role-Based Access Control (RBAC), Administrative Units (AU), and delegated administration within Microsoft Entra ID.

The primary focus was to enforce the Principle of Least Privilege (PoLP) by restricting administrative permissions to a designated set of users rather than granting unnecessary tenant-wide access.

I validated these security controls through successful and unsuccessful password reset attempts and reviewed Microsoft Entra audit logs to verify administrative activity.

## 2. Lab Objectives

- Create and configure an Administrative Unit within Microsoft Entra ID.
- Provision standard user identities for authorization testing.
- Assign the Helpdesk Administrator role.
- Implement Administrative Unit-scoped RBAC.
- Remove unnecessary tenant-wide administrative permissions.
- Enforce the Principle of Least Privilege.
- Validate delegated administrative permissions through positive and negative testing.
- Investigate administrative activity using Microsoft Entra audit logs.
- Document authorization failures and successful administrative operations.

## 3. Lab Environment

| Component | Configuration |
|---|---|
| Organization | Mone General Hospital (MGH) |
| Identity Provider | Microsoft Entra ID |
| License | Microsoft Entra ID P2 |
| Administrative Unit | MGH-IAM-Lab |
| Access Control Model | Role-Based Access Control |
| Monitoring | Microsoft Entra Audit Logs |

### User Identities

| User | Role | Responsibility |
|---|---|---|
| Mr. Eads | Global Administrator | Tenant administration and user provisioning |
| Marc Jacobs | Privileged Role Administrator | Administrative role assignments |
| Liam Frank | Helpdesk Administrator | Scoped user support |
| Mike Smith | Standard User | Authorized password reset target |
| Susan Kline | Standard User | Unauthorized password reset target |

## 4. Technical Concepts

### Role-Based Access Control (RBAC)

RBAC is an authorization model that assigns permissions to identities based on their designated roles and organizational responsibilities.

I implemented RBAC to ensure administrative users received permissions appropriate to their responsibilities without granting unnecessary privileges.

### Administrative Units (AU)

Administrative Units are Microsoft Entra ID containers used to restrict the management scope of supported administrative roles to designated directory objects.

I configured an Administrative Unit to establish a logical administrative boundary between users Liam Frank was authorized to manage and users outside his assigned scope.

Administrative Units restrict administrative operations but do not automatically prevent users from viewing other directory objects.

### Principle of Least Privilege (PoLP)

The Principle of Least Privilege ensures identities receive only the permissions necessary to perform their assigned responsibilities.

I enforced this principle by replacing Liam Frank's tenant-wide Helpdesk Administrator assignment with an Administrative Unit-scoped assignment.

### Delegated Administration

Delegated administration distributes specific administrative responsibilities without requiring Global Administrator privileges.

This approach allows organizations to separate routine helpdesk operations from higher-level identity administration.

### Privileged Role Administrator (PRA)

The Privileged Role Administrator manages Microsoft Entra role assignments and related privileged access configurations.

This role does not independently grant unrestricted user-management permissions.

### Helpdesk Administrator

The Helpdesk Administrator role provides limited administrative capabilities, including resetting passwords for supported user accounts.

When assigned at the Administrative Unit level, these capabilities are restricted to supported objects within that administrative scope.

### Authentication vs. Authorization

Authentication verifies an identity, while authorization determines which resources and administrative operations that identity is permitted to access.

This lab primarily focused on authorization by testing whether an authenticated administrator possessed the necessary permissions to perform specific operations.

## 5. Implementation Process

### Step 1 – User Provisioning

Using the Global Administrator account, I created two standard user identities:

- Mike Smith
- Susan Kline

These accounts served as controlled test identities for validating administrative permissions.

### Step 2 – Administrative Unit Configuration

I created an Administrative Unit named **MGH-IAM-Lab** within Microsoft Entra ID.

I added Mike Smith to the Administrative Unit while leaving Susan Kline outside its membership.

This configuration established two distinct authorization testing scenarios.

### Step 3 – Administrative Role Assignment

Using the Privileged Role Administrator account, I assigned Liam Frank the Helpdesk Administrator role.

I initially reviewed the tenant-wide role assignment before transitioning to a restricted Administrative Unit-scoped configuration.

### Step 4 – Scoped RBAC Implementation

I assigned Liam Frank the Helpdesk Administrator role specifically within MGH-IAM-Lab and removed the tenant-wide assignment.

This configuration limited his delegated user-management responsibilities to supported users within the Administrative Unit.

### Step 5 – Authorization Testing

I authenticated as Liam Frank and attempted password resets against both standard user accounts.

Mike Smith was within the assigned administrative scope, while Susan Kline was outside the assigned scope.

This allowed me to validate whether Microsoft Entra ID correctly enforced the configured authorization boundary.

### Step 6 – Audit Log Investigation

I navigated to Microsoft Entra audit logs and filtered administrative activity to investigate password reset operations.

I reviewed the initiating identity, target identity, operation type, timestamp, and result to verify the successful administrative operation.

## 6. Testing and Validation

| Test | Expected Result | Actual Result |
|---|---|---|
| Helpdesk Administrator role assignment | Role assigned | Successful |
| Administrative Unit membership | Mike Smith included | Successful |
| Tenant-wide role removal | Administrative scope restricted | Successful |
| Reset Mike Smith's password | Access permitted | Successful |
| Reset Susan Kline's password | Access denied | Denied |
| Audit log investigation | Successful reset recorded | Verified |

### Positive Authorization Test

Liam Frank successfully reset Mike Smith's password because Mike was a member of the Administrative Unit within Liam's assigned administrative scope.

### Negative Authorization Test

Liam Frank attempted to reset Susan Kline's password but received an administrative privilege error.

Microsoft Entra ID prevented the operation because Susan was outside Liam's assigned administrative scope.

The denial demonstrated that successful authentication does not automatically grant authorization to perform administrative operations.

## 7. Security Risks and Mitigation

| Security Risk | Implemented Control |
|---|---|
| Excessive administrative permissions | Administrative Unit-scoped RBAC |
| Unnecessary tenant-wide access | Removal of tenant-wide role assignment |
| Unauthorized password resets | Restricted administrative scope |
| Privilege misuse | Delegated administration |
| Lack of administrative accountability | Microsoft Entra audit logs |
| Excessive reliance on Global Administrators | Separation of administrative responsibilities |

## 8. Evidence and Documentation

The following evidence documents the implementation and validation of the Day 01 security controls:

- Microsoft Entra user identities.
- Administrative Unit creation and configuration.
- Helpdesk Administrator role assignments.
- Administrative Unit membership.
- Removal of tenant-wide administrative permissions.
- Successful password reset.
- Unauthorized password reset denial.
- Microsoft Entra audit log investigation.
- Redacted audit log CSV export.

Screenshots are organized chronologically and provided as individual PDF files.

## 9. Lab Limitations

- Testing was conducted within a controlled, fictional healthcare environment.
- Authorization testing focused on administrative password reset operations.
- The unsuccessful password reset was verified through the Microsoft Entra portal error message.
- The successful password reset was independently verified through audit logs.
- Administrative Unit membership was used to restrict management permissions, not directory visibility.

## 10. Key Takeaways

Through this lab, I gained hands-on experience implementing and validating identity authorization controls within Microsoft Entra ID.

I demonstrated how organizations can delegate administrative responsibilities, restrict excessive privileges, and enforce the Principle of Least Privilege through scoped RBAC and Administrative Units.

I also developed practical experience investigating authorization failures, validating administrative permissions, and reviewing audit logs to support security monitoring and administrative accountability.

These controls establish the foundation for a more secure identity infrastructure as Mone General Hospital progresses toward stronger authentication, application access management, and identity governance.
