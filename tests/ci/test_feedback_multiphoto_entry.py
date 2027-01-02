"""Exercise the Add cell's actual M207 picker entry against recording Android doubles."""
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ACTIVITY = ROOT / "app/src/main/java/com/android/launcher3/FeedbackDraftActivity.java"

JAVA = """import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;
class FeedbackMultiphotoEntryProbe {
    static class Uri {}
    static class Intent {
        static final String ACTION_OPEN_DOCUMENT="document", CATEGORY_OPENABLE="openable";
        static final String EXTRA_LOCAL_ONLY="local", EXTRA_ALLOW_MULTIPLE="multiple";
        final String action;
        static final String EXTRA_MIME_TYPES="mimes";
        String type; String[] mimes;
        final Map<String,Boolean> flags=new HashMap<>();
        Intent(String action) { this.action=action; }
        Intent setType(String type) { this.type=type; return this; }
        Intent addCategory(String category) { return this; }
        Intent putExtra(String key,String[] values) { if (EXTRA_MIME_TYPES.equals(key)) mimes=values; return this; }
        Intent putExtra(String key,boolean value) { flags.put(key,value); return this; }
    }
    static class ActivityNotFoundException extends RuntimeException {}
    static class R { static class string { static int feedback_pick_unavailable; } }
    static final int PHOTO_LIMIT=5, FIRST_PICK=0x6200, LAST_PICK=0x7fff;
    static final AtomicInteger NEXT_PICK=new AtomicInteger(FIRST_PICK);
    final Map<Uri,Object> photos=new LinkedHashMap<>();
    static class FeedbackAlbumVisit {int capacity;FeedbackAlbumVisit(int n){capacity=n;}int remaining(){return capacity;}}
    FeedbackAlbumVisit albumVisit=new FeedbackAlbumVisit(5), pickVisit;
    Intent started;
    int requests, lastCode;
    boolean visible=true;
    int pickRequest, pickCapacity;
    Object read, pendingPhotos;
    static class CaptureStub { boolean active; boolean pending() { return active; } }
    final CaptureStub capture=new CaptureStub();
    boolean canShow() { return visible; }
    void message(int message) {}
    void displayPhotos() {}
    void startActivityForResult(Intent intent,int code) { requests++; started=intent; lastCode=code; }

    $PICK

    static void check(boolean ok,String failure) { if (!ok) throw new AssertionError(failure); }

    public static void main(String[] args) {
        FeedbackMultiphotoEntryProbe first=new FeedbackMultiphotoEntryProbe();
        first.pick();
        check(first.started!=null && "document".equals(first.started.action)
                && "*/*".equals(first.started.type) && Arrays.equals(first.started.mimes, new String[]{"image/*","video/*"}) && Boolean.TRUE.equals(first.started.flags.get("local")),
                "the footer lost the private mixed-document path");
        check(Boolean.TRUE.equals(first.started.flags.get("multiple")),
                "M207 Add still opens a one-image picker when five slots are free");
        first.pick();
        check(first.requests==1 && first.pickCapacity==5 && first.pickVisit==first.albumVisit, "open request or its budget changed");
        FeedbackMultiphotoEntryProbe blocked=new FeedbackMultiphotoEntryProbe();
        blocked.capture.active=true;
        blocked.pick();
        check(blocked.requests==0,"capturing visit allowed concurrent document picker");
        FeedbackMultiphotoEntryProbe last=new FeedbackMultiphotoEntryProbe();
        for(int i=0;i<4;i++) last.photos.put(new Uri(),new Object());
        last.albumVisit=new FeedbackAlbumVisit(1);
        last.pick();
        check(last.requests==1 && last.pickCapacity == 1 && last.lastCode != first.lastCode
                && !Boolean.TRUE.equals(last.started.flags.get("multiple")), "last slot not owned single");
        FeedbackMultiphotoEntryProbe full=new FeedbackMultiphotoEntryProbe();
        for(int i=0;i<5;i++) full.photos.put(new Uri(),new Object());
        full.albumVisit=new FeedbackAlbumVisit(0);
        full.pick();
        check(full.requests==0,"opened picker with no slots");
    }
}
"""


class FeedbackMultiphotoEntryTest(unittest.TestCase):
    def test_footer_can_open_a_bounded_still_batch(self):
        source = ACTIVITY.read_text(encoding="utf-8")
        start = source.index("    private void pick() {")
        end = source.index("\n    }", start) + 6
        with tempfile.TemporaryDirectory() as tmp:
            entry = Path(tmp) / "FeedbackMultiphotoEntryProbe.java"
            entry.write_text(JAVA.replace("$PICK", source[start:end]), encoding="utf-8")
            subprocess.run(["java", entry], check=True)
