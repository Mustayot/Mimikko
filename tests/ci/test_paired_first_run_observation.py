from contextlib import redirect_stdout
from io import StringIO
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest
from xml.sax.saxutils import quoteattr
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "verification"))
from paired_first_run_observation import (
    PACKAGES, Screen, Stage, observe, replay, resolve_fallback, root_for, summary,
)


def node(owner, kind="android.widget.FrameLayout", text="", bounds="[0,0][1080,1920]",
         clickable=False, enabled=True, children=""):
    attrs = dict(package=owner, text=text, bounds=bounds,
                 clickable=str(clickable).lower(), enabled=str(enabled).lower())
    attrs["class"] = kind
    return "<node " + " ".join(key + "=" + quoteattr(value) for key, value in attrs.items()) \
            + ">" + children + "</node>"


def xml(owner, body, *, rotation=0):
    return f'<hierarchy rotation="{rotation}">' + node(owner, children=body) + "</hierarchy>"


class Classification(unittest.TestCase):
    def test_distinguish_l1_welcome_and_agreement_without_tapping_agreement(self):
        p = PACKAGES["l1"]
        center = node(p, bounds="[414,1600][666,1710]", clickable=True)
        self.assertEqual((Screen.WELCOME, (540, 1655)), observe(xml(p, center), "l1"))
        sides = node(p, bounds="[51,1710][303,1820]", clickable=True) + node(
            p, bounds="[777,1710][1029,1820]", clickable=True)
        web = node(p, "android.webkit.WebView")
        self.assertEqual((Screen.AGREEMENT, None), observe(xml(p, web + sides), "l1"))
        self.assertEqual((Screen.UNOBSERVABLE, None), observe(xml(p, sides), "l1"))
        self.assertEqual((Screen.UNOBSERVABLE, None), observe(xml(p, web + center), "l1"))
        self.assertEqual((Screen.UNOBSERVABLE, None), observe(xml(p, center + center), "l1"))

    def test_candidate_titles_and_next_are_owned_and_visible(self):
        p = PACKAGES["candidate"]
        title = lambda s: node(p, "android.widget.TextView", s)
        nxt = node(p, "android.widget.Button", "NEXT", "[414,1590][666,1720]", True)
        back = node(p, "android.widget.Button", "Back", "[55,1700][315,1840]", True)
        self.assertEqual(Screen.WELCOME, observe(xml(p, title("Mimikko Home") + nxt), "candidate")[0])
        self.assertEqual(Screen.AGREEMENT, observe(
            xml(p, title("License agreement") + nxt + back), "candidate")[0])
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml(
            p, title("Mimikko Home") + title("License agreement") + nxt + back), "candidate")[0])
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml(
            p, title("License agreement") + nxt), "candidate")[0])
        outside = node("com.example.unrelated", "android.widget.Button", "NEXT", "[414,1590][666,1720]", True)
        self.assertEqual(Screen.UNOBSERVABLE, observe(
            xml(p, title("Mimikko Home") + outside), "candidate")[0])

    def test_exclude_wrong_window_disabled_bad_bounds_and_rotation(self):
        p = PACKAGES["l1"]
        center = node(p, bounds="[414,1600][666,1710]", clickable=True)
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml("android", center), "l1")[0])
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml(p, center, rotation=1), "l1")[0])
        stale = node(p, bounds="[414,1600][666,1710]", clickable=True, enabled=False)
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml(p, stale), "l1")[0])
        whole = node(p, clickable=True)
        self.assertEqual(Screen.UNOBSERVABLE, observe(xml(p, whole), "l1")[0])
        shallow = '<hierarchy rotation="0">' + node(p) + node(p) + '</hierarchy>'
        self.assertEqual(Screen.UNOBSERVABLE, observe(shallow, "l1")[0])

    def test_require_actual_fallback_not_resolver_or_app(self):
        fallback = "com.android.launcher3"
        self.assertEqual(fallback, resolve_fallback("priority=0\n" + fallback + "/.Launcher"))
        for result in ("No activity found", "android/com.android.internal.app.ResolverActivity",
                       PACKAGES["l1"] + "/.Launcher", PACKAGES["candidate"] + "/.Launcher",
                       "com.android.settings/.Settings"):
            self.assertIsNone(resolve_fallback(result))
        self.assertIsNotNone(root_for(xml(fallback, ""), fallback))
        self.assertIsNone(root_for(xml("android", ""), fallback))


class SyntheticAndroid:
    fallback = "com.android.launcher3"

    def __init__(self, track, return_to, reject_phase=None):
        self.package = PACKAGES[track]
        self.track = track
        self.return_to = return_to
        self.reject_phase = reject_phase
        self.window = "fallback"
        self.commands = []
        self.opens = 0

    def shell(self, *args):
        if args[:5] == ("cmd", "package", "resolve-activity", "--brief", "-a"):
            if self.reject_phase == "initial-fallback":
                return "android/com.android.internal.app.ResolverActivity"
            if self.reject_phase == "changed-fallback" and self.window == "fallback" and self.opens:
                return "com.example.other/.Home"
            return "priority=0\n" + self.fallback + "/.Launcher"
        if args == ("input", "keyevent", "KEYCODE_HOME"):
            self.commands.append("HOME")
            self.window = "fallback"
            return ""
        raise AssertionError(args)

    def act(self, package, action):
        assert package == self.package
        self.commands.append(action[0])
        if action == ["icon"]:
            self.opens += 1
            self.window = "welcome" if self.opens == 1 else self.return_to
        elif action[0] == "tap":
            assert self.window == "welcome"
            assert tuple(action[1:]) == (540, 1655)
            self.window = "unknown" if self.reject_phase == "after-tap" else "agreement"
        else:
            raise AssertionError(action)

    def capture(self):
        p = self.package
        if self.window == "fallback":
            return xml(self.fallback, "")
        if self.window == "unknown":
            return xml("android", "")
        center = "[414,1600][666,1710]"
        left = "[51,1710][303,1820]"
        right = "[777,1710][1029,1820]"
        button = lambda label, b: node(p, "android.widget.Button", label, b, True)
        if self.window == "welcome":
            ui = (node(p, "android.widget.TextView", "Mimikko Home")
                  if self.track == "candidate" else "")
            return xml(p, ui + button("Next", center))
        if self.track == "candidate":
            heading = node(p, "android.widget.TextView", "License agreement")
        else:
            heading = node(p, "android.webkit.WebView")
        return xml(p, heading + button("Back", left) + button("Next", right))


class Reentry(unittest.TestCase):
    def test_capture_both_possible_return_states_without_asserting_parity(self):
        for track in PACKAGES:
            for return_to, expected in (("welcome", Screen.WELCOME), ("agreement", Screen.AGREEMENT)):
                with self.subTest(track=track, wanted=expected):
                    device = SyntheticAndroid(track, return_to)
                    actual = replay(device, track, lambda device: device.capture(), lambda _: None)
                    self.assertEqual(expected, actual.state)
                    self.assertIsNone(actual.failed)
                    self.assertEqual(["icon", "tap", "HOME", "icon", "HOME"], device.commands)

    def test_missing_fallback_or_agreement_never_opens_reentry(self):
        for fault, wanted, actions in (
                ("initial-fallback", Stage.PRECONDITION, []),
                ("after-tap", Stage.ENTER_AGREEMENT, ["icon", "tap"]),
                ("changed-fallback", Stage.DEPART, ["icon", "tap", "HOME"])):
            with self.subTest(fault=fault):
                device = SyntheticAndroid("l1", "agreement", fault)
                actual = replay(device, "l1", lambda device: device.capture(), lambda _: None)
                self.assertIsNone(actual.state)
                self.assertEqual(wanted, actual.failed)
                self.assertEqual(actions, device.commands)

    def test_unclassified_reentry_is_not_treated_as_restart_or_retention(self):
        device = SyntheticAndroid("candidate", "unknown")
        actual = replay(device, "candidate", lambda device: device.capture(), lambda _: None)
        self.assertIsNone(actual.state)
        self.assertEqual(Stage.REENTER, actual.failed)


class Reporting(unittest.TestCase):
    def report(self, official, candidate, before="1", after="1"):
        with TemporaryDirectory() as temp, redirect_stdout(StringIO()) as output:
            work = Path(temp)
            for track, sample in (("official", official), ("candidate", candidate)):
                if sample is not None:
                    (work / f"{track}-observation.json").write_text(json.dumps(sample))
            status = summary(work, before, after)
        return status, output.getvalue()

    def test_record_difference_only_with_a_matched_profile(self):
        l1 = {"profile": "a" * 64, "blocked": None, "state": "welcome"}
        app = {**l1, "state": "agreement"}
        status, output = self.report(l1, app)
        self.assertEqual(0, status)
        self.assertIn("L1: welcome-restarted", output)
        self.assertIn("CANDIDATE: agreement-retained", output)
        self.assertIn("Matched API28 x86 profile; observed re-entry different", output)
        self.assertNotIn(l1["profile"], output)
        self.assertEqual(1, self.report(l1, {**app, "profile": "b" * 64})[0])

    def test_unknown_stage_transport_cleanup_failure_and_skips_never_pass(self):
        untrusted_line = "synthetic non-allowlisted raw field"
        l1 = {"profile": None, "blocked": untrusted_line, "state": None}
        status, output = self.report(l1, None, "0", "skip")
        self.assertEqual(1, status)
        self.assertIn("L1: BLOCKED isolated-runner", output)
        self.assertIn("CANDIDATE: NOT_RUN", output)
        self.assertNotIn(untrusted_line, output)
        otherwise_green = {"profile": "a" * 64, "blocked": None, "state": "welcome"}
        self.assertEqual(1, self.report(otherwise_green, otherwise_green, "1", "0")[0])
        self.assertEqual(1, self.report({**otherwise_green, "state": [untrusted_line]}, otherwise_green)[0])


if __name__ == "__main__":
    unittest.main()
