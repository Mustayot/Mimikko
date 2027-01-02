"""Source and synthetic receipt checks for the private M207/M211 subset."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
MAIN = ROOT / "app/src/main"
JAVA = MAIN / "java/com/android/launcher3"
ANDROID = "{http://schemas.android.com/apk/res/android}"


def method(text, signature):
    start = text.index("    " + signature + " {")
    return text[start:text.index("\n    }", start) + 6]


class FeedbackDraftRoute(unittest.TestCase):
    def test_private_entry_original_labels_and_no_submission_or_picture_storage(self):
        manifest = ET.parse(MAIN / "AndroidManifest.xml")
        entry = manifest.find(f".//activity[@{ANDROID}name='com.android.launcher3.FeedbackDraftActivity']")
        self.assertEqual(entry.get(ANDROID + "exported"), "false")
        self.assertIsNone(entry.find("intent-filter"))
        resources = [ET.parse(MAIN / f"res/{locale}/local_feedback.xml") for locale in ("values", "values-zh-rCN")]
        self.assertEqual([x.get("name") for x in resources[0].getroot()],
                         [x.get("name") for x in resources[1].getroot()])
        archive = ET.parse(ROOT / "archived/decoded/res/values/strings.xml")
        for name, original in (("title", "si"), ("bug", "a88"), ("suggestion", "a89"),
                               ("thought", "a8_"), ("content", "a8b"), ("attachments", "a8a")):
            self.assertEqual(resources[1].findtext(f"string[@name='feedback_{name}']"),
                             archive.findtext(f"string[@name='{original}']"))
        self.assertEqual(resources[1].findtext("string[@name='feedback_capture_video']"),
                         archive.findtext("string[@name='c4']"))
        self.assertEqual([len(r.findall("string-array[@name='feedback_modules']/item")) for r in resources], [18, 18])
        source = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        for unsupported in ("takePersistableUriPermission", "ACTION_SEND", "ACTION_CREATE_DOCUMENT",
                            "openOutputStream", "Build.MODEL", "getAccount", "startService(",
                            "getFilesDir(", "Log.", "ACTION_IMAGE_CAPTURE"):
            self.assertNotIn(unsupported, source)
        album = (JAVA / "FeedbackAlbumDialog.java").read_text(encoding="utf-8")
        self.assertIn("add.setOnClickListener(v -> openAlbum())", source)
        self.assertIn("PopupMenu popup = new PopupMenu", album)
        self.assertIn("R.string.feedback_capture_video", album)
        self.assertIn("FeedbackAlbumVisit.Source.VIDEO", album)
        self.assertIn('Intent.ACTION_OPEN_DOCUMENT).setType("*/*")', source)
        self.assertIn("Intent.EXTRA_LOCAL_ONLY, true", source)
        self.assertIn("getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE)", source)
        self.assertIn('openAssetFileDescriptor(uri, "r", signal)', source)
        self.assertIn("PhotoActivity.decode(input)", source)
        self.assertIn("FeedbackDraft.allowance(source, start, end,", source)
        self.assertIn("FeedbackDraft.LIMIT - text.length()", source)
        self.assertNotIn("protected void onSaveInstanceState", source)
        self.assertIn("shell.setSaveFromParentEnabled(false)", source)
        self.assertIn("text.setSaveEnabled(false)", source)
        checkpoint = method(source, "private void checkpointDraft()")
        for attachment_state in ("Uri", "pendingPhotos", "pickRequest", "pickCapacity"):
            self.assertNotIn(attachment_state, checkpoint)
        self.assertIn("resumed = false;\n        pageSkin.pause();\n        releaseEditorGesture();\n        stopRead();", method(source, "@Override protected void onPause()"))

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_original_module_choice_and_adaptive_equal_category_row(self):
        source = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        donor = (ROOT / "reference/source/com/mimikko/user/function/feedback/edit/FeedbackActivity.java"
                 ).read_text(encoding="utf-8")
        listener = method(donor, "public /* synthetic */ void c(List list, DialogInterface dialogInterface, int i)")
        self.assertIn(".oW(i)", listener)
        self.assertIn("dialogInterface.dismiss()", listener)
        fixture = ROOT / "tests/analysis/FeedbackEditorModuleProbe.java.in"
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "FeedbackEditorModuleProbe.java"
            category = (JAVA / "FeedbackCategoryRow.java").read_text(encoding="utf-8")
            path.write_text(fixture.read_text(encoding="utf-8").replace(
                    "$ROUTE", method(source, "private void chooseModule()")).replace(
                    "$CATEGORY", category[category.index("final class FeedbackCategoryRow"):]),
                            encoding="utf-8")
            subprocess.run(["java", str(path), "layout"], check=True, timeout=30)

    def test_feedback_form_keeps_back_and_draft_commit_outside_the_scroll(self):
        source = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        create = method(source, "@Override protected void onCreate(Bundle saved)")
        donor = ET.parse(ROOT / "archived/decoded/res/layout/aj.xml").getroot()
        self.assertEqual(donor.find("./Button").get(ANDROID + "layout_gravity"), "bottom")
        group = donor.find("./*/LinearLayout/RadioGroup")
        self.assertEqual(group.get(ANDROID + "orientation"), "horizontal")
        self.assertEqual([child.get(ANDROID + "layout_weight") for child in group], ["1.0"] * 3)
        self.assertIn("button(footer, R.string.feedback_keep", create)
        self.assertIn("shell.addView(footer", create)
        self.assertIn("FeedbackCategoryRow categories", create)
        self.assertNotIn("button(body, R.string.feedback_keep", create)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_background_stop_and_fresh_private_draft(self):
        activity = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        self.assertIn("@Override protected void onStop()", activity,
                      "M207 has no lifecycle checkpoint before a fresh private draft is opened")
        create = method(activity, "@Override protected void onCreate(Bundle saved)")
        self.assertNotIn("saved.get", create)
        self.assertIn("initial = opened.draft()", create)
        self.assertNotIn("protected void onSaveInstanceState", activity)
        signatures = (
            "@Override protected void onStop()",
            "@Override protected void onResume()",
            "private void checkpointDraft()",
            "private void finishDraft(boolean discard)",
            "private void reportDraftError(FeedbackDraftStore.Result result)",
        )
        code = (ROOT / "tests/analysis/FeedbackDraftRecoveryProbe.java.in").read_text(encoding="utf-8")
        for name in ("FeedbackDraft", "FeedbackDraftStore"):
            source = (JAVA / f"{name}.java").read_text(encoding="utf-8")
            declaration = source.index(f"final class {name}")
            code = code.replace("$" + name.upper() + "$", "static " + source[declaration:])
        code = code.replace("$ROUTES", "\n".join(method(activity, s) for s in signatures))
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "FeedbackDraftRecoveryProbe.java"
            path.write_text(code, encoding="utf-8")
            subprocess.run(["java", str(path)], check=True, timeout=30)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_selected_source_and_lifecycle_boundaries(self):
        source = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        names = ("private static final class PhotoRead", "private boolean alive()",
                 "private void openAlbum()", "boolean albumGrants(FeedbackAlbumVisit visit)",
                 "boolean ownsAlbum(FeedbackAlbumDialog sender)", "void albumDenied(FeedbackAlbumDialog sender)",
                 "void albumCancel(FeedbackAlbumDialog sender)", "private void retireAlbumDialog()",
                 "private void cancelAlbum()", "private void advanceAlbum()",
                 "void albumSource(FeedbackAlbumDialog sender, FeedbackAlbumVisit.Source source)",
                 "void albumPreview(FeedbackAlbumDialog sender, Uri target)",
                 "void albumFinish(FeedbackAlbumDialog sender)", "private void commitAlbum(FeedbackAlbumVisit visit, List<Uri> selected)",
                 "private void pick()", "private boolean captureForeground()", "private void takePhoto()", "private void takeVideo()",
                 "private void offerCapture(FeedbackAlbumVisit expected, Bitmap bitmap, long duration)",
                 "@Override protected void onActivityResult(int request, int result, Intent data)",
                 "private List<Uri> selectedPhotos(Intent data, int limit)",
                 "private void addPhotoSource(LinkedHashSet<Uri> batch, Uri source)",
                 "private Uri requirePhotoSource(Uri source)", "boolean ownsReview(FeedbackMediaReview review)",
                 "boolean reviewAlbumGranted(FeedbackMediaReview review)", "boolean attachmentAvailable(Uri item)",
                 "private void preparePhotos()", "private Bitmap readMedia(Uri uri, PhotoRead job) throws IOException",
                 "private void commitReview(FeedbackMediaReview sender, List<Uri> selected, Map<Uri, Bitmap> offered,\n            Map<Uri, Long> videos)",
                 "private Bitmap readPhoto(Uri uri, CancellationSignal signal) throws IOException",
                 "private void acceptPhotos(PhotoRead job)", "private static void discardPhotos(Map<Uri, Bitmap> unowned)",
                 "private static void recycleUnowned(Bitmap bitmap)", "private void stopRead()",
                 "private static Bitmap previewSize(Bitmap decoded)")
        code = (ROOT / "tests/analysis/FeedbackPhotoOwnerProbe.java.in").read_text(encoding="utf-8")
        visit = (JAVA / "FeedbackAlbumVisit.java").read_text(encoding="utf-8")
        code = code.replace("$VISIT", "static " + visit[visit.index("final class FeedbackAlbumVisit"):])
        code = code.replace("$ROUTES", "\n".join(method(source, n) for n in names))
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "FeedbackPhotoOwnerProbe.java"
            path.write_text(code, encoding="utf-8")
            for fixture in ("duplicate", "dispose", "journey", "mixed", "capture", "same-visit"):
                with self.subTest(fixture=fixture):
                    args = [] if fixture == "journey" else [fixture]
                    subprocess.run(["java", str(path), *args], check=True, timeout=30)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_attachment_grid_and_inspection(self):
        activity = (JAVA / "FeedbackDraftActivity.java").read_text(encoding="utf-8")
        inspect = (JAVA / "FeedbackInspection.java").read_text(encoding="utf-8")
        names = ("private void toggleManagement()", "private void displayPhotos()",
                 "private boolean alive()", "private boolean canShow()", "private void show(Dialog owner)",
                 "private void preview(Uri uri, Bitmap snapshot)", "private void confirmRemove(Uri uri, Bitmap snapshot)",
                 "private void remove(Uri uri, Bitmap snapshot)", "private void backFromDraft()",
                 "private void pruneRevoked()", "boolean attachmentAvailable(Uri item)")
        code = (ROOT / "tests/analysis/FeedbackInspectionProbe.java.in").read_text(encoding="utf-8")
        code = code.replace("$GRID", "\n".join(method(activity, n) for n in names))
        code = code.replace("$INSPECT", inspect[inspect.index("final class FeedbackInspection"):])
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "FeedbackInspectionProbe.java"
            path.write_text(code, encoding="utf-8")
            for fixture in ([], ["inspection-focus"], ["captured-inspection"]):
                with self.subTest(fixture=fixture):
                    subprocess.run(["java", str(path), *fixture], check=True, timeout=30)
