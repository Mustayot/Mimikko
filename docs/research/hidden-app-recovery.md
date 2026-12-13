# Hidden apps recovery

[Partial #12](https://github.com/Mustayot/Mimikko/issues/12) and [#33](https://github.com/Mustayot/Mimikko/issues/33): **M84 password → M76 hidden apps → add, restore or launch**. L3 static evidence, provisional candidate. L1 defaults UNKNOWN and all Android tracks NOT_RUN.

## Recovered route

| L3 method | Recovered branch | Known difference |
| --- | --- | --- |
| `Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->onCreate(Landroid/os/Bundle;)V`, presenter `a;-><init>(Landroid/app/Activity;)V` | First entry sets up a pattern by default. Later entry requires the saved mode. The gate treats pattern and four-digit numeric input separately | Locally drawn or accessible gesture controls, no archived skin or keyboard dependency. Credential is private to this candidate |
| Presenter `a;->gv(Ljava/lang/String;)Z`, `gw(Ljava/lang/String;)V`; `Ldef/boc;->qt(I)Z` | A gesture needs at least three nodes. Numeric entry submits at four digits. First entry collects and matches a second entry. A mismatch returns to setup; successful enrollment returns to the unlock prompt | No logs or input saved in Activity state. Both modes erase submitted local input; screen closure revokes the grant |
| Presenter `a;->ajX()V`, `ajW()V`, `gv(Ljava/lang/String;)Z` | An unchanged password mode can reset only after matching the old value. Switching modes also asks for the prior value. A matched normal entry opens `/apphider/main`; wrong input does not route | Keep the previous verifier until a complete replacement is written. Closing, abandoning, an unreadable record or a stale confirmation must not remove it. No new reset or migration route |
| `AppHiderActivity;->az(Ljava/util/List;)V`, `bn(Landroid/view/View;)V`, `a(Ljava/util/List;Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuBridge;)V`, `b(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V` | Bind hidden list, open app selection, restore from the row's delete action, and launch the selected entry | Use the maintained app catalog, Add confirmation and a visible Restore button; original swipe animation, icons and exact layouts are not restored. The launch adapter resolves an exact component and Android profile; never use the archived package-name fallback |

Enter through **Overview → Hidden apps** or the equivalent existing quick-menu action. Add from currently available apps and confirm; cancel makes no changes. Restore returns an entry to the drawer. The list and changes use the existing saved component/profile choices, including preservation across an unavailable profile. Selecting a hidden row launches only a currently valid exact activity. A pending selection is rechecked against the platform's launchable list before committing; one stale target rejects the batch.

## Local lock boundary

[HiddenAppSession](../../app/src/main/java/com/android/launcher3/HiddenAppSession.java) guards list reveal, selection writes and launch; the same [catalog](../../app/src/main/java/com/android/launcher3/DrawerCatalog.java) still filters the ordinary drawer, predictions and search. No protected destination is available before the current session unlocks. Leaving Home, closing the panel, replacing the credential or refreshing the catalog invalidates a grant or stale callback. Reopening always asks for the credential. First-time setup does not access any previous installation or device secret.

The [credential record](../../app/src/main/java/com/android/launcher3/HiddenAppCredential.java) is written atomically in private app storage with a fresh salt and PBKDF2-HMAC-SHA256 verifier. Bad or unreadable records fail closed. No plaintext credential, imported password, server, logging, shortcut around reset or export. Existing hide choices do not themselves imply that an older candidate had a password. The panel requests Android's secure window flag. This is a local launcher gate, not device-level app access control: pinned icons, other launchers, operating-system settings and notification surfaces are separate. A legacy four-digit PIN is low entropy. Do not claim that a compromised OS or app filesystem is protected.

## Validation and repeat

- [State tests](../../app/src/test/java/com/android/launcher3/HiddenAppSessionTest.java) use file storage and synthetic codes; assert replay, mismatch, malformed records, exact reset type and no protected action before unlock. No official credential was read.
- A JDK 21 host test compiled the actual panel, credential, session and catalog against Android UI doubles. Four cases exercise enrollment, mandatory unlock, exact same-package profile dispatch via the existing launcher seam, stale views and profile loss, hide/restore and canceled, failed and stale writes. This is not the Android UI, rendering, OS credentials, picker or IPC.
- On a disposable offline API 27 and current image, verify hidden entry from each actual menu, minimum pattern, four digits, wrong and canceled confirmation, change and switch after matching the old input, and cold reopen. Hidden app labels should not appear on the gate. Try app uninstall or a paused profile between selecting and confirming, then resume/reinstall. Distinguish the exact profile when both contain the same activity. Verify Android keyboard/accessibility, navigation Back, drawer and search suppression, visible Restore, screenshots and launcher-role return. Run separate L1 and L3 passes when authorized; visual and password behavior remain unqualified.

## Sources

- Under `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/apphider/`: `AppHiderPasswordActivity.smali`, `a.smali` (constructor 73–274, pattern switch 408–449, labels 470–714, transitions and input 1083–1410), `a$1.smali`, `States.smali`, and `AppHiderActivity.smali`.
- `archived/decoded/smali_classes2/com/uchia/patternview/UltimatePatternView.smali`, `archived/decoded/smali_classes3/def/boc.smali` (gesture rule), `bof.smali` (number cells). The original two-int callback registers a cell handler; it does not set the grid size.
- L3 string aliases `dc`–`dn` from `archived/decoded/smali/com/android/launcher3/ba$q.smali`, resolved through `archived/decoded/res/values/public.xml` and `strings.xml`. [Entry paths](core-screen-parity.md#gesture-and-menu-ownership), [feature coverage](recovery-status.md#feature-coverage).
