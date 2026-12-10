# Medi-Stock --- Changelog

This file records notable changes to Medi-Stock in reverse chronological
order. It is intended to be maintained alongside the source code in the
project repository.

The format follows the principles of [Keep a
Changelog](https://keepachangelog.com/en/1.1.0/) and uses Semantic
Versioning where version numbers are assigned.

## How to maintain this file

-   Add a new version section at the top whenever a release is prepared.
-   Use an ISO date (`YYYY-MM-DD`).
-   Group changes under the headings below where applicable:
    -   **Added** --- new features.
    -   **Changed** --- changes to existing behaviour.
    -   **Deprecated** --- features that will be removed in a future
        release.
    -   **Removed** --- features that have been taken out.
    -   **Fixed** --- bug fixes.
    -   **Security** --- security-related improvements or fixes.
-   Describe the user or operational impact, not only the code that
    changed.
-   Do not list planned work as completed work.
-   Replace the `Unreleased` entries with a version and release date
    when the changes are published.

## \[Unreleased\]

### Added

-   Initial documentation structure for Medi-Stock.
-   Documentation guidance for recording releases and implementation
    changes.
-   A Digital Public Goods (DPG) implementation guide covering openness,
    privacy, accessibility, documentation, and maintainability.

### Changed

-   No verified application behaviour changes have been recorded in this
    section yet.

### Fixed

-   No verified fixes have been recorded in this section yet.

### Security

-   No security changes have been verified for this section yet.

## \[0.1.0\] --- YYYY-MM-DD

> **Draft release entry:** This section is a template, not confirmation
> that version 0.1.0 has been released. Replace the date and entries
> with changes that have actually been implemented and tested.

### Added

-   First working release of the Medi-Stock application.
-   \[Record the inventory, product, supplier, user, reporting, or other
    features that are actually available.\]
-   \[Record the authentication and access-control features that are
    actually available.\]

### Changed

-   \[Describe any changes to existing workflows.\]

### Fixed

-   \[Describe verified defects that were corrected.\]

### Security

-   \[Describe verified security improvements, such as access-control
    checks or safer handling of secrets.\]

------------------------------------------------------------------------

## Release entry template

Copy this section for each future release:

``` markdown
## [X.Y.Z] — YYYY-MM-DD

### Added
- 

### Changed
- 

### Deprecated
- 

### Removed
- 

### Fixed
- 

### Security
- 
```

## Versioning guidance

Medi-Stock can use Semantic Versioning (`MAJOR.MINOR.PATCH`) once the
project adopts a stable release process:

-   **MAJOR**: incompatible changes to APIs, data formats, or important
    workflows.
-   **MINOR**: new functionality that remains compatible with existing
    behaviour.
-   **PATCH**: compatible bug fixes and small improvements.

For an early-stage project, version numbers may begin at `0.x.x`. A
release should be tagged in Git using the same version, for example
`v0.1.0`.

## Accuracy note

Only record a feature as released after it has been implemented and
checked. This changelog deliberately uses placeholders where the exact
Medi-Stock release history has not yet been supplied. Update it to match
the actual repository before publishing a release.
