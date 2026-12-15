"""Run the real HomeFigure accessibility overrides against Android/owner signature doubles."""

import importlib.util
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
SPEC = importlib.util.spec_from_file_location("java_recovery", ROOT / "tools/analysis/java-recovery.py")
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)

# Compile exact maintained source, not a copy of the methods under test. The owner
# double exposes independent visibility and touch gates, not an Android window.
DOUBLES = {
    "SuppressLint.java": """package android.annotation;
        public @interface SuppressLint { String[] value(); }""",
    "Context.java": """package android.content;
        public class Context { public String getString(int key) { return "label:" + key; } }""",
    "Bundle.java": "package android.os; public class Bundle { }",
    "Build.java": """package android.os;
        public class Build { public static class VERSION { public static int SDK_INT = 28; } }""",
    "ViewConfiguration.java": """package android.view;
        import android.content.Context;
        public class ViewConfiguration {
            public static ViewConfiguration get(Context ctx) { return new ViewConfiguration(); }
            public static int getLongPressTimeout() { return 500; }
            public int getScaledTouchSlop() { return 8; }
        }""",
    "MotionEvent.java": """package android.view;
        public abstract class MotionEvent {
            public static final int ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2,
                ACTION_CANCEL = 3, ACTION_POINTER_DOWN = 5, ACTION_POINTER_UP = 6, FLAG_CANCELED = 32;
            public abstract float getX(); public abstract float getY();
            public abstract float getX(int i); public abstract float getY(int i);
            public abstract int getPointerCount(); public abstract int getFlags();
            public abstract int getActionMasked(); public abstract long getEventTime();
        }""",
    "AccessibilityNodeInfo.java": """package android.view.accessibility;
        import java.util.HashSet;
        public class AccessibilityNodeInfo {
            private final HashSet<Integer> actions = new HashSet<>();
            public static final class AccessibilityAction {
                final int id;
                public AccessibilityAction(int id, CharSequence label) { this.id = id; }
            }
            public void addAction(AccessibilityAction action) {
                if (!actions.add(action.id)) throw new AssertionError("duplicate action");
            }
            public boolean has(int id) { return actions.contains(id); }
        }""",
    "R.java": """package com.android.launcher3;
        public class R {
            public static final class id { public static final int bird_sleep = 5, bird_settings = 6; }
            public static final class string {
                public static final int fixture_label = 1, bird_sleep = 2, bird_settings = 3;
            }
        }""",
    "ReactionController.java": """package org.mimikko.launcher.companion;
        final class ReactionController {
            enum Hit { MISS, HEAD, BODY }
            enum Motion { SLEEP }
        }""",
    "HomeCompanion.java": """package org.mimikko.launcher.companion;
        final class HomeCompanion {
            boolean visible, touch, idle;
            int jumps;
            boolean canPresentFixture() { return visible; }
            boolean canReact() { return visible && touch; }
            boolean canTap() { return canReact() && idle; }
            void editPage() { throw new AssertionError("not a touch test"); }
            void setTeal(boolean value) { throw new AssertionError("not a touch test"); }
            void showPage(long page) {
                if (page != HomePages.SERVICE) throw new AssertionError("wrong page");
                jumps++;
            }
            void reacted(ReactionController.Motion motion) { }
        }""",
    "FigureView.java": """package org.mimikko.launcher.companion;
        import android.content.Context;
        import android.os.Bundle;
        import android.view.MotionEvent;
        import android.view.accessibility.AccessibilityNodeInfo;
        public class FigureView {
            static final int NATIVE_ACTION = 16;
            final Context context;
            boolean shown, rejectTap, clickable;
            int taps, nativeDispatches;
            FigureView(Context context, Object attrs) { this.context = context; }
            Context getContext() { return context; }
            void setContentDescription(String text) { }
            public void setActive(boolean value) { }
            boolean isShown() { return shown; }
            void setClickable(boolean value) { clickable = value; }
            void removeCallbacks(Runnable callback) { }
            void postDelayed(Runnable callback, long delay) { }
            Parent getParent() { throw new AssertionError("not a touch test"); }
            static final class Parent {
                void requestDisallowInterceptTouchEvent(boolean disallow) { }
            }
            public boolean onTouchEvent(MotionEvent event) { return false; }
            ReactionController.Hit hit(float x, float y) { return ReactionController.Hit.MISS; }
            public boolean performClick() { return true; }
            boolean tap(ReactionController.Hit target) {
                if (target != ReactionController.Hit.BODY) throw new AssertionError("wrong hit");
                taps++;
                return !rejectTap;
            }
            void reacted(ReactionController.Motion motion) { }
            public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
                info.addAction(new AccessibilityNodeInfo.AccessibilityAction(NATIVE_ACTION, "native"));
            }
            public boolean performAccessibilityAction(int action, Bundle args) {
                nativeDispatches++;
                return action == NATIVE_ACTION;
            }
        }""",
}


class HomeFigureAccessibility(unittest.TestCase):
    def test_real_offer_and_dispatch(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Home figure accessibility probe NOT_RUN: install a JDK 17+")
        template = ROOT / "tests/analysis/HomeFigureAccessibilityProbe.java.in"
        inputs = {**DOUBLES, **{name: (APP / name).read_text(encoding="utf-8")
                               for name in ("HomeFigure.java", "HomePages.java", "HomeTouch.java")},
                  "HomeFigureAccessibilityProbe.java": template.read_text(encoding="utf-8")}
        with tempfile.TemporaryDirectory(prefix="home-figure-actions-") as tmp:
            directory = Path(tmp) / "classes"
            self.assertEqual(recovery.compile_probe(java, directory, inputs).returncode, 0,
                             "Could not compile HomeFigure accessibility probe")
            result = subprocess.run([java, "-cp", ".",
                                     "org.mimikko.launcher.companion.HomeFigureAccessibilityProbe"],
                                    cwd=directory, capture_output=True, timeout=20)
        self.assertEqual(result.returncode, 0, "HomeFigure accessibility probe diverged")
        self.assertEqual(result.stdout.strip(),
                         b"16 offer/dispatch combinations; stale and rejected controls passed")
