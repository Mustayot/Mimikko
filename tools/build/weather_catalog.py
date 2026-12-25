"""Project the pinned CityPicker 1.1 city table, never its SQLite container or SDK."""
from contextlib import closing
from hashlib import sha256
from pathlib import Path
import shutil
import sqlite3
from tempfile import TemporaryDirectory

INPUT = Path("archived/decoded/assets/china_cities.db")
INPUT_HASH = "4300e196d13a6e13805ab11e67eb484e4d95362f2ab153491e0f57eda45c358d"
OUTPUT = "weather-cities.tsv"
OUTPUT_HASH = "664874c1e8884a0a3f7ddbe42993bc56eb983bdd9eaa9b4f5cbd7d4fbde2593e"


def project(root, dest):
    source = root / INPUT
    # Minimal local checkouts retain the explicit nine-city fallback. Stage is fresh.
    if not source.exists():
        return False
    if source.resolve() != source or source.stat().st_size != 13312:
        raise ValueError("Unexpected city database input")
    with source.open("rb") as stream:
        raw = stream.read(13313)
    if len(raw) != 13312 or sha256(raw).hexdigest() != INPUT_HASH:
        raise ValueError("Unqualified city database")
    # Open the verified bytes, not a second read of a mutable worktree file.
    with TemporaryDirectory() as work:
        snapshot = Path(work) / "cities.db"
        snapshot.write_bytes(raw)
        with closing(sqlite3.connect(snapshot.as_uri() + "?mode=ro&immutable=1", uri=True)) as conn:
            rows = conn.execute("SELECT name, pinyin FROM city ORDER BY id").fetchall()
    payload = "".join(f"{name}\t{pinyin}\n" for name, pinyin in rows).encode("utf-8")
    if len(rows) != 374 or sha256(payload).hexdigest() != OUTPUT_HASH:
        raise ValueError("Unexpected projected city index")
    dest.mkdir()
    (dest / OUTPUT).write_bytes(payload)
    shutil.copyfile(root / "app/third-party/CityPicker-NOTICE", dest / "CityPicker-NOTICE")
    return True
