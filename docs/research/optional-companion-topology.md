# Separate optional Companion page: local rehearsal and activation prerequisites

**Inactive.** This does not change the maintained Overview or restore the donor's physical
page yet. Draft #299 changes the presentation and role controls on structural screen 0, not
the screen itself. The separate-page rehearsal keeps an independently typed durable ID 1000,
derived from the L3 ledger. Its safety fallback to an ordinary Home when the selected role
disappears is not a verified donor behavior: the ledger records that the donor's removal
confirmation rejects the selected Home. Do not infer L1 behavior from this rehearsal.

## Executable invariants

[CompanionPageTopology](../../app/src/main/java/com/android/launcher3/CompanionPageTopology.java)
separates durable desktop order, visible desktop order and the older positional backup order.
[CompanionPageTopologyStore](../../app/src/main/java/com/android/launcher3/CompanionPageTopologyStore.java)
rehearses atomic reservation, rank, membership, generation, selected-home fallback and rollback
against file SQLite. It never moves a favorite or a widget allocation.
[CompanionWorkspaceProjection](../../app/src/main/java/com/android/launcher3/CompanionWorkspaceProjection.java)
consumes one already-authorized, complete model snapshot. Its UI-only view hides only the parked
desktop role's direct items, folder descendants and widgets; durable cells and unrelated rows stay
untouched. It denies an old bind owner, mismatched rank, copied or duplicate item, missing or cyclic
container owner, and any absent topology authority. The native provider, loader, bind and
Overview transition call chain is now connected behind a constant-off activation interlock.
With that interlock off, no typed record is created or used in the app.

The [boundary probe](../../tests/analysis/run-companion-topology-boundary-probe.py) exercises the
actual generated pinned LoaderTask, LoaderResults, Launcher bind methods and allocator with Android
peers. It demonstrates that #299's unchanged loader prunes an empty parked row but visibly binds a
populated one; omitting only its rank still queues role items and widgets. It uses the exact
DesktopStore rank query with file SQLite to show an unchanged legacy ordinary backup ordinal becomes
ID 1000. It also exposes destination reassignment for late shortcuts and vacancy-driven cancellation
or placement for pending widgets. When supplied a **synthetic** authorized snapshot, the dormant
typed projection passes the filtered cells to the actual native binder/deferred logic without exposing
the parked screen, any of its cells, or losing Services. It does not test actual Android rendering.

## One activation boundary, not four independent switches

1. **Ownership and migration.** Obtain the provider's allocator snapshot and pending IDs under a
   common serialized owner. Claim ID 1000 and write the role type/revision, durable rank and
   ordinary-home fallback in one transaction, or leave the old presentation/layout untouched.
   Retain screen 0 and all of its preexisting cells. Do not infer role type from the numeric ID;
   an ordinary screen, orphan cell or pending allocation may already own it. The allocator's
   in-memory max and every allocation/reservation entry must acknowledge the claim before the first
   bind publication. #299's presentation membership must migrate as part of the same decision.
2. **Complete model and bind.** Keep the typed parked row and its cells durable during LoaderTask
   prune, order publication and ordinary page cleanup. Under the same model lock capture committed
   topology, all cell owners and a bind token. Use the UI-only view, not a replacement durable
   order, for first-page and deferred binding. Recheck the view's token on delayed/resumed native
   callbacks and refuse an incomplete snapshot. Preserve independently mounted Services. The
   native QSB-first screen-0 promotion is incompatible with L3's role-first initial placement;
   reconcile that visible order without discarding or reallocating structural screen 0.
3. **Pending work.** Tag shortcut/widget allocations, delayed results and restored configuration
   slots with the exact committed owner and generation. A stale shortcut must not call the
   native automatic new-screen fallback or land on a same-ID replacement. Preserve the current
   widget row and exact restore coordinates; release only a newly allocated transient widget ID
   actually owned by the stale request. Block a topology transition instead if the native pending
   ownership cannot be demonstrated.
4. **Backup and restore.** Keep all preexisting legacy backup ordinals on the ordinary-only view;
   exclude typed role cells in both scan and restore without confusing them with orphan rows.
   Preserve existing Home/profile/Services data. Treat any optional role placement export as an
   explicitly versioned contract; never reinterpret old positional backups or silently claim
   those snapshots include role-owned widgets.

The non-activated integration connects the provider reservation fence, persisted typed role and
fallback, model/view projection, fresh native bind tickets and pending-result destination fence.
With the interlock off, ordinary overflow placement appends to the same mutable rank list that
the legacy writer publishes. The [host regression](../../tests/ci/test_workspace_ordinary_allocation.py)
checks that the next ordinary ID can be 1000 and that both favorites still join to ranked screens
after a SQLite reopen. Pass the materialized pinned `model/AddWorkspaceItemsTask.java` to the test
script to include native free-space search. The typed path works on a separate ordinary-only list
so filling it cannot mutate the durable parked role.
The typed ordinary auto-placement path admits a new screen and its favorite in one SQLite transaction;
ordinary rank publication avoids the old table replacement for a typed record; ordinary remove
and prune check committed role/default Home inside the same deletion transaction. The joined
backup adapter reads this same marker and rank in the caller's snapshot and preserves the v1/v2
ordinary-only wire. Before any activation, review manual extra-page drops, work-profile automatic
folder placement, grid/rotation normalization and native reload ownership as distinct from the
isolated automatic placement case. Nothing here claims an active Android build, device result,
original role media or paired official 2.7.6 acceptance.

### Pending shortcut and widget returns across a native rebind (#10/#12/#18)

A model ticket can retire before Android delivers the UI's next `startBinding`. The inactive
typed path now holds the first scoped result across that interval and consumes it only on a
live view. A fresh bind to the same persisted destination may continue; a changed generation,
missing ordinary page or altered destination cannot use the ordinary shortcut fallback or move a
widget. A rank in the still-current cached topology does not qualify a dropped layout: a successful
scoped result must also own the exact currently attached `CellLayout` under this workspace. A
missing layout is rejected, not replaced by a new page. A genuinely untyped legacy shortcut still
has its ordinary fallback. Scoped widget bind/configure and existing-slot callbacks likewise do not
proceed without that layout; rejected widget allocation cleanup remains serialized with favorite
writes. Existing role-only saved receipts still mean typed role 1000; an untyped launcher never
creates a typed receipt from the screen number. The host [result/Parcel probe](../../tests/analysis/run-companion-pending-epoch-probe.py)
exercises the generated native handler and legacy fallback with removed, detached, wrong-owner
and normally attached layouts, plus requeue and stage-copy logic. Runtime Android result
delivery, actual widget-host cleanup, work-profile folder creation, manual overflow drops and
paired migration/restore remain **NOT_RUN**; this is not permission to enable the physical page.

An accepted existing-widget reconnect queues a worker write after closing its consent prompt.
That write may run after a committed park and re-add of the same page, with the old favorite
otherwise unchanged. The existing slot CAS now also requires the captured typed topology
revision, a visible destination, and the exact durable screen rank row in the same SQLite
statement. It does not allocate a new cell, change order, or repeat consent automatically.
A genuinely untyped reconnect does not query topology tables, even on numeric screen 1000.
Verified on the host using the actual reconnect callback and native worker method against
disposable SQLite, including same-ID re-add, current ordinary and role destinations, lost
slot/host-ID ownership and missing topology. Android/provider runtime and paired L1 remain
**NOT_RUN**. This does not qualify new-widget placement or existing-widget configuration writes
at their own durable boundaries.

### Pending drop ownership before the Android request (#12/#13/#18)

The desktop drag animation freezes the accepted cell and spans instead of reading the next
hover's mutable geometry. A newer drag, replaced handoff, detached Workspace, or native page clear retires the old
callback, even when an untyped screen is immediately rebuilt with the same ID. A bound typed desktop additionally requires the same active layout and bind ticket
before starting Android consent/configuration. While loading or another system request owns
the launcher, the old animation returns silently without clearing or finishing that request.
A newly occupied widget cell, stale ticket, or
uncommitted extra typed screen starts no request. Untyped pages retain their normal admission,
including a legacy ordinary numeric 1000. The existing #311 receipt/worker checks still own the
post-request path.

The [applied native callback probe](../../tests/analysis/run-pending-drop-handoff-probe.py)
reproduces retargeted geometry while an old animation was still finishing, stale untyped
delivery during and after the actual native page clear, and a superseded pending request. It
checks current, duplicated, superseded, moved, full, and uncommitted destinations. This is a host qualification,
not a real system prompt or device claim. The general native extra-page rank and item update
are still separate worker operations; a typed overflow that needs external consent must not be
treated as complete until a confirmed page-admission handoff is implemented. This change
does not enable the optional topology, change legacy allocation, or restore the bulk-drawer path.
