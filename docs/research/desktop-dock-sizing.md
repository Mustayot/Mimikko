# M163: Apply Home icon sizing to the dock

**Source checkpoint only; not implemented here.** Ordinary Home →
Desktop settings → Icon layout → App icon size → Back and cold Home.

## Frozen donor and current gap

- [L3 DeviceProfile](../../reference/source/com/android/launcher3/k.java)
  applies the stored K45 fraction to `vy` before workspace fitting.
  [BubbleTextView](../../reference/source/com/android/launcher3/BubbleTextView.java)
  uses that icon size for normal app controls. The already separate
  dock label-blanking rule stays independent of the K47 text slider.
- [Hotseat.iz](../../reference/source/com/android/launcher3/Hotseat.java)
  uses that same profile size for the actual popup-free All Apps
  drawable's square bounds. It keeps the existing button and rank.
- [The current maintained renderer](../../app/launcher3.patch) binds
  the settings value but restricts BubbleTextView fitting to the desktop
  and open-folder children. [DockButton](../../app/src/main/java/com/android/launcher3/DockButton.java)
  retains a fixed square from attachment, leaving the entire dock unchanged.

## Proposed boundary

Apply the existing icon-size value to real native dock app shortcuts
and the real All Apps drawable after return and cold rebind, with
fitting to the current cell. Keep label visibility, folder choices, open
folder text, drag, the exact choice among the four drawer marks, its
click and long-press hit region, rank, activity, and stored placement
unchanged. No profile, extra preference, permissions, private data,
wallpaper or APK render changes are implied. Installed and paired
official 2.7.6 remain NOT_RUN.
