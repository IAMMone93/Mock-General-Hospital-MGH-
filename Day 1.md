# Day 01 — Microsoft Entra ID Identity Administration, RBAC & Administrative Units


The objective of Day 01 was to implement granular identity administration and authorization controls within Mone General Hospital.

Building upon the foundational infrastructure established during Day 00, I configured Administrative Units (AUs), Role-Based Access Control (RBAC), and delegated administrative permissions to enforce the Principle of Least Privilege (PoLP).

I performed positive and negative authorization testing to validate administrative boundaries and reviewed audit logs to verify administrative activity.

---

## 1. Lab Objectives

- Provision additional organizational user identities.
- Establish an Administrative Unit within Microsoft Entra ID.
- Configure Administrative Unit membership.
- Assign the Helpdesk Administrator role.
- Compare directory-wide and Administrative Unit-scoped permissions.
- Implement delegated identity administration.
- Enforce the Principle of Least Privilege (PoLP).
- Establish Separation of Duties (SoD).
- Perform authorized and unauthorized password reset testing.
- Validate administrative authorization boundaries.
- Review Microsoft Entra audit logs.
- Document administrative configurations and authorization test results.

---

## 2. Technical Environment

- **Organization:** Mone General Hospital (MGH)
- **Industry:** Healthcare
- **Environment:** Simulated Enterprise Environment
- **Identity Provider (IdP):** Microsoft Entra ID
- **Cloud Platform:** Microsoft Azure
- **Identity License:** Microsoft Entra ID P2 Trial
- **Global Administrator (GA):** Mr. Eads
- **Privileged Role Administrator (PRA):** Marc Jacobs
- **Helpdesk Administrator (HDA):** Liam Frank
- **Standard Test Users:** Mike Smith and Susan Kline
- **Administrative Unit:** MGH-IAM-Lab
- **Access Control Model:** Role-Based Access Control (RBAC)
- **Security Principles:** Principle of Least Privilege and Separation of Duties
- **Security Monitoring:** Microsoft Entra Audit Logs
- **Project Focus:** Identity Administration and Authorization

---

## 3. Implementation Process

### Step 1 — Administrative Role and Permission Validation

I reviewed the administrative role assignments established during Day 00 to verify the existing authorization structure within the MGH tenant.

Marc Jacobs possessed the Privileged Role Administrator role, which allowed him to manage Microsoft Entra directory role assignments.

Liam Frank initially possessed no administrative directory roles, providing a baseline identity for delegated administration testing.

I examined the differences between Global Administrator and Privileged Role Administrator permissions to understand how administrative responsibilities are distributed across Microsoft Entra ID.

Although Marc possessed privileged role management capabilities, his existing role did not directly grant standard user creation permissions.

This demonstrated that administrative privileges are determined by the permissions associated with an assigned role rather than administrative status alone.

### Step 2 — User Provisioning and Identity Administration

Using the Global Administrator account, I provisioned two additional standard user identities within the MGH tenant.

These identities were created to simulate employees operating within different administrative boundaries.

| Identity | Assigned Role | Responsibility |
|---|---|---|
| Mr. Eads | Global Administrator | Tenant and identity administration |
| Marc Jacobs | Privileged Role Administrator | Administrative role management |
| Liam Frank | Helpdesk Administrator | Delegated password administration |
| Mike Smith | Standard User | In-scope authorization testing |
| Susan Kline | Standard User | Out-of-scope authorization testing |

Mike Smith and Susan Kline were provisioned as standard member identities without administrative directory roles.

These accounts provided controlled test subjects for validating the effectiveness of scoped administrative permissions.

### Step 3 — Administrative Unit Configuration

I created an Administrative Unit named **MGH-IAM-Lab** within Microsoft Entra ID.

An Administrative Unit is a directory container used to scope supported administrative roles to designated directory objects rather than granting administrative permissions across an entire organization.

The purpose of this configuration was to establish a logical administrative boundary for delegated identity management.

| Configuration | Value |
|---|---|
| Administrative Unit Name | MGH-IAM-Lab |
| Description | MGH-IAM-Lab 1 - IT administrative unit |
| Restricted Management | Disabled |
| In-Scope Test User | Mike Smith |
| Out-of-Scope Test User | Susan Kline |

This configuration simulated an enterprise environment where helpdesk personnel are responsible for managing designated employees rather than every identity within the organization.

### Step 4 — Administrative Unit Membership Configuration

I added Mike Smith to the MGH-IAM-Lab Administrative Unit while intentionally leaving Susan Kline outside the Administrative Unit.

This established two distinct authorization testing scenarios.

| User | Administrative Unit Membership | Expected Helpdesk Password Reset Access |
|---|---|---|
| Mike Smith | MGH-IAM-Lab | Authorized |
| Susan Kline | Outside MGH-IAM-Lab | Unauthorized |

Administrative Unit membership established the scope within which delegated administrative permissions would be evaluated.

Membership alone did not grant Mike Smith additional administrative privileges.

### Step 5 — Helpdesk Administrator Role Assignment

Using Marc Jacobs' Privileged Role Administrator account, I initially assigned the Helpdesk Administrator role to Liam Frank at the directory level.

The Helpdesk Administrator role provides supported password reset and helpdesk-related administrative capabilities.

A directory-level assignment would allow Liam to perform supported administrative operations against eligible users throughout the directory, subject to Microsoft Entra role restrictions.

I reviewed this assignment to understand the security implications of granting administrative permissions at an organizational scope.

Although directory-wide permissions may be appropriate for certain administrative responsibilities, they exceeded the intended scope of Liam's simulated helpdesk responsibilities.

### Step 6 — Scoped Role-Based Access Control Configuration

I assigned Liam Frank the Helpdesk Administrator role at the MGH-IAM-Lab Administrative Unit scope and removed his directory-wide Helpdesk Administrator assignment.

Following the configuration, I reviewed Liam's assigned roles to verify that his administrative permissions were restricted to the intended Administrative Unit.

| Configuration | Initial Assignment | Final Assignment |
|---|---|---|
| Administrative Role | Helpdesk Administrator | Helpdesk Administrator |
| Assignment Scope | Directory-wide | MGH-IAM-Lab |
| Directory-wide Assignment | Present | Removed |
| Administrative Reach | Eligible users across the directory | Eligible users within the Administrative Unit |

This configuration implemented scoped Role-Based Access Control and reduced unnecessary administrative privileges.

The administrative role determined which operations Liam could perform, while the Administrative Unit determined which directory objects those operations could apply to.

### Step 7 — Principle of Least Privilege and Separation of Duties

I implemented the Principle of Least Privilege by restricting Liam Frank's administrative permissions to the minimum scope required for his assigned responsibilities.

Rather than providing Global Administrator privileges or retaining directory-wide Helpdesk Administrator permissions, I delegated a specific administrative role within a defined administrative boundary.

I also established distinct administrative responsibilities across the configured identities.

| Administrative Identity | Responsibility |
|---|---|
| Mr. Eads | Tenant administration and user provisioning |
| Marc Jacobs | Administrative role assignment and management |
| Liam Frank | Scoped helpdesk administration |

This configuration demonstrated Separation of Duties by distributing administrative responsibilities across separate identities.

These controls help reduce excessive privileges, unauthorized administrative modifications, and the potential impact of a compromised helpdesk account.

### Step 8 — Positive Authorization Testing

I authenticated to Microsoft Entra ID using Liam Frank's account to validate the effectiveness of the scoped Helpdesk Administrator role.

I navigated to Mike Smith's user profile and initiated a password reset operation.

Because Mike Smith was a standard user within the MGH-IAM-Lab Administrative Unit, the operation was authorized and completed successfully.

| Test Attribute | Result |
|---|---|
| Administrative Identity | Liam Frank |
| Target Identity | Mike Smith |
| Assigned Role | Helpdesk Administrator |
| Assignment Scope | MGH-IAM-Lab |
| Requested Operation | Password Reset |
| Expected Result | Authorized |
| Actual Result | Successful |

This test verified that Liam could perform a supported administrative operation within his assigned administrative boundary.

### Step 9 — Negative Authorization Testing

I performed a second password reset test using Liam Frank's account against Susan Kline.

Unlike Mike Smith, Susan Kline was not a member of the MGH-IAM-Lab Administrative Unit.

When Liam attempted to reset Susan's password, Microsoft Entra ID rejected the operation because his administrative privileges did not extend to the target identity.

| Test Attribute | Result |
|---|---|
| Administrative Identity | Liam Frank |
| Target Identity | Susan Kline |
| Assigned Role | Helpdesk Administrator |
| Assignment Scope | MGH-IAM-Lab |
| Requested Operation | Password Reset |
| Expected Result | Denied |
| Actual Result | Denied |

This test validated that Administrative Unit-scoped RBAC prevented the delegated administrator from performing the tested administrative operation outside his authorized scope.

The test also demonstrated the distinction between authentication and authorization.

Although Liam successfully authenticated and could access the Microsoft Entra admin center, his authenticated session did not authorize him to perform every administrative operation.

### Step 10 — Administrative Visibility and Authorization Analysis

During authorization testing, I observed that Liam Frank could still view directory identities outside his assigned Administrative Unit.

However, visibility of those identities did not grant him permission to perform the tested administrative operation against them.

This demonstrated that a standard Administrative Unit is an administrative authorization boundary rather than a complete directory visibility or identity isolation boundary.

Understanding this distinction is important when designing delegated administration models because restricting administrative operations does not necessarily restrict access to basic directory information.

### Step 11 — Audit Log Analysis

I navigated to Microsoft Entra audit logs to investigate the administrative activity generated during password reset testing.

I filtered the audit logs to identify password reset operations and reviewed the recorded event associated with Liam Frank's successful password reset of Mike Smith.

| Audit Attribute | Recorded Value |
|---|---|
| Activity | Reset password (by admin) |
| Category | UserManagement |
| Initiated By | Liam Frank |
| Target Identity | Mike Smith |
| Status | Success |
| Event Date | December 4, 2026 |
| Event Time | 07:17:18 UTC |

I reviewed the administrative actor, target identity, operation type, timestamp, and recorded result to establish an audit trail for the successful administrative action.

The unsuccessful password reset attempt against Susan Kline was documented through the administrative portal's authorization error.

This exercise demonstrated how audit logs support administrative accountability, identity security investigations, and access-control validation.

---

## 4. Testing and Validation

| Configuration or Test | Result |
|---|---|
| Additional standard user identities | Provisioned |
| Administrative Unit | Created |
| Mike Smith Administrative Unit membership | Configured |
| Susan Kline excluded from Administrative Unit | Verified |
| Directory-wide Helpdesk Administrator assignment | Initially configured |
| Administrative Unit-scoped role assignment | Configured |
| Directory-wide Helpdesk Administrator assignment | Removed |
| Principle of Least Privilege | Implemented through scoped RBAC |
| Separation of Duties | Demonstrated |
| Mike Smith password reset | Successful |
| Susan Kline password reset | Denied |
| Administrative authorization boundary | Validated |
| Successful password reset audit event | Verified |
| Unauthorized password reset portal error | Documented |

---

## 5. Security Controls and Risk Mitigation

| Security Risk | Implemented Control |
|---|---|
| Excessive administrative privileges | Principle of Least Privilege |
| Unnecessary directory-wide permissions | Administrative Unit-scoped RBAC |
| Unauthorized password resets | Scoped Helpdesk Administrator permissions |
| Concentration of administrative responsibilities | Separation of Duties |
| Administrative access outside assigned responsibilities | Administrative Unit boundaries |
| Potential impact of compromised helpdesk credentials | Restricted administrative scope |
| Unauthorized identity modifications | Role-based authorization |
| Limited administrative accountability | Microsoft Entra audit logging |
| Misconfigured administrative permissions | Positive and negative authorization testing |
| Unverified administrative activity | Audit log analysis |

---

## 6. Supporting Evidence

Redacted screenshots and audit log evidence documenting the following configurations and test results are maintained as supporting evidence:

- Standard user provisioning.
- Privileged Role Administrator permissions.
- Administrative Unit creation.
- Administrative Unit membership configuration.
- Initial directory-wide Helpdesk Administrator assignment.
- Administrative Unit-scoped Helpdesk Administrator assignment.
- Removal of directory-wide administrative permissions.
- Successful password reset for Mike Smith.
- Unauthorized password reset attempt against Susan Kline.
- Administrative authorization error.
- Successful password reset audit event.
- Administrative authorization and RBAC workflow diagram.

Supporting screenshots are organized chronologically and prepared for PDF-based documentation.

---

## 7. Lab Scope and Limitations

This project was conducted within a simulated healthcare environment and did not involve production infrastructure, actual employee records, patient information, or Protected Health Information (PHI).

Day 01 focused specifically on identity administration, delegated administrative permissions, Administrative Units, and authorization testing.

The Administrative Unit was configured as a standard Administrative Unit rather than a Restricted Management Administrative Unit.

The successful password reset operation was independently verified through Microsoft Entra audit logs. The unsuccessful password reset operation was verified through the administrative portal, but a corresponding audit log event was not independently confirmed.

The authorization testing was limited to the configured identities and password reset operations. It did not constitute comprehensive testing of every Helpdesk Administrator permission.

Advanced authentication controls, application integrations, and privileged access governance are addressed in subsequent labs.

---

## 8. Lab Summary

During Day 01, I implemented granular identity administration and authorization controls within Mone General Hospital using Microsoft Entra ID.

I provisioned additional user identities, created an Administrative Unit, configured delegated administrative permissions, removed unnecessary directory-wide privileges, and implemented scoped Role-Based Access Control.

Through positive and negative authorization testing, I verified that Liam Frank could successfully reset the password of an authorized user within his assigned Administrative Unit while being prevented from performing the same operation against a user outside his administrative boundary.

I reviewed Microsoft Entra audit logs to validate the successful administrative activity and establish an audit trail supporting administrative accountability.

These configurations demonstrated the practical implementation of the Principle of Least Privilege, Separation of Duties, delegated identity administration, and administrative authorization boundaries within a simulated enterprise healthcare environment.
