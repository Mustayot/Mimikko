"""Exercise exact Home-update policy and real companion scheduling with a manual frame queue."""
from pathlib import Path
import shutil
import re
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java"
COMPANION = SOURCE / "org/mimikko/launcher/companion"
PROBE = ROOT / "tests/analysis/ClassicHomeReturnOrderProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicHomeReturnOrderTest(unittest.TestCase):
    def test_original_type_one_view_uses_the_controller_device_notice_route(self):
        reference = ROOT / "reference/source"
        servant = reference / "com/mimikko/servant"
        page = (servant / "function/servant/ServantPageActivity.java").read_text(encoding="utf-8")
        presenter = (reference / "def/ServantViewPresenter.java").read_text(encoding="utf-8")
        manager = (reference / "def/ServantManager.java").read_text(encoding="utf-8")
        view = (reference / "com/mimikko/live2d/view/a.java").read_text(encoding="utf-8")
        service = (servant / "service/ServantControllerService.java").read_text(encoding="utf-8")
        proxy = (reference / "def/ServantViewProxy.java").read_text(encoding="utf-8")
        bound = (servant / "service/ServantBindViewService.java").read_text(encoding="utf-8")
        self.assertIn("this.ctC.run();", method(proxy, "public void onResume("))
        self.assertIn("ctt.onResume();", proxy)
        self.assertIn("this.diG.onResume();", method(bound, "public void onResume("))
        self.assertIn("this.diG = new bkz(context);", bound)
        self.assertIn("this.bQv.onResume();", method(view, "public void onResume("))
        self.assertIn("this.dhH.jI(1);", page)
        self.assertIn("ServantPageActivity.this.dhH.onResume();", page)
        self.assertIn("this.dia.b(this.dif);", method(presenter, "public void onResume("))
        self.assertIn("onResume();", method(view, "public void b(InterfaceC0037a"))
        self.assertIn("this.dhT.sendClientResumedNotification(this.mId);",
                      method(manager, "public void onResume("))
        self.assertIn("ServantControllerService.this.diK = i;", service)
        self.assertIn("this.diK == ((Integer) this.diU.getBroadcastCookie(i2)).intValue()", service)
        self.assertIn("this.diQ = new NetworkReceiver(this);", service)
        self.assertIn("this.diR = new BatteryReceiver();", service)
        self.assertIn("this.diQ.register(this);", service)
        self.assertIn("this.diR.register(this);", service)
        exact_view = reference / "com/mimikko/live2d/view/Live2dView.java"
        live = exact_view.read_text(encoding="utf-8")
        self.assertIn("this.handler.postDelayed(this.bQN, 200L);", method(live, "public void onResume("))
        callback = live.split("this.bQN = new Runnable()", 1)[1].split("this.bQO = new Runnable()", 1)[0]
        self.assertLess(callback.index("bQI.stop()"), callback.index("bQI.start()"))

    def test_original_dedicated_manager_keeps_its_generated_client_on_cover(self):
        reference = ROOT / "reference/source"
        servant = reference / "com/mimikko/servant"
        page = (servant / "function/servant/ServantPageActivity.java").read_text(encoding="utf-8")
        presenter = (reference / "def/ServantViewPresenter.java").read_text(encoding="utf-8")
        manager = (reference / "def/ServantManager.java").read_text(encoding="utf-8")
        provider = (servant / "provider/ServantProvider.java").read_text(encoding="utf-8")
        provider_client = (reference / "com/mimikko/mimikkoui/servant_library/utils/c.java").read_text(encoding="utf-8")
        controller = (servant / "service/ServantControllerService.java").read_text(encoding="utf-8")
        self.assertIn("this.dhH = new bkz(this);", method(page, "void onCreate("))
        self.assertIn("this.dhI.run();", method(page, "void onStart("))
        self.assertIn("this.dhJ.run();", method(page, "void onStop("))
        self.assertIn("this.dhH.atu();", method(page, "void onDestroy("))
        self.assertIn("this.dia = new ServantManager(this.mContext);", method(presenter, "View ayr()"))
        self.assertIn("this.dia.b(this.dif);", method(presenter, "void onResume("))
        self.assertIn("this.dia.onPause();", method(presenter, "void onPause("))
        self.assertIn("this.dia = null;", method(presenter, "void ays()"))
        self.assertIn("this.mId = com.mimikko.mimikkoui.servant_library.utils.c.fD(context);", manager)
        self.assertEqual(manager.count("this.mId ="), 1)
        self.assertIn("sendClientResumedNotification(this.mId);", method(manager, "void onResume("))
        self.assertIn("sendClientPausedNotification(this.mId);", method(manager, "void onPause("))
        self.assertIn('cOF = "generate_view_id"', provider_client)
        self.assertIn("Bundle R = R(context, cOF);", method(provider_client, "int fD("))
        self.assertIn("this.dih++;", provider)
        self.assertIn('bundle5.putInt("value", this.dih);', provider)
        self.assertIn("this.diM.diZ = intValue;", controller)
        self.assertIn("this.diM.diZ != this.diK && !this.diM.dja", controller)

    def test_initial_home_cue_precedes_equal_priority_idle(self):
        playback = (COMPANION / "ClassicHomePlayback.java").read_text(encoding="utf-8")
        surface = (COMPANION / "ClassicSurface.java").read_text(encoding="utf-8")
        update = method(surface, "public void onSurfaceTextureUpdated(")
        self.assertIn("BooleanSupplier inputWindow = Graphics.LOOP.inputWindow(target);", update)
        self.assertIn("playback.activityFrame(target.lease(), inputWindow != null);", update)
        self.assertIn("owner.homeOutfitFrame(inputWindow);", update)
        self.assertNotIn("homeOutfitFrame(target.lease())", update)
        resume = method(surface, "public void resume(ClassicPerformer.Presentation")
        self.assertIn("if (playback != null) playback.nativeViewResumed();",
                      method(resume, "if (target != presentation)"))
        self.assertLess(resume.index("nativeViewResumed()"), resume.index("open()"))
        # The isolated device harness compiles the actual ClassicSurface against this peer.
        smoke = ROOT / "experiments/classic-runtime/device-smoke/ClassicHomePlayback.java"
        self.assertIn("void activityFrame(BooleanSupplier window, boolean unmasked)",
                      smoke.read_text(encoding="utf-8"))
        field = "\n".join(next(line for line in playback.splitlines() if marker in line)
                          for marker in ("MOTION_SETTLE_MS =", "long motionAfter",
                                         "boolean idleFrameReady", "BooleanSupplier pageIdleWindow",
                                         "Runnable pageOutfitCue;", "Consumer<BooleanSupplier> homeOutfitReturn;"))
        ctor = method(playback, "private ClassicHomePlayback(")
        input_init = ctor[ctor.index("shake ="):ctor.rindex("}")]
        self.assertIn("create(null, context, surface, timing, l3Activities,", playback)
        self.assertIn("surface.pack().actionTiming(schedule, l3Activities), l3Activities,", playback)
        foreground = (COMPANION / "ClassicForeground.java").read_text(encoding="utf-8")
        self.assertIn("pack.actionTiming(binding.schedule(), binding.l3Activities())", foreground)
        pack = (COMPANION / "ClassicPack.java").read_text(encoding="utf-8")
        night = next(line for line in pack.splitlines() if ".NightHistory night" in line)
        timing = night + "\n" + method(pack, "ClassicActionTiming actionTiming(")
        session = re.search(r"ClassicSession session = (new ClassicSession\([^;]+\));", playback)
        self.assertIsNotNone(session)
        admission = next((line for line in pack.splitlines() if "Admission admission =" in line), "")
        # Use the real overloads and private constructor, replacing Android-only
        # platform types with inert peers. Parent-compatible absence of the new
        # policy is false; no fake foreground truthiness is injected.
        has_basis = "boolean canCarryForegroundBasis(" in playback
        caller_methods = "\n".join(method(playback, name) for name in
                    ("static ClassicHomePlayback create(HomeCompanion", "static ClassicHomePlayback createPage(",
                     "private static ClassicHomePlayback create(", "private ClassicHomePlayback("))
        caller_methods = (caller_methods.replace("HomeCompanion", "Home")
                          .replace("View view", "Home view").replace("SharedPreferences", "CompanionVoiceControls.Settings")
                          .replace("ClassicPack pack", "ClassicHomeReturnOrderProbe.Pack pack"))
        caller_methods += ("\nstatic ClassicHomePlayback createPageForBasis(CallerSurface s, boolean l3, boolean shared) {"
                           "return createPage(s.view().getContext(), s, s.pack().actionTiming(Collections.emptyList(), l3),"
                           "l3, () -> false, () -> false, f -> {}, () -> {}, new Object()"
                           + (", shared" if has_basis else "") + ");}")
        caller_methods += ("\n" + method(playback, "boolean canCarryForegroundBasis(") if has_basis else
                           "\nboolean canCarryForegroundBasis() { return false; }")
        probe = (PROBE.read_text(encoding="utf-8").replace("// PLAYBACK_FIELD", field)
                 .replace("// CLASSIC_PACK_ADMISSION", admission)
                 .replace("null /* PRODUCTION_SESSION */", session[1])
                 .replace("// PLAYBACK_INPUT_INIT", input_init)
                 .replace("// PLAYBACK_CALLERS", caller_methods)
                 .replace("// CLASSIC_PACK_TIMING", timing)
                 .replace("// PLAYBACK_METHODS", "\n".join(method(playback, name) for name in
                          ("boolean usesL3Activities(", "boolean isForegroundPage(", "void nativeViewResumed(", "void activityFrame(",
                           "private boolean recordFirstPageFrame(", "private void presentPageOutfitCue(",
                           "private boolean observesSystemNotices(", "void stopActivities("))))
        with tempfile.TemporaryDirectory() as temp:
            source = Path(temp) / "ClassicHomeReturnOrderProbe.java"
            source.write_text(probe, encoding="utf-8")
            compile_run = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8",
                 "-target", "8", "-Xlint:-options", "-sourcepath", SOURCE, "-d", temp, source],
                capture_output=True, text=True, timeout=30)
            self.assertEqual(compile_run.returncode, 0, compile_run.stderr)
            probe_run = subprocess.run(
                ["java", "-cp", temp, "org.mimikko.launcher.companion.ClassicHomeReturnOrderProbe"],
                capture_output=True, text=True, timeout=30)
            self.assertEqual(probe_run.returncode, 0, probe_run.stdout + probe_run.stderr)
            self.assertIn("Classic client handoff:", probe_run.stdout)
            self.assertIn("M128 same-manager admission:", probe_run.stdout)
            self.assertIn("M128_FACTORY_BASIS home=false l3=true shared=true allowed=true", probe_run.stdout)
            self.assertIn("M128 night actions:", probe_run.stdout)
            self.assertIn("M128 device reactions:", probe_run.stdout)
            for mode in ("battery", "network", "notice-off"):
                self.assertIn(f"M128_SYSTEM_OUTFIT {mode} returns=1", probe_run.stdout)
            self.assertIn("M128_SYSTEM_OUTFIT covered returns=0", probe_run.stdout)
            print(probe_run.stdout.strip())
