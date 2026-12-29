"""Compare the archived L3 accelerometer listener and the maintained roll/shake detector."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
SMALI = ROOT / "archived/decoded/smali_classes3/def"
TEMPLATE = ROOT / "tests/analysis/ClassicShakeCadenceProbe.java.in"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ClassicShakeCadenceTest(unittest.TestCase):
    def test_fresh_magnetic_callbacks_own_each_sensor_decision(self):
        donor = (ROOT / "reference/source/def/AccelHelper.java").read_text(encoding="utf-8")
        constructor = (SMALI / "auf.smali").read_text(encoding="utf-8").split(
            ".method public constructor", 1)[1].split(".end method", 1)[0]
        for axis in ("bPI", "bPJ"):
            self.assertRegex(constructor, r"new-array v1, v0, \[F\s+iput-object v1, p0, Ldef/auf;->"
                             + axis + r":\[F")
        listener = (SMALI / "auf$b.smali").read_text(encoding="utf-8")
        self.assertRegex(listener, r":pswitch_0[\s\S]*?Ldef/auf;->a\(Ldef/auf;Z\)Z")
        self.assertRegex(listener, r"const/4 v0, 0x0\s+invoke-static \{p1, v0\}, Ldef/auf;->a\(Ldef/auf;Z\)Z")
        fields = re.findall(r"private static ((?:float|long) bP\w+(?: = [\w.-]+)?;)", donor)
        fields += re.findall(r"private ((?:float\[\] bP[IJO]|boolean bPK)[^;]*;)", donor)
        self.assertEqual(len(fields), 15)
        callbacks = [method(donor, sig) for sig in ("private float aS(", "public void k(", "public void update(",
                     "public float Yx(", "public float Yv(", "public void Yw(")]
        # Scope the original static filter to each independently started test trace;
        # only the external display, clock and Android sensor peers are replaced.
        callbacks[2] = callbacks[2].replace("bvl.aMp()", "now")
        on_sensor = method(donor, "public void onSensorChanged(").replace("auf.this.", "L3.this.")
        on_sensor = on_sensor.replace("auf.cx(L3.this.bPL)", "rotation")
        self.assertNotIn("auf.", on_sensor)
        detector = (SOURCE / "ClassicShake.java").read_text(encoding="utf-8").split("\n", 1)[1]
        program = TEMPLATE.read_text(encoding="utf-8").replace("// L3_FIELDS", "\n".join(fields))
        program = program.replace("// L3_MATH", "\n".join(callbacks))
        program = program.replace("// L3_RAW_LISTENER", on_sensor)
        input_source = (SOURCE / "ClassicShakeInput.java").read_text(encoding="utf-8")
        input_source = "\n".join(line for line in input_source.splitlines()
                                 if not line.startswith(("package ", "import ")))
        program = program.replace("// CURRENT_INPUT", input_source.replace(
            "final class ClassicShakeInput", "static final class ClassicShakeInput", 1))
        program = "import java.util.List;\nimport java.util.function.*;\n" + program
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "ClassicShakeCadenceProbe.java"
            source.write_text(program + "\n" + detector, encoding="utf-8")
            run = subprocess.run(["java", str(source)], capture_output=True, text=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stdout + run.stderr)
            for mode in ("normal-tilt", "shake", "accelerometer-first", "repeated-magnetic"):
                self.assertIn("RAW_SHAKE_CADENCE " + mode + " matched", run.stdout)
            print(run.stdout.strip())
