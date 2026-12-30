"""Compile the applied native Folder methods and draw-only scene against host doubles.

Run with the applied pinned Folder.java and the maintained ClassicFolderUnderlay.java.
Use --baseline with only Folder.java to run the same center and legacy expectations
against the preceding product donor.
"""

import argparse
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory


def method(source, name):
    start = re.search(r"^    (?:(?:private|protected|public) )?[A-Za-z][^\n{]*? "
                      + name + r"\(", source, re.M)
    if not start:
        raise ValueError(f"missing native method: {name}")
    end = re.search(r"^    }$", source[start.end():], re.M)
    if not end:
        raise ValueError(f"missing method end: {name}")
    return source[start.start():start.end() + end.end()]


DOUBLES = {
    "android/animation/ValueAnimator.java": """
        package android.animation;
        public final class ValueAnimator {
            public interface Update { void onAnimationUpdate(ValueAnimator a); }
            public static boolean manual;
            public static boolean enabled = true;
            public static boolean areAnimatorsEnabled() { return enabled; }
            public static ValueAnimator last;
            private Update listener;
            private float fraction;
            public long duration;
            public static ValueAnimator ofFloat(float... values) { return new ValueAnimator(); }
            public void setDuration(long ms) { duration = ms; }
            public void setInterpolator(Object linear) { if (linear != null) throw new AssertionError(); }
            public void addUpdateListener(Update update) { listener = update; }
            public Object getAnimatedValue() { return fraction; }
            public void start() { last = this; tick(manual ? 0f : 1f); }
            public void cancel() {}
            public void tick(float next) { fraction = next; listener.onAnimationUpdate(this); }
        }
    """,
    "android/view/animation/Transformation.java": """
        package android.view.animation;
        public final class Transformation {
            public float alpha = 1f;
            public void setAlpha(float value) { alpha = value; }
        }
    """,
    "android/view/animation/Animation.java": """
        package android.view.animation;
        public class Animation {
            public long duration = -1;
            public boolean fillAfter;
            protected void applyTransformation(float time, Transformation transform) {}
            public float sample() {
                Transformation transform = new Transformation();
                applyTransformation(1f, transform);
                return transform.alpha;
            }
            public void setDuration(long d) { duration = d; }
            public void setFillAfter(boolean fill) { fillAfter = fill; }
        }
    """,
    "android/view/animation/AlphaAnimation.java": """
        package android.view.animation;
        public class AlphaAnimation extends Animation {
            public final float from, to;
            public AlphaAnimation(float from, float to) { this.from = from; this.to = to; }
            protected void applyTransformation(float time, Transformation transform) { transform.setAlpha(to); }
        }
    """,
    "android/view/ViewTreeObserver.java": """
        package android.view;
        import java.util.ArrayList;
        public class ViewTreeObserver {
            public interface OnPreDrawListener { boolean onPreDraw(); }
            public final ArrayList<OnPreDrawListener> listeners = new ArrayList<>();
            public boolean isAlive() { return true; }
            public void addOnPreDrawListener(OnPreDrawListener l) { listeners.add(l); }
            public void removeOnPreDrawListener(OnPreDrawListener l) { listeners.remove(l); }
            public void frame() {
                for (OnPreDrawListener l : new ArrayList<>(listeners)) {
                    if (!l.onPreDraw()) throw new AssertionError("scene must not consume a frame");
                }
            }
        }
    """,
    "com/android/launcher3/R.java": """
        package com.android.launcher3;
        public final class R {
            public static final class id { public static final int classic_folder_underlay_owner = 1; }
        }
    """,
    "android/view/View.java": """
        package android.view;
        import android.view.animation.Animation;
        public class View {
            public static final int VISIBLE = 0, INVISIBLE = 4, GONE = 8;
            public int visibility, windowVisibility;
            public float alpha = 1f;
            public Object parent;
            private Animation animation;
            private final java.util.HashMap<Integer, Object> tags = new java.util.HashMap<>();
            public interface OnAttachStateChangeListener {
                void onViewAttachedToWindow(View view);
                void onViewDetachedFromWindow(View view);
            }
            private final java.util.ArrayList<OnAttachStateChangeListener> attachment = new java.util.ArrayList<>();
            public Object getTag(int key) { return tags.get(key); }
            public void setTag(int key, Object value) { tags.put(key, value); }
            public void addOnAttachStateChangeListener(OnAttachStateChangeListener l) { attachment.add(l); }
            public void removeOnAttachStateChangeListener(OnAttachStateChangeListener l) { attachment.remove(l); }
            public void detach() {
                attached = false;
                for (OnAttachStateChangeListener l : new java.util.ArrayList<>(attachment)) {
                    l.onViewDetachedFromWindow(this);
                }
            }
            private final ViewTreeObserver observer = new ViewTreeObserver();
            public Animation getAnimation() { return animation; }
            public void startAnimation(Animation a) { animation = a; }
            public void clearAnimation() { animation = null; }
            public void invalidate() {}
            public ViewTreeObserver getViewTreeObserver() { return observer; }
            public int getVisibility() { return visibility; }
            public int getWindowVisibility() { return windowVisibility; }
            public boolean attached = true;
            public boolean isAttachedToWindow() { return attached && parent != null; }
            public void setVisibility(int next) { visibility = next; }
            public Object getParent() { return parent; }
            protected void onDetachedFromWindow() {}
            protected void onWindowVisibilityChanged(int value) { windowVisibility = value; }
        }
    """,
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("underlay", type=Path, nargs="?")
    parser.add_argument("--baseline", action="store_true")
    parser.add_argument("--compare-before", type=Path,
                        help="compare untouched native methods to the applied predecessor")
    args = parser.parse_args()
    if not args.baseline and not args.underlay:
        parser.error("supply the actual maintained underlay file")
    source = args.folder.read_text(encoding="utf-8")
    native = ["centerAboutIcon"]
    opening_listener = ""
    open_request = ""
    folder_click = ""
    if not args.baseline:
        native += ["classicUnderlayTargets", "canUseClassicFolderUnderlay", "startClassicUnderlay",
                   "handleClose", "animateClosed", "onDetachedFromWindow", "onWindowVisibilityChanged",
                   "startAnimation", "isDropEnabled", "revealClassicUnderlay"]
        opening = method(source, "animateOpen")
        assert opening.index("openFolder.close(true)") < opening.index("startClassicUnderlay("), (
            "previous folder must release before a new owner masks the scene")
        start = opening.index("        anim.addListener(new AnimatorListenerAdapter() {")
        end = opening.index("\n        });", start) + len("\n        });")
        # Compile the actual anonymous open listener, not a copy of its policy. Scene is
        # the host fixture corresponding to the surrounding native Folder instance.
        opening_listener = opening[start:end].replace("Folder.this", "Scene.this")
        # Exercise the actual native open admission/mount prefix, then call the
        # existing native animator/listener probe. The actual Launcher click
        # supplies its same bound FolderIcon; no synthetic policy replaces it.
        cut = opening.index("        mContent.completePendingPageChanges();")
        open_request = opening[:cut].replace("Folder openFolder", "Scene openFolder")
        open_request += "        startNativeOpening();\n    }"
        launcher = args.folder.parent.parent / "Launcher.java"
        folder_click = method(launcher.read_text(encoding="utf-8"), "onClickFolderIcon").replace(
            "Folder folder", "Scene folder")

        assert "mClassicUnderlay.refresh();" in method(source, "onDragStart")
    if args.compare_before:
        prior = args.compare_before.read_text(encoding="utf-8")
        for name in ("onClick", "onBackKey", "onEditorAction", "onFocusChange", "getActiveTextView",
                     "closeComplete", "onDropCompleted", "bind", "beginExternalDrag"):
            actual = method(source, name)
            if name == "bind":
                # The dedicated footer probe owns the pre-bind retirement hook.
                actual = actual.replace("        retireClassicFolderFooter();\n", "")
            assert actual == method(prior, name), f"unrelated native method changed: {name}"
        print("PASS native rename, child activation, drag return and close/rebind code unchanged", flush=True)
    template = Path(__file__).with_name("ClassicFolderSceneProbe.java.in").read_text(encoding="utf-8")
    if args.baseline:
        template = re.sub(r"/\* SCENE_BEGIN \*/.*?/\* SCENE_END \*/", "", template, flags=re.S)
    template = template.replace("/* NATIVE OPEN LISTENER */", opening_listener)
    template = template.replace("/* NATIVE OPEN REQUEST */", open_request)
    template = template.replace("/* NATIVE FOLDER CLICK */", folder_click)
    template = template.replace("/* NATIVE METHODS */", "\n\n".join(method(source, n).replace("Folder.this", "Scene.this") for n in native))
    with TemporaryDirectory(prefix="classic-folder-scene-") as temporary:
        root = Path(temporary)
        files = dict(DOUBLES)
        files["ClassicFolderSceneProbe.java"] = template
        if not args.baseline:
            files["ClassicFolderUnderlay.java"] = args.underlay.read_text(encoding="utf-8")
        paths = []
        for name, body in files.items():
            path = root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(body, encoding="utf-8")
            paths.append(str(path))
        compiler = [shutil.which("javac")] if shutil.which("javac") else [
            "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
        subprocess.run(compiler + ["-source", "8", "-target", "8", "-Xlint:-options",
                       "-d", str(root), *paths], check=True)
        subprocess.run(["java", "-cp", str(root),
                        "com.android.launcher3.folder.ClassicFolderSceneProbe"], check=True)


if __name__ == "__main__":
    main()
