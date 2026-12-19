"""Run the maintained M163 chooser/confirmation regression against synthetic owners."""
from pathlib import Path
import subprocess
import sys

root = Path(__file__).resolve().parents[2]
subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", "tests/ci",
                "-p", "test_desktop_grid_prompt.py"], check=True, cwd=root)
