"""Exercise the actual Planner migration and exact-generation signal queries using SQLite."""
import re
import sqlite3
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/planner/AlarmToneGrants.java"


def sql_constants():
    constants = {}
    for key, expression in re.findall(r"static final String ([A-Z_]+)\s*=\s*(.*?);",
                                      SOURCE.read_text(), re.S):
        parts = re.findall(r'"([^"]*)"|([A-Z_]+)', expression)
        constants[key] = "".join(constants[name] if name else literal for literal, name in parts)
    return constants


class AlarmToneStorageTest(unittest.TestCase):
    def test_upgrade_keeps_private_data_and_alert_generation(self):
        sql = sql_constants()
        with sqlite3.connect(":memory:") as db:
            db.execute("CREATE TABLE entries(id INTEGER PRIMARY KEY, version INTEGER, "
                       "kind TEXT, body TEXT, alert_open INTEGER)")
            db.executemany("INSERT INTO entries VALUES(?,?,?,?,?)",
                           [(1, 12, "ALARM", "existing", 1), (2, 7, "NOTE", "unchanged", 0)])
            for key in ("ADD_MODE", "ADD_SOURCE", "CREATE_GRANTS", "ADD_VIBRATION"):
                db.execute(sql[key])
            self.assertEqual(db.execute(sql["READ_EDIT"], (1, 12)).fetchone(), (-1, None, 0))
            self.assertIsNone(db.execute(sql["READ_ALERT"], (1, 11)).fetchone())
            self.assertIsNone(db.execute(sql["READ_EDIT"], (2, 7)).fetchone())
            source = "content://media.documents/document/audio%3A7"
            db.execute("UPDATE entries SET alert_mode=2,alert_source=?,alert_vibrate=1 WHERE id=1 AND version=12", (source,))
            self.assertEqual(db.execute(sql["READ_ALERT"], (1, 12)).fetchone(), (2, source, 1))
            db.execute("UPDATE entries SET version=13,alert_open=0 WHERE id=1 AND version=12")
            self.assertIsNone(db.execute(sql["READ_ALERT"], (1, 12)).fetchone())
            self.assertIsNone(db.execute(sql["READ_ALERT"], (1, 13)).fetchone())
            self.assertEqual(db.execute(sql["READ_EDIT"], (1, 13)).fetchone(), (2, source, 1))
            self.assertEqual(db.execute("SELECT version,body FROM entries WHERE id=2").fetchone(), (7, "unchanged"))

    def test_v8_custom_sound_is_not_opted_into_vibration(self):
        sql = sql_constants()
        with sqlite3.connect(":memory:") as db:
            db.execute("CREATE TABLE entries(id INTEGER PRIMARY KEY,version INTEGER,kind TEXT,alert_open INTEGER)")
            for key in ("ADD_MODE", "ADD_SOURCE", "CREATE_GRANTS"):
                db.execute(sql[key])
            source = "content://media.documents/document/audio%3A7"
            db.execute("INSERT INTO entries VALUES(1,3,'EVENT',1,2,?)", (source,))
            db.execute("INSERT INTO alarm_tone_grants VALUES(?)", (source,))
            db.execute(sql["ADD_VIBRATION"])
            self.assertEqual(db.execute(sql["READ_ALERT"], (1, 3)).fetchone(), (2, source, 0))
            self.assertIsNotNone(db.execute(sql["READ_GRANT"], (source,)).fetchone())

    def test_grant_cleanup_distinguishes_shared_and_orphaned_sources(self):
        sql = sql_constants()
        with sqlite3.connect(":memory:") as db:
            db.execute("CREATE TABLE entries(id INTEGER PRIMARY KEY, alert_source TEXT)")
            db.execute(sql["CREATE_GRANTS"])
            shared, orphan = "content://media.documents/document/shared", "content://media.documents/document/orphan"
            db.executemany("INSERT INTO alarm_tone_grants(source) VALUES(?)", [(shared,), (orphan,)])
            db.executemany("INSERT INTO entries(alert_source) VALUES(?)", [(shared,), (shared,)])
            self.assertEqual(db.execute(sql["REFERENCES"], (shared,)).fetchone(), (1,))
            self.assertIsNone(db.execute(sql["REFERENCES"], (orphan,)).fetchone())
            db.execute("DELETE FROM entries WHERE id=1")
            self.assertEqual(db.execute(sql["REFERENCES"], (shared,)).fetchone(), (1,))
            db.execute("DELETE FROM entries WHERE id=2")
            self.assertIsNone(db.execute(sql["REFERENCES"], (shared,)).fetchone())
            self.assertIsNone(db.execute(sql["READ_GRANT"], ("content://unowned/document/source",)).fetchone())
