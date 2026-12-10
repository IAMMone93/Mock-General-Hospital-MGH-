# Day 00 — Microsoft Entra ID Tenant Setup & Foundational Identity Infrastructure

## Project Overview

**Organization:** Mone General Hospital (MGH)  
**Industry:** Healthcare  
**Environment:** Simulated Enterprise Environment  
**Platform:** Microsoft Entra ID & Microsoft Azure  

The objective of Day 00 was to establish foundational identity infrastructure for Mone General Hospital, a fictional healthcare organization. I configured a centralized identity environment to support identity administration, authentication, authorization, application access, and identity governance.

---

## 1. Lab Objectives

- Establish a dedicated Microsoft Entra ID tenant.
- Provision administrative and standard user identities.
- Configure administrative directory role assignments.
- Establish Microsoft Entra ID P2 licensing.
- Transfer and configure an Azure subscription.
- Verify Azure Role-Based Access Control (RBAC) permissions.
- Configure subscription transfer restrictions.
- Establish an Azure resource group.
- Review Azure Cost Management.
- Perform account enablement and disablement.
- Validate user authentication.
- Review audit logs and sign-in logs.

---

## 2. Technical Environment

- **Organization:** Mone General Hospital (MGH)
- **Industry:** Healthcare
- **Environment:** Simulated Enterprise Environment
- **Identity Provider (IdP):** Microsoft Entra ID
- **Cloud Platform:** Microsoft Azure
- **Identity License:** Microsoft Entra ID P2 Trial
- **Azure Subscription:** IAM Admin
- **Global Administrator (GA):** Mr. Eads
- **Privileged Role Administrator (PRA):** Marc Jacobs
- **Standard Test User:** Liam Frank
- **Access Control Model:** Role-Based Access Control (RBAC)
- **Security Monitoring:** Microsoft Entra Audit Logs and Sign-in Logs
- **Project Focus:** Identity and Access Management (IAM)

---

## 3. Implementation Process

### Step 1 — Microsoft Entra ID Tenant Configuration

I established a dedicated Microsoft Entra ID tenant for Mone General Hospital to create an isolated organizational identity and security boundary.

During the initial setup, I encountered a tenant configuration issue that required transitioning from my original tenant to a dedicated MGH tenant.

I recreated the necessary user identities and established the new tenant as the centralized environment for all subsequent identity and access management configurations.

### Step 2 — User Provisioning and Identity Administration

I manually provisioned administrative and standard user identities to simulate different organizational responsibilities within Mone General Hospital.

| Identity | Assigned Role | Responsibility |
|---|---|---|
| Mr. Eads | Global Administrator | Tenant and identity administration |
| Marc Jacobs | Privileged Role Administrator | Privileged directory role management |
| Liam Frank | Standard User | Authentication and access testing |

Creating separate identities allowed me to establish administrative responsibilities and prepare the environment for subsequent Role-Based Access Control (RBAC), delegated administration, and authorization testing.

### Step 3 — Administrative Role Assignment

I assigned the Privileged Role Administrator (PRA) role to Marc Jacobs at the directory level.

This configuration allowed Marc to manage Microsoft Entra directory role assignments without assigning him the Global Administrator role.

Liam Frank remained a standard user without administrative directory permissions, establishing a baseline identity for subsequent access-control testing.

This configuration introduced the Principle of Least Privilege (PoLP) and Separation of Duties (SoD) through distinct administrative responsibilities.

### Step 4 — Microsoft Entra ID P2 Licensing

I established Microsoft Entra ID P2 trial licensing within the MGH tenant and assigned licenses to designated lab identities.

I verified license availability and assignment to ensure the environment could support advanced identity security and governance capabilities.

This established the licensing prerequisites for subsequent configurations involving Conditional Access, Privileged Identity Management (PIM), and Access Reviews.

### Step 5 — Azure Subscription Transfer and Configuration

I transferred my existing Azure subscription, IAM Admin, from the original Microsoft Entra directory into the MGH tenant.

During this process, I encountered administrative permission requirements that needed to be addressed before completing the subscription transfer.

I completed the necessary administrative elevation and verified that the Azure subscription was associated with the correct Microsoft Entra directory.

Following the transfer, I verified that the primary administrative identity possessed the Azure Owner role at the subscription scope.

This allowed me to distinguish Microsoft Entra directory-level RBAC from Azure resource-level RBAC.

### Step 6 — Subscription Transfer Restrictions

After successfully transferring the Azure subscription, I configured administrative restrictions governing subscriptions entering and leaving the MGH directory.

I restricted subscription transfer operations to appropriately elevated Global Administrators.

The purpose of this configuration was to reduce the risk of unauthorized subscription transfers and maintain administrative control over the organization's cloud resources.

### Step 7 — Azure Resource Group Configuration

I established an Azure resource group to organize cloud resources associated with the IAM project.

This configuration provided a centralized resource management structure and introduced Azure resource hierarchy, scoped access control, and cloud resource governance.

### Step 8 — Azure Cost Management

I reviewed Azure Cost Management to monitor subscription expenditures and available cloud credits.

I examined actual and forecasted costs, budget thresholds, and the purpose of financial monitoring within a cloud environment.

This exercise introduced operational cost management alongside identity and resource administration.

### Step 9 — Account Enablement and Disablement

I performed account disablement and enablement operations within Microsoft Entra ID.

This exercise demonstrated how administrators can control account availability and restrict new authentication attempts when responding to suspected account compromise, unauthorized activity, or employee offboarding.

The account was subsequently re-enabled to restore normal access.

### Step 10 — Authentication Validation

I performed authentication testing using Marc Jacobs and Liam Frank to verify that both identities could successfully sign in to the MGH environment.

Successful authentication established a functional baseline before implementing additional authentication requirements and granular authorization controls in subsequent labs.

### Step 11 — Audit Log and Sign-in Log Analysis

I navigated Microsoft Entra monitoring capabilities and reviewed both audit logs and sign-in logs.

Within the audit logs, I examined administrative and directory-related activities associated with identity management and configuration changes.

Within the sign-in logs, I reviewed authentication activity associated with the configured test identities.

This exercise established the foundation for identity security monitoring, administrative accountability, authentication troubleshooting, and subsequent security control validation.

---

## 4. Testing and Validation

| Configuration or Test | Result |
|---|---|
| Dedicated MGH tenant | Established |
| Administrative identities | Provisioned |
| Standard user identity | Provisioned |
| Privileged Role Administrator | Assigned |
| Microsoft Entra ID P2 licensing | Configured |
| Azure subscription transfer | Successful |
| Azure Owner permissions | Verified |
| Subscription transfer restrictions | Configured |
| Azure resource group | Created |
| Azure Cost Management | Reviewed |
| Marc Jacobs authentication | Successful |
| Liam Frank authentication | Successful |
| Account enablement and disablement | Performed |
| Audit logs | Reviewed |
| Sign-in logs | Reviewed |

---

## 5. Security Controls and Risk Mitigation

| Security Risk | Implemented Control |
|---|---|
| Lack of organizational identity boundaries | Dedicated Microsoft Entra tenant |
| Concentration of administrative responsibilities | Separate administrative identities |
| Unnecessary administrative permissions | Role-Based Access Control |
| Unauthorized account activity | Account management controls |
| Unauthorized subscription transfers | Subscription transfer restrictions |
| Uncontrolled cloud resource administration | Azure RBAC |
| Limited administrative accountability | Audit logging |
| Limited authentication visibility | Sign-in logging |
| Unmonitored cloud expenditures | Azure Cost Management review |

---

## 6. Supporting Evidence

Screenshots documenting the following configurations are maintained as supporting evidence:

- Microsoft Entra ID tenant configuration.
- Administrative and standard user provisioning.
- Privileged Role Administrator assignment.
- Microsoft Entra ID P2 licensing.
- Azure subscription transfer.
- Azure Owner role assignment.
- Subscription transfer restrictions.
- Azure resource group configuration.
- Azure Cost Management.
- Account enablement and disablement.
- Successful user authentication.
- Audit log and sign-in log activity.

---

## 7. Lab Scope and Limitations

This project was conducted within a simulated healthcare environment and did not involve production infrastructure, actual patient information, or Protected Health Information (PHI).

Microsoft Entra ID P2 licensing was obtained through a trial subscription.

Day 00 focused on foundational identity infrastructure and baseline administrative functionality. Granular authorization testing, advanced authentication policies, application integrations, and identity governance are addressed in subsequent labs.

---

## 8. Lab Summary

During Day 00, I successfully established the foundational identity infrastructure for Mone General Hospital using Microsoft Entra ID and Microsoft Azure.

I provisioned user identities, configured administrative role assignments, established identity licensing, transferred an Azure subscription, configured subscription transfer restrictions, established resource organization, and reviewed identity-related security logs.

These configurations established the operational foundation necessary to implement more advanced identity administration, authentication, authorization, application access, and identity governance controls throughout the remaining project.

---

**Lab Status:** Completed

**Next Lab:** Day 01 — Identity Administration, Administrative Units, RBAC, and Least Privilege.
