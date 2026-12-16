# P9 → M235 → M234 local wallpaper settings

**PROVISIONAL #17/#14/#33.** This is the native offline branch of the
original Wallpaper tile. It is not the existing substitute scene gallery
and does not replace wallpaper scrolling, contrast or workspace settings.

## Source

- The P9 wallpaper quick tile routes to `/wallpaper/main`.
  [M235 WallpaperMainActivity](../../reference/source/com/mimikko/wallpaper/activity/WallpaperMainActivity.java)
  opens the native `/wallpaper/setting` top action separately from remote
  wallpaper lists and searches. The candidate exposes Settings and reports
  the native catalog unavailable, rather than importing fixture art.
- [M234 WallpaperSettingActivity](../../reference/source/com/mimikko/wallpaper/activity/WallpaperSettingActivity.java),
  [layout c6](../../archived/decoded/res/layout/c6.xml) and
  [slot layout hq](../../archived/decoded/res/layout/hq.xml) put Local
  Wallpapers above the weekly and rotating switches. Hidden account rows
  remain absent. Local Wallpapers opens Android's Gallery role/app.
  Seven Monday-first slots and seven numbered slots are independent.
  The settings mode is initially off; enabling either mode deselects the
  other without losing either deck. The original receives one picked file
  for the exact request/position.
- Tracked [bmo](../../reference/source/def/WallpaperUtils$bmo.java)
  reads the weekly index in `Asia/Shanghai`, with no fallback when that
  slot is empty. The rotating helper advances from a saved cursor, checks
  six possible positions of the seven and skips empty/missing copies.
  The legacy tips describe automatic midnight/gesture changes; this slice
  makes no automatic change and has no Home-lifecycle hook, receiver,
  scheduled work, or background apply. The local mode selects which
  deck the user configures, not a running automation.

## Connected path

Open P9 **Wallpaper → Wallpaper Settings**. Pick one still image for a
slot using Android's normal document picker. The app uses a single
read-only result owned by that view and exact slot generation, with no
persisted URI, metadata or storage permission. Its existing bounded
Photo decoder orients the image and a new normalized JPEG is kept only
after preview and **Save**. No source URI is retained or reopened after the draft,
and the source is never changed or removed. Committed copies live in private
no-backup storage and survive ordinary reopen. Clearing a slot asks
confirmation, removes only its now-unreferenced managed copy and
does not change the active wallpaper.

Review a saved slot directly or use the configured deck's
**Preview today’s slot** / **Preview next slot**. The latter honors the
source day/cursor selection without automatically changing anything.
Only a further explicit **Set Home wallpaper** confirmation calls
the [Android WallpaperManager](https://developer.android.com/reference/android/app/WallpaperManager)
with `FLAG_SYSTEM`, no separate lock-screen request and no OS
backup permission for that image. Gallery or apply refusal is visible.
No existing scene, source file, or wallpaper is read or trimmed, and the
original view's enabled switches are not represented as working
automation. For the explicit rotating operation the cursor advances only
on Android's nonzero acceptance ID; this intentionally does not advance
on an unsupported/failed application. Configuration changes invalidate
stale drafts and confirmations. Each confirmed write requires its own focused, attached settings or confirmation
window and an unlocked foreground owner at the point of publication or
system handoff. Pausing, losing that window's focus or detaching retires
the grant permanently. The document picker and read-only preview do not
inherit a write grant. The date/slot is rechecked again before apply.
A call already submitted to Android can finish after leaving and cannot
be recalled: an acknowledged wallpaper change is reported as such,
even when a retired grant prevents saving the rotation cursor. A
confirmed local record that already committed is not rolled back.
Nothing is retried automatically. The independent scene preview setting
may still cover the system wallpaper in Mimikko.

## Evidence

[Host fixtures](../../tests/ci/test_wallpaper_slots.py) use generated
miniature images and Android method doubles only: 22 state, 32 private
store, 22 Android transport, and seven result/preview receipt controls. The exact queued Activity owner probe
adds 16 pause, focus, lock, cancel, fresh re-entry and receipt controls.
The P9 owner harness separately checks exact dispatch and stale,
locked, unfocused and disposed tiles. Scoped Java compilation used the
real wallpaper, Photo and P9 sources against API 35 with Launcher
seams; AAPT2 compiled both locales. The exact system
effect, picker/denied-provider behavior, launcher-versus-system visuals,
focus and paired 2.7.6 comparison remain **NOT_RUN**. Verify these with
isolated synthetic imagery before acceptance. No historic catalog,
automatic wallpaper changes, account state, wallpaper setup or backup
migration beyond the app-owned record is claimed.
