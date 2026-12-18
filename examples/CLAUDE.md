# Homlet Home (desktop/mac_app)

<!-- Real project instructions from Homlet's Mac app, lightly shortened. -->

## Design standards

Homlet Home is a macOS utility for non-technical parents. Follow native Mac
conventions, preserve the existing Homlet identity, and lead with what the
family can use and what the parent can do next.

Before modifying the UI, read the relevant sections in:

- Design system (docs/DESIGN_SYSTEM.md)
- Screen review (docs/DESIGN_REVIEW.md)
- UX flows (docs/UX_FLOWS.md)
- Acceptance criteria (docs/ACCEPTANCE_CRITERIA.md)
- Implementation plan (docs/IMPLEMENTATION_PLAN.md)
- Baseline and phase tracker (docs/BASELINE.md)

Reuse the application's presentation components and semantic tokens. Verify
applicable loading, empty, busy, success, degraded, error, offline and disabled
states. Test keyboard access, VoiceOver, light and dark mode, and window resizing.
Use truthful status, privacy and recovery copy based on verified runtime state.

Preserve existing functionality, data, security and integration contracts.
Treat any mockup, sample value or behavior marked conditional as design
guidance. Record capability gaps before introducing a control or promise
that depends on them. Update the relevant design docs for approved changes.
