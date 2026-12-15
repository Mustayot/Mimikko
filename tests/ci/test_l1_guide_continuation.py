"""Synthetic controls for reading an already-running L1 guide without accepting terms."""
from pathlib import Path
import sys
import unittest
from xml.sax.saxutils import quoteattr

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "verification"))
import l1_guide_continuation as probe


APP = probe.PACKAGES["l1"]
FALLBACK = "com.android.launcher3"
PROFILE = "1" * 64


def node(package=APP, key=None, kind="android.widget.FrameLayout", label="",
         bounds="[0,0][1080,1920]", active=False, enabled=True, body=""):
    attrs = {"package": package, "class": kind, "text": label, "bounds": bounds,
             "enabled": str(enabled).lower(), "clickable": str(active).lower()}
    if key:
        attrs["resource-id"] = package + ":id/" + key
    return "<node " + " ".join(k + "=" + quoteattr(v) for k, v in attrs.items()) + ">" + body + "</node>"


def screen(pane, package=APP, *, guide=True):
    content = node(key="aej", body=pane) if guide else pane
    return '<hierarchy rotation="0">' + node(package, body=content) + '</hierarchy>'


def next_button(key="e_", label="", enabled=True):
    return node(key=key, label=label, bounds="[410,1650][670,1750]", active=True, enabled=enabled)


def agreement(label, inline=""):
    text = node(label=inline, kind="android.widget.TextView")
    web = node(key="af2", kind="android.webkit.WebView", body=text)
    return (web + node(key="c4", bounds="[53,1720][310,1820]", active=True)
            + node(key="c5", label=label, bounds="[770,1720][1027,1820]", active=True))


class SyntheticDevice:
    def __init__(self, *, consent="同意并继续", return_state="agreement", failure=None):
        self.actions = []
        self.page = "welcome"
        self.consent = consent
        self.return_state = return_state
        self.failure = failure

    def profile(self):
        return PROFILE if self.failure != "profile" else "2" * 64

    def installed(self, track, expected):
        assert track == "l1" and expected == probe.classic.L1

    def dump(self):
        if self.page == "welcome":
            return screen(next_button(enabled=self.failure != "disabled"))
        if self.page == "agreement":
            return screen(agreement(self.consent))
        return screen("", package=FALLBACK, guide=False)

    def shell(self, *args):
        if args[:4] == ("cmd", "package", "resolve-activity", "--brief"):
            if self.failure == "unknown-home":
                return "android/com.android.internal.app.ResolverActivity"
            return "activity\n" + FALLBACK + "/.Launcher"
        assert args == ("input", "keyevent", "KEYCODE_HOME") and self.page == "agreement"
        self.actions.append("home")
        self.page = "fallback"

    def act(self, package, action):
        assert package == APP
        if action == ["tap", 540, 1700]:
            assert self.page == "welcome"
            self.actions.append("welcome-next")
            self.page = "agreement"
        elif action == ["icon"]:
            assert self.page == "fallback"
            self.actions.append("warm-icon")
            self.page = self.return_state
        else:
            raise AssertionError("Unexpected action: " + repr(action))


class Observation(unittest.TestCase):
    def execute(self, device):
        emitted = []
        result = probe.observe_guide(device, {"profile": PROFILE}, lambda d: d.dump(),
                                     lambda _: None, emitted.append)
        return result, emitted

    def test_diagnostic_flags_do_not_change_or_replace_the_oracle(self):
        xml = screen(agreement("private", "do not print"))
        self.assertEqual("ids=1001011 web=1110 back=111 forward=111", probe.shape(xml))
        anonymous = xml.replace(APP + ":id/af2", "")
        self.assertEqual("ids=1000011 web=1010 back=111 forward=111", probe.shape(anonymous))
        self.assertEqual(probe.Screen.UNOBSERVABLE, probe.observe(anonymous)[0])
        self.assertEqual("foreign-or-invalid", probe.shape(screen(agreement(""), package="android")))
        d = SyntheticDevice()
        emitted = []
        status = probe.observe_guide(d, {"profile": PROFILE},
                                     lambda d: d.dump().replace(APP + ":id/af2", ""),
                                     lambda _: None, emitted.append)
        self.assertEqual(probe.Stage.AGREEMENT, status)
        self.assertEqual(["welcome-next"], d.actions)
        self.assertEqual(5, sum(line.startswith("L1 SHAPE ") for line in emitted))
        self.assertNotIn(d.consent, " ".join(emitted))

    def test_capture_fault_never_prints_exception_text(self):
        d = SyntheticDevice()
        emitted = []
        status = probe.observe_guide(d, {"profile": PROFILE}, lambda _: "<private>",
                                     lambda _: None, emitted.append)
        self.assertEqual(probe.Stage.WELCOME, status)
        self.assertEqual("L1 CAPTURE blocked-xml", emitted[-1])
        self.assertEqual([], d.actions)

    def test_match_granular_controls_and_report_symbols_not_terms(self):
        state, point, label = probe.observe(screen(next_button()))
        self.assertEqual((probe.Screen.WELCOME, (540, 1700), None), (state, point, label))
        self.assertEqual((probe.Screen.AGREEMENT, None, "explicit-signal"),
                         probe.observe(screen(agreement("I agree"))))
        self.assertEqual("explicit-signal",
                         probe.observe(screen(agreement("", "继续即表示同意")))[2])
        self.assertEqual("onward-unconfirmed", probe.observe(screen(agreement("")))[2])

    def test_refuse_ambiguous_wrong_foreground_or_consent_button(self):
        for value in (screen(next_button("wrong")), screen(next_button() * 2),
                      screen(next_button(label="Accept")),
                      screen(next_button(), package="android"),
                      screen(next_button(), guide=False)):
            self.assertEqual(probe.Screen.UNOBSERVABLE, probe.observe(value)[0])

    def test_only_welcome_next_and_nonconsenting_reentry(self):
        for return_state in ("agreement", "welcome"):
            d = SyntheticDevice(return_state=return_state)
            result, emitted = self.execute(d)
            self.assertEqual(probe.Stage.AUTHORITY, result)
            self.assertEqual(["welcome-next", "home", "warm-icon"], d.actions)
            self.assertEqual("L1 OBSERVED warm-icon-" + return_state, emitted[-1])
            self.assertIn("L1 OBSERVED agreement-consent-explicit-signal", emitted)
            self.assertNotIn(d.consent, "\n".join(emitted))

    def test_mismatched_profile_and_disabled_button_do_not_click(self):
        for fault, stage in (("profile", probe.Stage.CLASSIC_PROFILE), ("disabled", probe.Stage.WELCOME)):
            d = SyntheticDevice(failure=fault)
            result, _ = self.execute(d)
            self.assertEqual(stage, result)
            self.assertEqual([], d.actions)

    def test_unknown_home_stops_after_reading_agreement(self):
        d = SyntheticDevice(failure="unknown-home")
        result, markers = self.execute(d)
        self.assertEqual(probe.Stage.HOME, result)
        self.assertIn("L1 OBSERVED agreement", markers)
        self.assertEqual(["welcome-next"], d.actions)


if __name__ == "__main__":
    unittest.main()
