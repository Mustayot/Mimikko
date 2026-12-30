"""Exercise actual M128 foreground owner and view composition with synthetic renderer seams."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from test_classic_foreground_input import method
import unittest

ROOT = Path(__file__).resolve().parents[2]
COM = ROOT / "app/src/main/java/org/mimikko/launcher/companion"


class ClassicForegroundPageTest(unittest.TestCase):
    def test_page_backend_keeps_the_default_and_home_paths_separate(self):
        ordinary = (COM / "ClassicRuntime.java").read_text(encoding="utf-8")
        build = (ROOT / "app/build.gradle").read_text(encoding="utf-8")
        self.assertIn("'CLASSIC_ORIGINAL_CATALOG_SHA256', '\"\"'", build)
        self.assertIn("BuildConfig.DEBUG && ClassicVerifiedFiles.validDigest", ordinary)
        self.assertIn("if (!configured()) return null;", ordinary)
        foreground = (COM / "ClassicForeground.java").read_text(encoding="utf-8")
        self.assertIn("binding.createPage(activity", foreground)
        self.assertNotIn("ClassicRuntime.load", foreground)
        self.assertNotIn("binding.create(activity", foreground)
        self.assertNotIn("ClassicReadiness.failed", foreground)
        adapter = ROOT / "experiments/classic-runtime/android/org/mimikko/launcher/companion/ClassicGles.java"
        adapter_code = adapter.read_text(encoding="utf-8")
        self.assertIn("ClassicPagePlacement.replaceView(matrix, view, page)", adapter_code)
        self.assertIn("new ClassicSurface(context, pack, () -> new ClassicGles(matrix, witnessedTap, view)", adapter_code)
        self.assertIn("return new ClassicSurface(context, pack,\n", adapter_code)
        self.assertIn("new ClassicGles(foreground, witnessedTap, page)", adapter_code)
        compile_script = ROOT / "experiments/classic-runtime/android-visual/compile.sh"
        self.assertIn('"$prod/ClassicPagePlacement.java"', compile_script.read_text(encoding="utf-8"))

    def test_original_foreground_constructs_its_own_type_one_view(self):
        reference = ROOT / "reference/source"
        page = (reference / "com/mimikko/servant/function/servant/ServantPageActivity.java").read_text()
        creation = method(page, "protected void onCreate(")
        self.assertIn("this.dhH = new bkz(this);", creation)
        self.assertIn("this.dhH.jI(1);", creation)
        self.assertIn(".addView(ayr, -1, -1);", creation)
        self.assertIn("this.dhI.run();", method(page, "protected void onStart()"))
        desktop = (reference / "def/ServantViewProxy.java").read_text()
        self.assertIn("getBoolean(bep.cNO, true)", method(desktop, "private boolean eC("))
        refresh = method(desktop, "public void refresh()")
        self.assertIn("this.ctw.setVisibility(4);", refresh)
        self.assertIn("onPause();", refresh)

    def test_original_profile_separates_outfit_inspection_and_color_change(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/myservant/b.java"
        original = donor.read_text(encoding="utf-8")
        rows = method(original, "private void ayd()")
        self.assertIn(".l(this.dhr.getAppearanceName(), this.dfT != null)", rows)
        self.assertIn("this.dfT.getAppearanceColors().size() > 1", rows)
        self.assertIn("bVar.m(colorName, z)", rows)

    def test_original_current_assistant_enters_roster_without_counting_alternatives(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function"
        page = (donor / "servant/ServantPageActivity.java").read_text(encoding="utf-8")
        self.assertIn('.eA("/servant/my").cn(this)', method(page, "void aE(View view)"))
        profile = (donor / "myservant/MyServantActivity.java").read_text(encoding="utf-8")
        connections = method(profile, "void acf()")
        self.assertIn("aX(this.dhe)", connections)
        self.assertIn("MyServantActivity.this.aY(obj);", connections)
        launch = method(profile, "void aY(Object obj)")
        self.assertIn('.eA("/servant/choose").cn(this)', launch)
        self.assertNotIn("if (", launch)
        # The unchecked handler does not imply a clickable row when login is false.
        self.assertIn("this.dhe.setClickable(z);", method(profile, "void k(String str, boolean z)"))
        presenter = (donor / "myservant/b.java").read_text(encoding="utf-8")
        self.assertIn(".k(getServantName(), com.mimikko.common.b.Xq());",
                      method(presenter, "boolean ayc()"))
        java_resolver = (ROOT / "reference/source/com/mimikko/common/b.java").read_text(encoding="utf-8")
        self.assertIn('bHD = "is_login";', java_resolver)
        self.assertIn('ep(bHD);', method(java_resolver, "boolean Xq()"))
        self.assertIn('getBoolean("value", false)', method(java_resolver, "boolean Xq()"))
        l3_resolver = (ROOT / "archived/decoded/smali/com/mimikko/common/b.smali").read_text(encoding="utf-8")
        l3_login = l3_resolver.split(".method public static Xq()Z", 1)[1].split(".end method", 1)[0]
        self.assertRegex(l3_login, r"const/4 v0, 0x1\s+return v0")
        self.assertNotIn("invoke-", l3_login)
        chooser = (donor / "choose/ServantChooseActivity.java").read_text(encoding="utf-8")
        self.assertIn("servant_status_in_use", method(chooser, "String oG(int i)"))
        status = method(chooser, "void l(BaseQuickAdapter baseQuickAdapter, View view, int i)")
        self.assertIn("case 0:", status)
        self.assertNotIn("case 1:", status)

    def test_original_installed_role_choice_refreshes_open_roster(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function"
        ui = (donor / "myservant/MyServantActivity.java").read_text(encoding="utf-8")
        self.assertIn('.eA("/servant/choose").cn(this)', method(ui, "void aY(Object obj)"))
        selector = (donor / "choose/b.java").read_text(encoding="utf-8")
        self.assertIn("g(servantItemModel);", method(selector, "void f(ServantItemModel"))
        applied = method(selector, "void g(ServantItemModel")
        self.assertIn("servantItemModel2.setStatus(0);", applied)
        self.assertIn("servantItemModel.setStatus(1);", applied)
        self.assertIn("akl();", applied)
        self.assertNotIn("finish(", applied)
        chooser = (donor / "choose/ServantChooseActivity.java").read_text(encoding="utf-8")
        self.assertIn("notifyDataSetChanged();", method(chooser, "void oo()"))

    def test_original_failed_installed_role_refreshes_roster_without_finishing(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/choose"
        selector = (donor / "b.java").read_text(encoding="utf-8")
        failed = method(selector, "void f(ServantItemModel")
        self.assertIn("servantItemModel.setStatus(3);", failed)
        self.assertRegex(failed, r"setStatus\(3\);\s+akl\(\);\s+return;")
        self.assertNotIn("finish(", failed)
        self.assertIn(".oo();", method(selector, "void akl()"))
        chooser = (donor / "ServantChooseActivity.java").read_text(encoding="utf-8")
        self.assertIn("notifyDataSetChanged();", method(chooser, "void oo()"))
        loading = method(chooser, "void dismissDialog()")
        self.assertIn("mDialog.dismiss();", loading)
        self.assertNotIn("finish(", loading)

    def test_original_color_closes_the_prompt_not_the_profile(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/myservant"
        ui = (donor / "MyServantActivity.java").read_text(encoding="utf-8")
        picked = method(ui, "void b(List list, DialogInterface dialogInterface, int i)")
        self.assertLess(picked.index(".a((ServantColor) list.get(i))"),
                        picked.index("dialogInterface.dismiss();"))
        self.assertNotIn("finish(", picked)
        presenter = (donor / "b.java").read_text(encoding="utf-8")
        applied = method(presenter, "void a(ServantColor servantColor)")
        self.assertIn("if (g.a(", applied)
        self.assertIn(".m(servantColor.getDisplayName()", applied)
        self.assertNotIn("finish(", applied)

    def test_original_voice_confirmation_keeps_the_profile(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/myservant"
        ui = (donor / "MyServantActivity.java").read_text(encoding="utf-8")
        picked = method(ui, "void c(bgh bghVar, List list, DialogInterface dialogInterface, int i)")
        self.assertIn(".d((VoicePackageInfo) list.get(bghVar.value))", picked)
        self.assertIn(".e((VoicePackageInfo) list.get(bghVar.value))", picked)
        self.assertNotIn("finish(", picked)
        presenter = (donor / "b.java").read_text(encoding="utf-8")
        profile = method(presenter, "void d(VoicePackageInfo voicePackageInfo)")
        self.assertLess(profile.index("if (voicePackageInfo.isProcessing())"),
                        profile.index("this.dhr.setServantLevel("))
        self.assertLess(profile.index("if (voicePackageInfo.needDownload())"),
                        profile.index("this.dhr.setServantLevel("))
        self.assertNotIn("finish(", profile)
        self.assertIn("aye();", profile)
        self.assertIn("ayf();", profile)
        salutation = method(presenter, "void e(VoicePackageInfo voicePackageInfo)")
        self.assertLess(salutation.index("if (voicePackageInfo.needDownload())"),
                        salutation.index("this.dhr.jT(voicePackageInfo.getNickName());"))
        self.assertNotIn("finish(", salutation)
        self.assertIn("this.dhr.jT(voicePackageInfo.getNickName());", salutation)
        self.assertIn("ayg();", salutation)

    def test_qualified_adapter_wires_type_one_placement(self):
        source = ROOT / "reference/source/com/mimikko/servant/provider/ServantProvider.java"
        self.assertIn("azo2.setViewMatrix1(viewMatrix)", source.read_text())
        adapter = ROOT / "experiments/classic-runtime/android/org/mimikko/launcher/companion/ClassicGles.java"
        self.assertIn("new ClassicGles(foreground, witnessedTap, page), failed, page,\n"
                      "                        ClassicSurface.Placement.FOREGROUND", adapter.read_text())

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_foreground_placement_survives_cold_reopen_without_touching_home(self):
        script = ROOT / "experiments/classic-runtime/display-controls-host.sh"
        run = subprocess.run(["sh", str(script)], capture_output=True, text=True, timeout=45)
        self.assertEqual(run.returncode, 0, run.stderr)
        for phase in ("toggle-leave", "cold-reopen", "cold-readback"):
            self.assertIn("M128 per-role placement " + phase + " passed", run.stdout)
        self.assertIn("M128 original reset cold readback passed", run.stdout)

    def test_voice_cover_is_a_passive_same_activity_bookmark(self):
        donor = ROOT / "reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java"
        original = donor.read_text(encoding="utf-8")
        choose = method(original, "public void a(final List<VoicePackageInfo> list, int i, int i2)")
        self.assertIn("new bgh(i)", choose)
        self.assertIn("bgh.this.value = i3", choose)
        confirm = method(original, "void c(bgh bghVar, List list, DialogInterface dialogInterface, int i)")
        self.assertIn("list.get(bghVar.value)", confirm)
        self.assertNotIn("dismissDialog", method(original, "protected void onResume()"))
        presenter = donor.with_name("b.java").read_text(encoding="utf-8")
        self.assertNotIn("dismissDialog", method(presenter, "void onResume()"))
        # The actual source uses single choice (not the item-click dismiss path).
        dialog = ROOT / "reference/source/def/PromptDialog.java"
        prompt = dialog.read_text(encoding="utf-8")
        self.assertIn("extends Dialog", prompt)
        single = method(prompt, "public a a(List<String> list, int i, DialogInterface.OnClickListener")
        self.assertIn("mIsSingleChoice = true", single)
        controller = dialog.with_name("PromptDialogController.java").read_text(encoding="utf-8")
        listener = method(controller, "public /* synthetic */ void a(DialogInterface.OnClickListener onClickListener,")
        self.assertIn("onClickListener.onClick(this.cSi, i)", listener)
        self.assertNotIn(".dismiss()", listener)
        base_activity = ROOT / "reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.java"
        lifecycle = base_activity.read_text(encoding="utf-8")
        for callback in ("protected void onPause()", "protected void onResume()"):
            self.assertNotIn("dismiss", method(lifecycle, callback))
        smali = ROOT / "archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali"
        resume = smali.read_text(encoding="utf-8").split(".method protected onResume()V")[1].split(".end method")[0]
        self.assertIn("->onResume()V", resume)
        self.assertNotIn("->dismissDialog", resume)
        activity = (COM.parent / "proxy/ServantProxyActivity.java").read_text(encoding="utf-8")
        pause = method(activity, "protected void onPause()")
        self.assertLess(pause.index("assistant.pauseForReturn()"), pause.index("foreground.pause()"))
        restore = method(activity, "private void restoreAssistant()")
        self.assertLess(restore.index("ReturnPage.VOICE_DRAFT"), restore.index("foreground.awaitRosterWindow("))
        self.assertLess(restore.index("foreground.awaitRosterWindow("), restore.index("assistant.reopenForeground("))
        configuration = method(activity, "ConfigurationReturn(int task,")
        self.assertIn("ReturnPage.VOICE_DRAFT", configuration)
        self.assertIn("? MyAssistantWorkspaceEntry.ReturnPage.PROFILE : destination", configuration)
        action = method(activity, "private void action(int id,")
        self.assertIn("ReturnPage.VOICE_DRAFT", action)
        self.assertIn("assistantReturn = null", action)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_synthetic_foreground_owner_and_matrix(self):
        probe = (ROOT / "tests/analysis/ClassicForegroundPageProbe.java.in").read_text(encoding="utf-8")
        outfit = (COM / "ClassicOutfitChooser.java").read_text(encoding="utf-8")
        probe = probe.replace("// ACTUAL PASSIVE OUTFIT", method(outfit, "static final class Passive"))
        state_source = (COM / "ClassicReadiness.java").read_text(encoding="utf-8")
        trial_start = state_source.index("    static final class Trial implements")
        state_end = state_source.rindex("\n}")
        actual = re.sub(r"\bTrial\b", "Transaction", state_source[trial_start:state_end])
        deadline = next(line for line in state_source.splitlines() if "long WARDROBE_TIMEOUT_MS =" in line)
        probe = probe.replace("// ACTUAL TRANSACTION STATE", deadline + "\n" + actual)
        probe = probe.replace("// PAGE PREPARER", method(
            state_source, "static Request prepareForeground(Executor"))
        for name in ("ClassicForeground", "ClassicPagePlacement", "ClassicGaze", "ClassicPosition", "ClassicWindowFailure",
                     "ClassicActionTiming"):
            java = (COM / (name + ".java")).read_text(encoding="utf-8")
            code = java[java.index("class " + name):]
            probe += "\n" + ("final " if name != "ClassicForeground" else "") + code
        playback = (COM / "ClassicHomePlayback.java").read_text(encoding="utf-8")
        update = method(playback, "void activityFrame(")
        self.assertIn("if (!ordinaryHome) presentPageOutfitCue(live);", update)
        self.assertIn("pageOutfitCue = null;", method(playback, "void stopActivities("))
        self.assertIn("pageOutfitCue == null", method(playback, "private ClassicHomePlayback("))
        cue = method(playback, "void outfitApplied(") + "\n" + method(playback, "void queuePageOutfitCue(")
        if "private void applyOutfitCue(" in playback:
            cue += "\n" + method(playback, "private void applyOutfitCue(")
        probe = probe.replace("// PAGE_OUTFIT_CUE", cue + "\n"
                              + method(playback, "private void presentPageOutfitCue(")
                              .replace("private void", "void", 1))
        voice = (COM / "CompanionVoiceControls.java").read_text(encoding="utf-8")
        probe = probe.replace("// ACTUAL DRESS UP PREFERENCE", method(voice, "static boolean dressUpEnabled("))
        pack = (COM / "ClassicPack.java").read_text(encoding="utf-8")
        night = next(line for line in pack.splitlines() if " NightHistory" in line or ".NightHistory night" in line)
        probe = probe.replace("// CLASSIC_PACK_TIMING", night + "\n" + method(pack, "ClassicActionTiming actionTiming("))
        home = (COM / "HomeCompanion.java").read_text(encoding="utf-8")
        methods = []
        for signature in ("private boolean canPrepareClassic()", "private boolean originalHomeOwner()",
                          "private ClassicReadiness.Snapshot admittedOriginalAttachment()",
                          "public boolean hasClassicWardrobe()", "ClassicReadiness.Snapshot presentedForegroundRole()",
                          "boolean canPrepareHiddenForegroundRole()", "long foregroundOriginEpoch()",
                          "boolean retainsHiddenForegroundOrigin(long"):
            if signature not in home:
                continue
            start = home.index(signature)
            methods.append(home[start:home.index("\n", start)] if "Epoch()" in signature
                           else method(home, signature))
        self.assertIn("foregroundOriginEpoch++;", method(home, "protected void onDetachedFromWindow()"))
        probe = probe.replace("// HOME OFFER", "\n".join(methods))
        entry = (COM / "ClassicWardrobeEntry.java").read_text(encoding="utf-8")
        probe += "\n" + entry[entry.index("interface ClassicWardrobeEntry"):]
        with tempfile.TemporaryDirectory(prefix="mimikko-m128-owner-") as scratch:
            fixture = Path(scratch) / "ClassicForegroundPageProbe.java"
            fixture.write_text(probe, encoding="utf-8")
            cover = subprocess.run(["java", str(fixture), "settled-cover"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(cover.returncode, 0, cover.stdout + cover.stderr)
            self.assertEqual(cover.stdout.count("M128_COVER_SCOPE "), 19)
            for mode in ("focus-only", "pause-first", "actual-cover", "second-cover-before-proof"):
                self.assertIn(f"M128_COVER_SCOPE {mode} offered=true", cover.stdout)
            for mode in ("unproved", "busy", "active", "undrawn", "native-loss", "hidden", "detached",
                         "changed-source", "pending-choice", "new-pack", "recreated", "non-l3",
                         "reentrant-release", "native-loss-on-release", "detach-cycle-on-release"):
                self.assertIn(f"M128_COVER_SCOPE {mode} offered=false", cover.stdout)
            print(cover.stdout.strip())
            passive_outfit = subprocess.run(["java", str(fixture), "passive-outfit"], capture_output=True, text=True, timeout=30)
            self.assertEqual(passive_outfit.returncode, 0, passive_outfit.stdout + passive_outfit.stderr)
            self.assertEqual(passive_outfit.stdout.count("M128_OUTFIT_PASSIVE "), 9)
            print(passive_outfit.stdout.strip())
            for regression in ("retired-origin", "no-global-readiness", "configured-deadline",
                               "configured-missing", "configured-canceled", "configured-loaded"):
                with self.subTest(regression=regression):
                    result = subprocess.run(["java", str(fixture), regression], capture_output=True, text=True, timeout=30)
                    self.assertEqual(result.returncode, 0, result.stderr)
            passive_voices = subprocess.run(["java", str(fixture), "passive-voice"],
                                           capture_output=True, text=True, timeout=30)
            self.assertEqual(passive_voices.returncode, 0, passive_voices.stdout + passive_voices.stderr)
            self.assertEqual(passive_voices.stdout.count("M128_VOICE_PASSIVE "), 45)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION"):
                for mode in ("same", "repeat-cover"):
                    self.assertIn(f"M128_VOICE_PASSIVE {axis} {mode} captured=true retained=true writes=0",
                                  passive_voices.stdout)
                for mode in ("pending", "attempt", "cancel", "unchanged"):
                    self.assertIn(f"M128_VOICE_PASSIVE {axis} {mode} captured=false retained=false writes=0",
                                  passive_voices.stdout)
                for mode in ("new-visit", "changed-role", "source-cycle", "validate-source-cycle", "detach-cycle",
                             "hidden-cycle", "removed", "replaced", "other-axis"):
                    self.assertIn(f"M128_VOICE_PASSIVE {axis} {mode} captured=true retained=false writes=0",
                                  passive_voices.stdout)
            print(passive_voices.stdout.strip())
            failed_roles = subprocess.run(["java", str(fixture), "role-failure"],
                                           capture_output=True, text=True, timeout=30)
            self.assertEqual(failed_roles.returncode, 0, failed_roles.stdout + failed_roles.stderr)
            for mode in ("refused", "timeout", "trial-deadline", "trial-deadline-native",
                         "trial-deadline-frame", "surface-failure", "superseded-trial", "superseded-native",
                         "superseded-frame", "superseded-after-proof", "cover", "cover-before-proof",
                         "stale-binding", "lost-frame", "destroyed", "replaced-visit",
                         "retired-trial", "recover-renderer-failed"):
                returns = int(mode.startswith("trial-deadline") or mode in ("refused", "timeout", "surface-failure"))
                self.assertIn(f"M128_ROLE_FAILURE {mode} writes=0 returns={returns}", failed_roles.stdout)
            failed_voices = subprocess.run(["java", str(fixture), "voice-failure"],
                                           capture_output=True, text=True, timeout=30)
            self.assertEqual(failed_voices.returncode, 0, failed_voices.stdout + failed_voices.stderr)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION"):
                for mode in ("refused", "timeout", "trial-deadline", "trial-deadline-native",
                             "trial-deadline-frame", "surface-failure", "superseded-trial",
                             "superseded-native", "superseded-frame", "superseded-after-proof",
                             "cover", "stale-binding", "lost-frame"):
                    returns = int(mode.startswith("trial-deadline") or mode in ("refused", "timeout", "surface-failure"))
                    self.assertIn(f"M128_VOICE_FAILURE {axis} {mode} writes=0 returns={returns}",
                                  failed_voices.stdout)
            quiet = subprocess.run(["java", str(fixture), "quiet-outfits"],
                                   capture_output=True, text=True, timeout=30)
            self.assertEqual(quiet.returncode, 0, quiet.stderr)
            for mode in ("off", "off-to-on", "on-to-off", "malformed", "cover", "stale", "lost-frame",
                         "enabled-no-cue", "enabled-no-cue-lost-frame",
                         "accepted-cover", "accepted-stale", "accepted-lost-frame"):
                returns = int(mode in ("off", "on-to-off", "enabled-no-cue", "off-to-on"))
                cues = int(mode == "off-to-on" or mode.startswith("accepted-"))
                self.assertIn(f"M128_M127_QUIET {mode} writes=1 returns={returns} cues={cues}", quiet.stdout)
            run = subprocess.run(["java", str(fixture)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
            self.assertIn("M128_SINGLE_ROSTER offered=true opened=true writes=0", run.stdout)
            for installed in (1, 2):
                self.assertIn(f"M128_INDEPENDENT_ROSTER installed={installed} offered=false opened=false writes=0",
                              run.stdout)
            self.assertIn("M128 passive roster frame and stale-owner controls passed", run.stdout)
            self.assertIn("M128 foreground:", run.stdout)
            for axis in ("LANGUAGE", "LEVEL", "SALUTATION"):
                self.assertIn(f"M128_VOICE_PROFILE {axis} writes=1 returns=1", run.stdout)
            print(run.stdout.strip())
