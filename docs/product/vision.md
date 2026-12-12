# Product vision

Mimikko is a non-commercial Android reconstruction of the classic Mimikko home-screen replacement and character companion. Its purpose is to preserve a familiar experience valued by former users, make it viable on modern devices, and allow it to evolve without depending on the original operator. A faithful, maintainable standalone reconstruction is a successful product even if AI capabilities are never delivered.

## Product outcomes

- Restore the original application as a whole, not merely its Live2D renderer or an imitation of its appearance. Preserve recognizable visual identity, characters, voices, animations, interaction patterns, launcher behavior and customization wherever recoverable.
- Extend practical compatibility across Android versions, device manufacturers, display configurations and supported CPU architectures. Prefer working behavior on modern devices over reproducing obsolete implementation constraints. Establish the actual support matrix through testing rather than promising universal compatibility.
- Make the application usable without the original operator, its authentication infrastructure, content servers or payment services. Restore user-facing capabilities through local implementations or independently operated replacements where appropriate. Core launcher and character use must remain available without an original-service account or network connection.
- Maintain a buildable, understandable and extensible application rather than a succession of binary patches. Reuse mature components when beneficial; replace or rewrite them when evidence justifies doing so.
- Preserve the original experience while correcting defects, improving security, accessibility, performance and reliability, and adapting interactions where modern Android requires it. Improvements must not gratuitously remove or replace familiar functionality.

## Feature coverage and independence

The scope includes every recoverable user-facing capability, including the following families. This is a requirements inventory, not a statement of implementation status or an exhaustive list of legacy features.

| Feature family | Intended outcome |
| --- | --- |
| Home screen and launcher | Familiar workspace, app drawer, folders, icons, widgets, wallpapers and gestures |
| Character companion | Live2D rendering, touch reactions, motion, speech, lip sync, character selection and outfits |
| Personalization and utilities | Settings, themes, assistant preferences and original desktop utilities |
| Character state and progression | Meaningful persistent affection, energy, levels, nicknames and rewards |
| Accounts and content | Local profiles or independent substitutes for original account and catalog functions |
| Online experiences | Recoverable equivalents for original galleries, announcements, check-ins, missions and other service-backed features |
| Store and virtual economy | Free access to legitimately available content, or an optional local simulated economy |

Track individual journeys in [recovery status](../research/recovery-status.md#feature-coverage). Use the original experience as the reference where it can be established. Record which version was observed: the [archived v19 build](../../archived/README.md) includes modifications. A workaround in that build is neither proof of the original behavior nor a requirement to reproduce the workaround.

Preserve the purpose of an entry point even when its service is missing. A wallpaper catalog needs browsable content and a working selection, not just the old menu. An independently authored catalog can restore that function without recovering the original collection. Record both results.

No genuine payments, ads, subscriptions or monetary paywalls belong in the product. For content the project is entitled to use, offer direct free access or reproduce the storefront, virtual balance, top-up and purchase experience as a clearly labeled local simulation. Simulated credit has no monetary value and cannot confer any real account entitlement. Do not contact legacy payment systems or represent simulated transactions as real. Missing or unavailable assets remain explicit gaps; the product goal does not authorize acquiring or distributing material without permission.

## Optional character intelligence

AI is an optional extension of the existing character experience, not a separate product and not a prerequisite for restoration. Natural-language conversation, character-consistent responses, persistent memory, contextual awareness and proactive interaction are possible extensions. Integrate them through the character's familiar voice, expression, animation and desktop interactions where appropriate.

A user who has not configured an AI provider, disables AI, or loses connectivity must still be able to use the reconstructed launcher, character interactions and other core non-AI functions. Model selection, inference architecture, memory design and voice integration remain engineering decisions. Keep access to device context and personal data under user control. Explain what a remote feature would send before enabling it, respect refusal and let users inspect and clear any retained character memory. Disabling AI must not erase ordinary progression.

## Decision priorities

When requirements genuinely conflict, preserve the recognizable and complete original experience first; then consider compatibility and operator independence, maintainability and reliability, justified modernization, and optional innovation. Security, privacy, platform restrictions and material-use obligations are constraints on all of these outcomes, not features that can be traded away.

Product fidelity is behavioral and experiential, not a requirement to retain original implementation details, language, library versions, classes or architecture. The currently accepted [reconstruction route](../decisions/0008-reconstruction-route.md) remains the engineering baseline until evidence warrants a superseding decision. The preserved legacy tree remains a reference, not a destination for new development.

## Acceptance

A release candidate for the restoration objective should demonstrate:

- A maintained application builds reproducibly from documented inputs and installs and runs on the declared supported device matrix.
- An evidence-based feature inventory accounts for the legacy user-facing surface; implemented equivalents, intentional differences, blocked content and remaining gaps are identified rather than hidden.
- Representative launcher, character, customization and utility flows are exercised on devices or emulators against the reference where available, including persistence and restart.
- The core experience works with the original services unavailable and with AI disabled. Replacement services and simulated commerce are tested separately; no real purchase is required.
- The compatibility matrix records actual Android versions, device or emulator configurations, ABI coverage and known failures. Static equivalence, compilation and packaging are not substitutes for runtime evidence.
- Any claimed AI capability is verified independently and does not regress the baseline experience.

These are product acceptance outcomes, not a requirement to complete all features in a single change. Unrecoverable content or behavior must be documented and assessed against the fidelity objective; missing features are not silently reclassified as complete. Use the [build and test matrix](../development/build-and-test.md) for change-specific verification.

## Non-goals and distribution boundary

- Reproducing the original code structure, technical debt, security flaws or historical signing identity for their own sake.
- Turning the reconstruction into a generic AI chat app, an unrelated launcher, or a commercial service.
- Requiring AI, a vendor account or the original backend to use the core application.
- Treating reconstruction success as permission to publish third-party assets, APKs or source.

The intended audience includes the maintainer and people who value the original experience; this does not imply a public release commitment. The private working and distribution policies remain in force. Public distribution, branding, asset rights and upstream obligations require separate decisions under [third-party notices](../../THIRD_PARTY_NOTICES.md) and the [tracking decision](../decisions/0009-track-the-build-inputs-in-the-private-remote.md).

## Sources

- Maintainer-confirmed product direction: restoration, independent preservation, non-commercial operation and optional AI (2026-12-13).
- [Existing project overview](../../README.md), [reconstruction route](../decisions/0008-reconstruction-route.md) and [recovery status](../research/recovery-status.md).
- [Offline feasibility research](../research/offline-feasibility.md) and [build and test matrix](../development/build-and-test.md).
