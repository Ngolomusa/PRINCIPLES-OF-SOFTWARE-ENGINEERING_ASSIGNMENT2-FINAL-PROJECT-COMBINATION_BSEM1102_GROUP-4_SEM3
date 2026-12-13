# Medi-Stock --- Digital Public Goods (DPG) Implementation

## 1. Purpose of this document

This document explains how Medi-Stock can be designed, developed,
documented, and maintained in line with the principles of **Digital
Public Goods (DPGs)**.

A Digital Public Good is a digital solution that can create public value
and be responsibly reused. Depending on its scope and intended use, a
solution may qualify through the relevant DPG assessment process.
Calling a project a DPG in its documentation does not, by itself, make
it a recognised Digital Public Good.

This document is an implementation guide and readiness framework. It is
not a certification or a claim that Medi-Stock has already met every DPG
requirement.

## 2. Platform overview and scope

**Medi-Stock** is treated in this document as a medical-stock and
inventory management platform. Its intended purpose is to help an
organisation maintain more reliable records of medical supplies and
understand stock availability.

The exact feature set and technical architecture must be confirmed
against the actual application. The functional areas below are proposed
documentation categories, not claims that every feature is already
implemented.

Potential functional areas include:

-   **Inventory management:** maintain item details, categories,
    quantities, units, and stock status.
-   **Stock movements:** record verified receipts, issues, adjustments,
    and transfers.
-   **Supplier management:** maintain supplier details and purchasing
    references.
-   **Expiry monitoring:** identify items approaching expiry and expired
    stock.
-   **Low-stock monitoring:** highlight items that have reached
    configured reorder thresholds.
-   **Reporting:** provide summaries based on recorded transactions.
-   **User and role management:** control who can view or perform
    particular operations.

Medi-Stock should only display records that have actually been entered,
imported, or received from a connected source. Demonstration data must
be clearly labelled and must never be presented as real operational
stock.

## 3. DPG implementation objectives

The implementation should aim to:

1.  Make the project understandable and reusable by publishing clear
    source-code and user documentation.
2.  Use an appropriate open-source licence, subject to ownership and
    legal review.
3.  Protect sensitive information and apply access controls.
4.  Make the interface usable by people with different levels of digital
    experience and different accessibility needs.
5.  Avoid unnecessary dependence on one vendor, proprietary service, or
    deployment environment.
6.  Maintain reliable, auditable stock records.
7.  Provide a transparent process for reporting defects, proposing
    changes, and releasing updates.

## 4. Open-source licensing and ownership

### 4.1 Choose a licence deliberately

Before describing Medi-Stock as open source, the project owner must
decide which licence applies and confirm that they have the right to
publish all included code and assets.

Common options include:

-   **MIT License:** a short, permissive licence suitable for many
    software projects.
-   **Apache License 2.0:** a permissive licence that also includes
    express patent provisions.
-   **GNU General Public License (GPL):** a copyleft licence with
    requirements for distributing modified versions under the applicable
    terms.

The project should obtain appropriate legal or institutional review
before selecting a licence. Do not copy a licence into the repository
without confirming ownership and compatibility of third-party
dependencies.

### 4.2 Repository requirements

The public repository should include, where applicable:

-   `LICENSE` --- the full text of the selected licence.
-   `README.md` --- project purpose, features, setup, and usage.
-   `CHANGELOG.md` --- version history.
-   `CONTRIBUTING.md` --- how to report issues and propose changes.
-   `CODE_OF_CONDUCT.md` --- expected community behaviour.
-   `SECURITY.md` --- how to report security vulnerabilities.
-   `DPG_IMPLEMENTATION.md` --- this implementation guide.

### 4.3 Ownership and third-party components

Document the project maintainer or responsible organisation, the
contribution process, and the licences of important dependencies. Keep a
dependency list and review it before releases. Do not publish
credentials, private keys, proprietary assets, or code that the project
does not have permission to redistribute.

## 5. Privacy and data protection

Medical inventory information can reveal operationally sensitive
details. Medi-Stock should therefore collect and retain only the
information needed for its purpose.

Recommended controls:

-   Collect the minimum personal information required to operate the
    system.
-   Do not store patient information unless it is essential, authorised,
    and covered by a documented privacy and security design.
-   Explain what information is collected, why it is collected, who can
    access it, and how long it is retained.
-   Restrict access according to each user's responsibilities.
-   Protect data in transit with HTTPS/TLS when deployed over a network.
-   Protect stored data using appropriate database, host, and backup
    security controls.
-   Keep secrets and credentials outside source code, for example in
    environment variables or a managed secrets store.
-   Provide a controlled process for correcting inaccurate records and
    handling data-retention or deletion requests.
-   Use anonymised or synthetic information for demonstrations and
    testing, clearly labelled as such.

The project owner should identify and comply with the data-protection
laws and institutional policies that apply in each deployment location.
This document is not legal advice.

## 6. Security and accountability

Security must be part of the design, not an afterthought.

### 6.1 Identity and access

If the application supports user accounts:

-   Require appropriate authentication for protected functions.
-   Apply role-based permissions on the server or trusted backend, not
    only by hiding interface controls.
-   Give users only the permissions needed for their work.
-   Protect password credentials using a recognised password-hashing
    method if passwords are managed by the application.
-   Provide a secure process for account recovery and disabling
    accounts.
-   Use multi-factor authentication where risk and available
    infrastructure justify it.

Example role model (adapt to the actual application):

  -----------------------------------------------------------------------
  Role                                Possible responsibilities
  ----------------------------------- -----------------------------------
  Administrator                       Manage system configuration,
                                      accounts, and permissions

  Stock manager                       Manage inventory and approve
                                      authorised stock operations

  Staff member                        View stock and record permitted
                                      stock activities

  Auditor / viewer                    Read authorised records and reports
                                      without changing stock
  -----------------------------------------------------------------------

These are suggested roles. The deployed application must document its
real roles and permissions.

### 6.2 Audit trail

Record important actions such as stock receipts, issues, adjustments,
transfers, and permission changes. An audit record should capture, where
appropriate:

-   The action performed.
-   The affected item or record identifier.
-   The quantity and unit involved.
-   The user or service responsible.
-   The date and time.
-   A reason or reference where required.

Audit logs should be protected from unauthorised modification. Avoid
putting passwords, access tokens, or unnecessary personal information in
logs.

### 6.3 Stock integrity

-   Validate quantities and units before saving transactions.
-   Prevent invalid negative quantities unless a documented workflow
    explicitly permits them.
-   Use database transactions for operations that update multiple
    related records.
-   Preserve a history of stock movements instead of silently
    overwriting the past.
-   Reconcile displayed stock balances against the underlying
    transactions.
-   Make corrections traceable and attributable.

## 7. Accessibility and inclusion

Medi-Stock should be usable by staff with different levels of technical
experience and should work in the environments where it is intended to
be deployed.

Recommended practices:

-   Use clear labels and familiar language.
-   Maintain readable text size, contrast, and spacing.
-   Do not communicate status using colour alone; include text or icons
    with accessible labels.
-   Support keyboard navigation for relevant workflows.
-   Provide helpful validation messages that explain how to correct an
    error.
-   Keep common tasks consistent and avoid unnecessary steps.
-   Test the interface on the screen sizes and devices supported by the
    project.
-   Provide onboarding instructions and user documentation.

Where feasible, assess the interface against the Web Content
Accessibility Guidelines (WCAG) appropriate to the product type. For a
desktop application, apply equivalent accessibility principles supported
by its UI framework.

## 8. Interoperability and avoidance of vendor lock-in

Medi-Stock should make it practical to move data in and out of the
system and to connect it to other authorised systems.

Recommended implementation practices:

-   Use documented data fields, formats, and identifiers.
-   Support standard export formats such as CSV where appropriate.
-   Document any API endpoints, authentication requirements, request
    formats, and response formats.
-   Validate imported data and report rejected rows clearly.
-   Avoid relying on undocumented behaviour of a single vendor.
-   Keep business rules separate from vendor-specific integration code.
-   Document backup and restore procedures.
-   Ensure that a deployment can be migrated without losing essential
    records.

Any integration with external health, procurement, or inventory systems
must be authorised and must follow applicable privacy and security
requirements.

## 9. Documentation and maintainability

Documentation is part of the product. Keep it accurate as the software
changes.

The repository should explain:

1.  What Medi-Stock does and does not do.
2.  The supported operating environment and prerequisites.
3.  How to install, configure, run, and update it.
4.  How the application is structured.
5.  How data is stored, backed up, exported, and restored.
6.  How roles and permissions work.
7.  How to report a bug or security issue.
8.  How to contribute and how releases are prepared.

Use meaningful names, modular code, code comments where they clarify
non-obvious decisions, and automated tests for important business rules.
Avoid documenting a planned feature as though it is already available.

## 10. Data quality and operational reliability

Inventory information is useful only when it is accurate and current.

Recommended controls include:

-   Give each stock item a stable identifier.
-   Define units of measurement consistently.
-   Record transaction dates and responsible users.
-   Distinguish physical stock counts from calculated balances.
-   Flag missing, invalid, or inconsistent records.
-   Provide a documented stock-count and reconciliation procedure.
-   Monitor backup completion and periodically test restoration.
-   Show when data was last updated, especially when information comes
    from an external source.

The system should distinguish clearly between zero stock, unavailable
data, and a failed connection. It should not silently substitute
invented values when a data source is unavailable.

## 11. Testing and release process

Before a change is released:

-   Test the main inventory workflows.
-   Test permission boundaries using accounts with different roles.
-   Test invalid input and edge cases, including quantity and unit
    validation.
-   Test imports, exports, backups, and restoration where supported.
-   Check that reports agree with recorded data.
-   Review dependency and security updates.
-   Update the changelog and user documentation.
-   Record known limitations.

For each release, document the version, date, changes, known issues, and
upgrade considerations. Keep a recoverable backup before applying
database migrations to a live deployment.

## 12. DPG readiness checklist

Use this checklist as an ongoing review. Mark an item complete only when
evidence exists.

  -----------------------------------------------------------------------
  Area                    Evidence to provide     Status
  ----------------------- ----------------------- -----------------------
  Open licence            Approved `LICENSE` file Not yet verified
                          and ownership review    

  Public documentation    README, installation,   Not yet verified
                          usage, and architecture 
                          documentation           

  Privacy                 Data inventory, privacy Not yet verified
                          notice, retention       
                          rules, and access       
                          controls                

  Security                Threat review, secure   Not yet verified
                          configuration,          
                          vulnerability reporting 
                          process                 

  Accessibility           Accessibility review    Not yet verified
                          and documented testing  

  Interoperability        Documented              Not yet verified
                          import/export formats   
                          or APIs, where          
                          applicable              

  Maintainability         Contribution guide,     Not yet verified
                          tests, release process, 
                          and changelog           

  Data integrity          Validated stock         Not yet verified
                          transactions, audit     
                          trail, backup and       
                          restore tests           

  Third-party compliance  Dependency inventory    Not yet verified
                          and licence review      

  DPG assessment          Evidence reviewed       Not yet verified
                          against the current DPG 
                          Standard                
  -----------------------------------------------------------------------

## 13. Implementation roadmap

A practical order of work is:

### Phase 1 --- Establish project transparency

-   Confirm project ownership and repository visibility.
-   Select and review an open-source licence.
-   Publish the README, changelog, contribution guide, and security
    contact process.
-   Document the actual technology stack and supported deployment
    environment.

### Phase 2 --- Protect data and users

-   Identify the data the application collects.
-   Define user roles and enforce permissions.
-   Secure credentials, network connections, and backups.
-   Document retention, correction, and deletion procedures.

### Phase 3 --- Improve usability and interoperability

-   Review accessibility and usability.
-   Document data fields and stock units.
-   Implement and test appropriate import/export or API capabilities.
-   Document integration and migration procedures.

### Phase 4 --- Verify and maintain

-   Add automated tests for important stock operations.
-   Test audit logs, backup restoration, and access boundaries.
-   Review dependencies and security issues regularly.
-   Update this document and the changelog with evidence from each
    release.
-   Compare the completed evidence with the current DPG Standard and its
    assessment process.

## 14. Governance and continuous improvement

Assign responsibility for maintaining the application, reviewing
contributions, handling security reports, and approving releases. For a
small project, one maintainer may perform several responsibilities, but
the responsibilities should still be documented.

Review this guide at least once per major release or when the platform's
data handling, architecture, licence, or deployment model changes.
Record gaps honestly and track them as issues in the repository.

## 15. References

-   Digital Public Goods Alliance. *The Digital Public Goods Standard*.
    Available at: https://digitalpublicgoods.net/standard/ (Accessed: 10
    December 2026).
-   Keep a Changelog. *Keep a Changelog*. Available at:
    https://keepachangelog.com/en/1.1.0/ (Accessed: 10 December 2026).
-   Open Source Initiative. *The Open Source Definition*. Available at:
    https://opensource.org/osd (Accessed: 10 December 2026).
-   World Wide Web Consortium (W3C). *Web Content Accessibility
    Guidelines (WCAG) 2.2*. Available at: https://www.w3.org/TR/WCAG22/
    (Accessed: 10 December 2026).

------------------------------------------------------------------------

**Project accuracy statement:** This document describes recommended
DPG-aligned practices for a medical-stock management platform. Confirm
each recommendation against the actual Medi-Stock implementation,
jurisdiction, and project ownership before claiming compliance or DPG
recognition.
