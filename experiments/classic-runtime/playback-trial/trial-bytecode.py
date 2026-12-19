"""Assemble only the compiled trial dependency set; no assets, other instrumentation or host fixtures."""
import sys
from pathlib import Path
from zipfile import ZipFile

TOP = set("""
ClassicActionTiming ClassicActions ClassicAppearance ClassicConnectivity ClassicExport ClassicFrame
ClassicGaze ClassicGeometry ClassicGesture ClassicGlWindow ClassicGles ClassicHeldFrame ClassicHitAreas
ClassicHomePlayback ClassicMotionState ClassicPack ClassicPerformer ClassicPlaybackProof ClassicPlaybackTrial
ClassicPosition ClassicPositionInput ClassicPower ClassicReadiness ClassicRenderLoop ClassicRuntime
ClassicSelectionStore ClassicSession ClassicShake ClassicSurface ClassicVariant ClassicVerifiedFiles
ClassicVisualPack ClassicVoice ClassicVoiceProfile ClassicWardrobe ClassicWardrobeEntry CompanionDisplayControls
CompanionVoiceControls PlaybackActivity PlaybackEvidence PlaybackRunner PlaybackSpec PlaybackTrialOwner
VisualSurfaceLease
""".split())
PACKAGE = Path("org/mimikko/launcher/companion")


def entries(classes):
    found = set()
    for file in sorted(classes.rglob("*.class")):
        rel = file.relative_to(classes)
        owner = file.stem.split("$", 1)[0]
        if rel.parts[:1] == ("def",) or rel.parts[:2] == ("jp", "live2d"):
            yield file, rel
        elif rel.parent == PACKAGE and owner in TOP:
            if file.stem == owner:
                found.add(owner)
            yield file, rel
    if found != TOP:
        raise ValueError("Incomplete playback trial bytecode")


if __name__ == "__main__":
    classes, dest = map(Path, sys.argv[1:])
    inputs = list(entries(classes))
    with ZipFile(dest, "x") as out:
        for file, rel in inputs:
            out.write(file, rel.as_posix())
