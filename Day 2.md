# Day 02 – Multi-Factor Authentication & Conditional Access

## 1. Project Overview

On Day 02, I expanded the Identity and Access Management (IAM) infrastructure established for Mone General Hospital (MGH) by configuring Multi-Factor Authentication (MFA), reviewing authentication methods, and implementing a report-only Conditional Access policy within Microsoft Entra ID.

The primary focus was to strengthen identity security by introducing additional authentication requirements and evaluating policy-based access controls designed to reduce the risk of unauthorized account access and credential compromise.

I validated authentication activity through Microsoft Authenticator, the Conditional Access What If tool, and Microsoft Entra sign-in logs.

## 2. Lab Objectives

- Configure and review Microsoft Entra authentication methods.
- Register Microsoft Authenticator for a designated user.
- Validate Multi-Factor Authentication through authentication notifications.
- Review number matching as an additional authentication security control.
- Create a Conditional Access policy requiring MFA.
- Configure user inclusion and exclusion assignments.
- Evaluate Conditional Access policies in report-only mode.
- Utilize the What If tool to simulate policy applicability.
- Examine Microsoft Entra Security Defaults.
- Investigate authentication activity using Microsoft Entra sign-in logs.
- Differentiate between policy simulation and active enforcement.

## 3. Lab Environment

| Component | Configuration |
|---|---|
| Organization | Mone General Hospital (MGH) |
| Identity Provider | Microsoft Entra ID |
| License | Microsoft Entra ID P2 |
| Authentication Method | Microsoft Authenticator |
| Authentication Control | Multi-Factor Authentication |
| Access Control | Conditional Access |
| Policy Name | MGH-LAB-Require-MFA |
| Policy State | Report-only |
| Policy Testing | Conditional Access What If Tool |
| Monitoring | Microsoft Entra Sign-in Logs |

### User Identities

| User | Role | Responsibility |
|---|---|---|
| Mr. Eads | Global Administrator | Tenant security configuration |
| Marc Jacobs | Privileged Role Administrator | Administrative role management |
| Liam Frank | Helpdesk Administrator | MFA registration and authentication testing |
| Mike Smith | Standard User | Existing test identity |
| Susan Kline | Standard User | Existing test identity |

## 4. Technical Concepts

### Multi-Factor Authentication (MFA)

Multi-Factor Authentication is a security mechanism that requires users to provide verification from two or more distinct authentication factor categories before gaining access to protected resources.

The three primary authentication factor categories are:

- Something you know, such as a password.
- Something you have, such as a registered mobile device.
- Something you are, such as a fingerprint or facial recognition.

MFA reduces the likelihood of unauthorized account access when a user's password has been compromised.

### Microsoft Authenticator

Microsoft Authenticator is an authentication application that supports identity verification through push notifications, one-time passwords, and supported passwordless authentication methods.

I registered Microsoft Authenticator for Liam Frank and validated successful authentication notifications.

### Number Matching

Number matching requires users to enter a number displayed during an authentication request into Microsoft Authenticator.

This security control helps mitigate accidental authentication approvals and MFA fatigue attacks by requiring additional interaction from the user.

Number matching reduces these risks but does not eliminate phishing or social engineering attacks.

### Conditional Access

Conditional Access is a policy-based access control mechanism within Microsoft Entra ID that evaluates identity and contextual signals before determining applicable access requirements.

Conditional Access policies can evaluate signals such as:

- User and group membership.
- Target applications and resources.
- Device information.
- Network location.
- Sign-in risk.
- User risk.

Based on the configured policy, Microsoft Entra ID can require MFA, require compliant devices, block access, or apply other supported access controls.

### Report-Only Mode

Report-only mode allows administrators to evaluate the potential impact of a Conditional Access policy without actively enforcing its configured access requirements.

I utilized report-only mode to assess policy applicability before transitioning toward potential enforcement.

This approach reduces the risk of unintended access restrictions and administrative account lockouts.

### Conditional Access What If Tool

The What If tool allows administrators to simulate authentication scenarios and determine which Conditional Access policies would apply based on selected conditions.

It supports policy validation and troubleshooting without requiring an actual sign-in attempt.

### Security Defaults

Security Defaults provide Microsoft-managed baseline identity protection, including MFA registration requirements and protections against legacy authentication.

Security Defaults remained enabled during this lab.

I identified the relationship between Security Defaults and custom Conditional Access policies, including the requirement to disable Security Defaults before actively enforcing custom Conditional Access policies.

### Sign-in Logs

Microsoft Entra sign-in logs provide visibility into authentication activity, authentication methods, application access, sign-in outcomes, and applicable Conditional Access policies.

I reviewed these logs to investigate authentication activity and distinguish successful MFA verification from Conditional Access policy enforcement.

## 5. Implementation Process

### Step 1 – Authentication Method Configuration

I navigated to the Microsoft Entra authentication methods settings and reviewed the Microsoft Authenticator configuration.

I examined the available authentication capabilities, including:

- Microsoft Authenticator push notifications.
- One-time password settings.
- Number matching.
- Application name and geographic context settings.

This established an understanding of the authentication controls available within the MGH tenant.

### Step 2 – Microsoft Authenticator Registration

I registered Microsoft Authenticator for Liam Frank using a mobile device.

After completing registration, I reviewed Liam's authentication methods within Microsoft Entra ID and confirmed that Microsoft Authenticator was available for authentication.

### Step 3 – MFA Validation

I authenticated using Liam Frank's account and completed an authentication request through Microsoft Authenticator.

I observed the authentication notification and reviewed the number matching security mechanism.

This demonstrated the use of an additional authentication factor beyond traditional password-based authentication.

### Step 4 – Conditional Access Policy Creation

I created a Conditional Access policy named **MGH-LAB-Require-MFA**.

The policy was configured to evaluate MFA requirements for a designated test identity.

| Policy Setting | Configuration |
|---|---|
| Policy Name | MGH-LAB-Require-MFA |
| Included User | Liam Frank |
| Excluded User | Mr. Eads |
| Excluded Directory Role | Global Administrator |
| Target Resources | All resources |
| Grant Control | Require Multi-Factor Authentication |
| Additional Conditions | None configured |
| Session Controls | None configured |
| Policy State | Report-only |

The exclusions were used to isolate testing within the lab environment and reduce the risk of administrative access disruption.

### Step 5 – Report-Only Policy Configuration

I configured the Conditional Access policy in report-only mode.

This allowed me to evaluate the policy without actively enforcing its MFA requirement.

Security Defaults remained enabled throughout the testing process.

### Step 6 – Conditional Access What If Testing

I utilized the Conditional Access What If tool to simulate an authentication scenario involving Liam Frank.

| Simulation Parameter | Configuration |
|---|---|
| User | Liam Frank |
| Target Resource | Azure Resource Manager |
| Device Platform | macOS |
| Client Application | Browser |
| Policy Evaluated | MGH-LAB-Require-MFA |
| Policy State | Report-only |
| Result | Policy applicable |

The simulation identified the configured Conditional Access policy as applicable to Liam Frank under the selected conditions.

I also evaluated a scenario in which the policy did not apply because of its user and group assignment conditions.

### Step 7 – Sign-in Log Investigation

I navigated to Microsoft Entra sign-in logs and reviewed authentication activity associated with Liam Frank.

I examined the following information:

- Authentication timestamps.
- Authentication methods.
- Authentication step results.
- MFA requirements.
- Conditional Access results.
- Security Defaults activity.
- Previously satisfied authentication requirements.

The authentication records confirmed successful Microsoft Authenticator notification activity.

I distinguished between authentication requirements satisfied during a sign-in and the applicability of the custom report-only Conditional Access policy.

## 6. Testing and Validation

| Test | Expected Result | Actual Result |
|---|---|---|
| Microsoft Authenticator registration | Authentication method available | Verified |
| MFA notification | Additional verification requested | Successful |
| Number matching | Additional user interaction required | Observed |
| Conditional Access policy creation | Policy created | Successful |
| Report-only configuration | Policy evaluated without enforcement | Configured |
| What If included-user test | Policy applicable | Verified |
| What If nonmatching scenario | Policy not applicable | Verified |
| Sign-in log investigation | Authentication activity recorded | Verified |
| Custom Conditional Access enforcement | Active policy enforcement | Not performed |

### Positive Authentication Test

Liam Frank successfully completed authentication using Microsoft Authenticator.

The sign-in logs recorded successful mobile application notification activity, demonstrating that MFA verification occurred within the MGH environment.

### Conditional Access Policy Validation

The What If simulation identified MGH-LAB-Require-MFA as applicable to Liam Frank under the selected authentication conditions.

This demonstrated that the configured user assignments and target resources were recognized by the Conditional Access evaluation tool.

Because the policy remained in report-only mode, the simulation did not establish active enforcement.

### Authentication Log Analysis

I reviewed authentication details to identify successful password verification, mobile application notifications, and previously satisfied authentication requirements.

The reviewed sign-in event showed successful Security Defaults activity. The custom report-only policy was listed as not applicable for that specific event.

This distinction was important because successful MFA authentication does not independently prove that a particular Conditional Access policy enforced the requirement.

## 7. Security Risks and Mitigation

| Security Risk | Configured or Evaluated Control |
|---|---|
| Password compromise | Multi-Factor Authentication |
| Unauthorized account access | Additional identity verification |
| MFA fatigue attacks | Number matching |
| Accidental authentication approvals | Interactive authentication verification |
| Unintended policy enforcement | Report-only mode |
| Administrative account lockout | Controlled policy testing and exclusions |
| Incorrect policy assignments | Conditional Access What If testing |
| Limited authentication visibility | Microsoft Entra sign-in logs |

## 8. Evidence and Documentation

The following evidence documents the implementation and validation of Day 02 authentication and access controls:

- Microsoft Authenticator configuration.
- Authentication method registration.
- MFA authentication notifications.
- Number matching configuration and verification.
- Conditional Access policy creation.
- User inclusion and exclusion assignments.
- MFA grant control configuration.
- Report-only policy configuration.
- Conditional Access What If simulation results.
- Microsoft Entra sign-in logs.
- Authentication details and verification results.
- Redacted authentication activity CSV export.

## 9. Lab Limitations

- Testing was conducted within a controlled, fictional healthcare environment.
- The custom Conditional Access policy remained in report-only mode.
- Security Defaults remained enabled.
- Successful MFA activity was verified, but enforcement by the custom Conditional Access policy was not demonstrated.
- Risk-based Conditional Access policies were not configured or tested.
- Device compliance and location-based access restrictions were outside the scope of this lab.
- Number matching was reviewed as a mitigation against MFA fatigue, but an actual MFA fatigue attack was not simulated.
- Administrative exclusions were used for controlled lab testing and should not be interpreted as a recommended production-wide MFA exemption.

## 10. Key Takeaways

Through this lab, I gained hands-on experience configuring authentication methods, registering Microsoft Authenticator, validating Multi-Factor Authentication, and evaluating Conditional Access policies within Microsoft Entra ID.

I developed a practical understanding of how organizations can strengthen authentication security through additional verification requirements and policy-based access controls.

I also gained experience utilizing report-only mode, the Conditional Access What If tool, and sign-in logs to evaluate security configurations and investigate authentication activity.

Most importantly, I learned to distinguish between authentication success, policy applicability, and actual policy enforcement.

These controls establish the foundation for stronger application access management and identity governance as Mone General Hospital continues to develop its IAM infrastructure.
