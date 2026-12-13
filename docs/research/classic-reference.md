# Classic reference ledger

**No observed matches.** [reported] At [6348b0a](https://github.com/Mustayot/Mimikko/commit/6348b0a3de24d6aeebeaecdadf3141ab47680d60) the maintained app has engineering evidence only. [Feature coverage](recovery-status.md#feature-coverage) records its implementation and tests; this ledger records what to compare against, not what the replacement happens to offer. [#31](https://github.com/Mustayot/Mimikko/issues/31) remains open. No exhaustive inventory or runnable reference is claimed.

## Reference pins

[verified] The whole-file digests in the [input lock](../../tools/verification/ci.py) agree with the [upstream](../../upstream/README.md) and [baseline](../../baseline/README.md) records. [reported] Identity and X.509 fingerprints below come from [lineage](version-lineage.md) §2.1, not a fresh signature verification. Both packages are `com.mimikko.mimikkoui`. Matching that name, a signer subject or the platform build number alone is insufficient.

| Track | Version / code | Bytes | File SHA-256 | Signer certificate SHA-256 |
| --- | --- | ---: | --- | --- |
| L1: `upstream/official-2.7.6.apk`, original user experience | 2.7.6 / 8894 | 75,853,825 | `3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e` | `8382b5a77e93c499f900b19c03ffea5bf85b4c18108655519f9be84169deb101` |
| L3: `baseline/archived.apk`, patched v19 comparison only | 4.0.1 / 114514 | 77,954,996 | `a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207` | `37713bc7075b63b3623d4b3970e211f702c40c20a305b5e25f88bb31c1bbd291` |

[verified] The lock pins the L3 decode to Git tree `559b753601ce91890c468c1cbb66bc0611b6634a`. It is **not** an L1 decode. [reported] The pure launcher (1.0.1 / 962) shares L1's signer but not its package or product scope. Rebuilt v19 is neither the signed sample nor L1. Keep the legacy negative control and the original-user-experience control distinct.

[unverified] Device runs, direct signer validation and fresh screen captures: NOT_RUN. No Android emulator, adb or KVM device was available in the documentation environment. Historical observations and static evidence do not fill these slots. Only authorized private inspection is in scope; file presence does not establish permission for use in a build, local deployment or distribution.

## Static inventory

The [surface index](classic-surfaces.md) gives stable, individual keys for the patched manifest, settings, menu controls, public and private resources and service declarations. These leads include journeys absent from the candidate matrix. Verify against L1 before treating any as original. A static key can lead to many screens or none; discover unmapped states independently.

## Verdicts

For each evidence key, keep the following fields separate. Extend [feature coverage](recovery-status.md#feature-coverage) with the key and tested configuration rather than counting families as passes.

- **Reference**: L1 observed with configuration and evidence locator, L1 static, L3-only, inferred or UNKNOWN. Record the historical default before any action; leave it UNKNOWN when only a patched default or a replacement is known.
- **Material**: available, partial, unavailable or unknown; distinguish authorization for inspection, integration, local use and distribution. Unresolved rights block use, not the obligation to account for the gap.
- **Implementation**: owner issue, candidate revision, missing, fixture, independent equivalent or original behavior implemented. A different backend can still support an observed match.
- **Execution**: build and runtime each PASS, FAIL or NOT_RUN, separately by track and configuration. Include failed attempts and the precise blocker. A passed fixture is not a passed reference comparison.
- **Fidelity**: NOT_RUN, BLOCKED, MISSING, DIFFERENT, OBSERVED MATCH or APPROVED DEVIATION with register key. A match needs paired evidence for that exact scope. An exception never turns a difference into a match.

## Exception register

These product constraints come directly from [#7](https://github.com/Mustayot/Mimikko/issues/7). They authorize only the stated boundaries. No item-specific departure from the original experience has been approved here.

| Key and scope | Reason and alternative | User impact and limit | Authority |
| --- | --- | --- | --- |
| D1: real commerce, subscriptions, ads and paywalls excluded | Non-commercial operation; direct free access or explicitly local simulation instead | No money or real entitlement. Preserve catalog, previews, navigation, cancellation and resulting state; no invented rewards | #7, controlling product objective |
| D2: original operator dependency removed | Preserve operation via local state or independent service instead of requiring a live original account | Offline core; no original sign-in required. Not permission to discard profile, content, error states or service journeys | #7, controlling product objective |
| D3: modern Android compatibility | Adapt implementation to supported platform APIs rather than requiring an obsolete platform | Maintain the original interaction. Any visible compromise still needs its own disposition | #7, controlling product objective |

For each proposed departure add a unique key, affected ledger rows, L1 evidence, exact delta, reason, alternatives tried, user impact, version/configuration limits, explicit maintainer decision link and date, and retest trigger. Start PENDING and block acceptance until approved or corrected; retain rejected and expired decisions. No approval by silence, prior merge, missing content, unavailable service or passing CI. Approval does not grant material rights.

## Sources

- [Restoration objective](https://github.com/Mustayot/Mimikko/issues/7), [reference work](https://github.com/Mustayot/Mimikko/issues/31), [product vision](../product/vision.md).
- [Lineage](version-lineage.md) §2.1, [upstream samples](../../upstream/README.md), [baseline](../../baseline/README.md), [input lock](../../tools/verification/ci.py).
- [Integrated candidate](recovery-status.md#integrated-candidate), [material policy](../development/third-party-material.md), [runtime procedure](../development/build-and-test.md#product-runtime-evidence).
