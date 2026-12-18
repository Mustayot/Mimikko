# Notebook protection and return

**PROVISIONAL, P5.** The original [NoteListFragment](../../reference/source/com/mimikko/mimikkoui/note/ui/list/NoteListFragment.java)
adds Lock or Unlock for eligible rows. Its [presenter](../../reference/source/com/mimikko/mimikkoui/note/ui/list/b.java)
distinguishes file and folder opening from the permanent Unlock operation.
[InputPswdLayout](../../reference/source/com/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout.java)
uses four masked digits, requires matching second input for setup, verifies an
existing PIN, and dismisses the prompt on Back before changing the list.

The local implementation keeps one app-private Notebook PIN verifier and typed
lock instances for existing memo, checklist and ordinary folder rows. Attempting
to open protected contents requires the PIN; editing does not remove the lock.
Permanent Unlock requires a separate PIN confirmation. Folder admission allows
its ordinary children until the user leaves that folder or backgrounds the app;
locked child folders and files still require authentication. A stale challenge
or a new lock on the same ID cannot reuse old authorization. The original
adapter displays titles on locked rows; a local legacy plain-text row has no
separate title, so its body is not displayed or searched when locked.

This is a local UI lock, not encryption of the private journal. It neither
imports original credentials nor requests login, and does not implement
forgotten-password reset. Protected subtrees cannot be moved/renamed/deleted via
ordinary structural controls, and the complete unencrypted Notebook export
requires unlocking all entries first. These deliberate local constraints avoid
silently exporting, deleting or declassifying protected material. Full original
behavior, PIN layout, Android keyboard/focus and 2.7.6 pairing are NOT_RUN.
