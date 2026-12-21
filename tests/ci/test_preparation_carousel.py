"""M144: exercise the production pager wiring and image adapter independently of gesture physics."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'app/src/main/java/org/mimikko/launcher/PreparationCarousel.java'
PROBE = ROOT / 'tests/analysis/PreparationPagerProbe.java.in'


class PreparationCarouselTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which('java'), 'JDK required')
    def test_feature_pages_and_in_flight_selection(self):
        # Replace Android drawing (covered separately), not the pager callbacks or adapter.
        source = SOURCE.read_text().split('final class PreparationCarousel', 1)[1]
        source = source.split('    // L3 CircleIndicator', 1)[0] + '    }'
        with tempfile.TemporaryDirectory() as temp:
            file = Path(temp) / 'PreparationPagerProbe.java'
            file.write_text(PROBE.read_text().replace('$CAROUSEL', source))
            compiler = [shutil.which('javac')] if shutil.which('javac') else [
                'java', '-m', 'jdk.compiler/com.sun.tools.javac.Main']
            subprocess.run(compiler + ['-d', temp, str(file)], check=True)
            subprocess.run(['java', '-cp', temp, 'PreparationPagerProbe'], check=True)
