"""Execute the production selection, review controls and poster reader against synthetic host peers."""
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/com/android/launcher3"


class FeedbackMixedReviewTest(unittest.TestCase):
    def test_review_and_poster_without_provider_or_media(self):
        probe = (ROOT / "tests/analysis/FeedbackMixedReviewProbe.java.in").read_text()
        for label, name in (("SELECTION", "PhotoAlbumSelection"), ("REVIEW", "FeedbackMediaReview"),
                            ("VIDEO", "FeedbackVideoPoster")):
            source = (JAVA / (name + ".java")).read_text()
            probe = probe.replace("$" + label, "static " + source[source.index("final class " + name):])
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "FeedbackMixedReviewProbe.java"
            path.write_text(probe)
            subprocess.run(["java", str(path)], check=True, timeout=30)
