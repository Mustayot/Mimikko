"""Check the actual ordinary memo alignment projection without a device or stored notes."""
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
JAVA = ROOT / "app/src/main/java/org/mimikko/launcher/planner"

PROBE = """package org.mimikko.launcher.planner;
import java.text.Bidi;
import java.util.ArrayList;
import java.util.List;

class Layout {
    static final int DIR_RIGHT_TO_LEFT = -1;
    enum Alignment { ALIGN_NORMAL, ALIGN_CENTER, ALIGN_OPPOSITE }
}
class TextPaint {}
class TextDirectionHeuristics { static final Object FIRSTSTRONG_LTR = new Object(); }
class StaticLayout extends Layout {
    static boolean migrated;
    private final String source;
    private StaticLayout(String source) { this.source=source; }
    static final class Builder {
        private final String source;
        private Builder(String source) { this.source=source; }
        static Builder obtain(Editable input,int start,int end,TextPaint paint,int width) {
            if (start!=0 || end!=input.content.length() || width<=0) throw new AssertionError("probe range");
            return new Builder(input.content);
        }
        Builder setTextDirection(Object heuristic) {
            if (heuristic!=TextDirectionHeuristics.FIRSTSTRONG_LTR) throw new AssertionError("probe direction");
            return this;
        }
        StaticLayout build() { return new StaticLayout(source); }
    }
    int getLineForOffset(int start) {
        if (start!=0 && source.charAt(start-1)!='\\n') throw new AssertionError("paragraph offset");
        return start;
    }
    int getParagraphDirection(int offset) {
        int newline=source.indexOf('\\n',offset);
        String para=source.substring(offset,newline<0 ? source.length() : newline);
        // Model only the fixture-relevant output of AOSP's two measured paths.
        // API 34 legacy AndroidBidi retains these separators; the migrated path
        // in API 35 sources (flag-dependent) and API 36 treats them as embedded.
        if (migrated) para=para.replace('\\r','\\ufffc').replace('\\u2029','\\ufffc');
        return new Bidi(para,Bidi.DIRECTION_DEFAULT_LEFT_TO_RIGHT).baseIsLeftToRight() ? 1 : -1;
    }
}
class AlignmentSpan {
    static final class Standard {
        final Layout.Alignment alignment;
        Standard(Layout.Alignment alignment) { this.alignment=alignment; }
    }
}
class ForegroundColorSpan { ForegroundColorSpan(int color) {} }
class RelativeSizeSpan { RelativeSizeSpan(float scale) {} }
class Editable {
    String content;
    int length() { return content.length(); }
    final List<Slot> styles = new ArrayList<>();
    static final class Slot {
        final Object style;
        final int start, end;
        Slot(Object style,int start,int end) { this.style=style; this.start=start; this.end=end; }
    }
    void removeSpan(Object style) { styles.removeIf(s -> s.style==style); }
    void setSpan(Object style,int start,int end,int flags) { styles.add(new Slot(style,start,end)); }
}

final class NoteParagraphProbe {
    private static final int FLAGS = 33;
    private final List<Object> drawn = new ArrayList<>();
    private final Editable field = new Editable();
    private NoteDocument draft;
    private Runnable selectionChanged;
    Editable getText() { return field; }
    TextPaint getPaint() { return new TextPaint(); }
    $DRAW

    private boolean oppositeOrCenter(int start, int end, Layout.Alignment alignment) {
        for (Editable.Slot slot:field.styles) {
            if (slot.start==start && slot.end==end && slot.style instanceof AlignmentSpan.Standard) {
                return ((AlignmentSpan.Standard)slot.style).alignment==alignment;
            }
        }
        return alignment==Layout.Alignment.ALIGN_NORMAL;
    }

    private void bind(NoteDocument value) { draft=value; field.content=value.text; drawStyles(); }
    private static void check(boolean ok,String why) { if (!ok) throw new AssertionError(why); }
    private void verifyPaste(String label, char separator, boolean migrated) {
        StaticLayout.migrated=migrated;
        NoteDocument empty=NoteDocument.plain("先\\n");
        String pasted="123"+separator+"שלום";
        NoteDocument inserted=empty.replace(2,2,pasted,4,0);
        bind(inserted);
        int end=inserted.text.length();
        check(oppositeOrCenter(2,end,migrated ? Layout.Alignment.ALIGN_OPPOSITE
                        : Layout.Alignment.ALIGN_NORMAL),
                "physical left after "+label+" paste (migrated="+migrated+")");
        NoteDocument centered=inserted.cycle(2,2);
        bind(centered);
        check(oppositeOrCenter(2,end,Layout.Alignment.ALIGN_CENTER),"center after "+label);
        String encoded=centered.cycle(2,2).encode();
        bind(NoteDocument.decode(encoded));
        check(oppositeOrCenter(2,end,migrated ? Layout.Alignment.ALIGN_NORMAL
                        : Layout.Alignment.ALIGN_OPPOSITE),
                "physical right after reloading "+label+" paste (migrated="+migrated+")");
        check(oppositeOrCenter(0,2,Layout.Alignment.ALIGN_NORMAL)
                        && draft.text.equals("先\\n"+pasted) && field.content.equals(draft.text)
                        && draft.encode().equals(encoded),
                "neighbor or literal stored and displayed paste changed for "+label);
    }

    public static void main(String[] args) {
        if (args.length!=0) {
            new NoteParagraphProbe().verifyPaste(args[0], args[0].equals("CR") ? '\\r' : '\\u2029',
                    Boolean.parseBoolean(args[1]));
            return;
        }
        NoteParagraphProbe probe=new NoteParagraphProbe();
        String first="123 שלום";
        String text=first+"\\nnext العربية\\n1234";
        int second=first.length()+1;
        int last=text.lastIndexOf('\\n')+1;
        NoteDocument source=NoteDocument.plain(text).color(0,2,7).size(2,3,5);
        probe.bind(source);
        check(probe.oppositeOrCenter(0,second,Layout.Alignment.ALIGN_OPPOSITE),
                "physical left aligned the mixed RTL paragraph right");
        check(probe.oppositeOrCenter(second,last,Layout.Alignment.ALIGN_NORMAL)
                && probe.oppositeOrCenter(last,text.length(),Layout.Alignment.ALIGN_NORMAL),
                "LTR and neutral left changed");
        NoteDocument centered=source.cycle(0,last);
        probe.bind(centered);
        check(probe.oppositeOrCenter(0,second,Layout.Alignment.ALIGN_CENTER)
                && probe.oppositeOrCenter(second,last,Layout.Alignment.ALIGN_CENTER),
                "center must line up both paragraph directions");
        NoteDocument right=centered.cycle(0,last);
        String encoded=right.encode();
        probe.bind(NoteDocument.decode(encoded));
        check(probe.oppositeOrCenter(0,second,Layout.Alignment.ALIGN_NORMAL)
                && probe.oppositeOrCenter(second,last,Layout.Alignment.ALIGN_OPPOSITE)
                && probe.oppositeOrCenter(last,text.length(),Layout.Alignment.ALIGN_NORMAL),
                "physical right after reload differs from committed settings");
        check(probe.draft.encode().equals(encoded) && right.colorIndexAt(0)==7 && right.sizeAt(2)==5,
                "rendering altered text, colors, size or storage format");
        NoteDocument repl=right.replace(0,first.length(),"latin",4,0);
        probe.bind(repl);
        check(probe.oppositeOrCenter(0,6,Layout.Alignment.ALIGN_OPPOSITE),"new paragraph direction not redrawn");
        NoteDocument blank=NoteDocument.plain("note\\n").cycle(5,5);
        probe.bind(blank);
        check(probe.field.styles.isEmpty() && blank.alignAt(5)==NoteDocument.CENTER,
                "trailing empty paragraph should retain format without a placeholder");
        probe.bind(blank.replace(5,5,"שלום",4,0));
        check(probe.oppositeOrCenter(5,9,Layout.Alignment.ALIGN_CENTER),"new text lost trailing paragraph style");
    }
}
"""


class NoteParagraphAlignmentTest(unittest.TestCase):
    def run_probe(self, *fixtures):
        source = (JAVA / "NoteField.java").read_text()
        draw = source[source.index("    private void drawStyles()"):source.rindex("}")]
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "NoteParagraphProbe.java"
            probe.write_text(PROBE.replace("$DRAW", draw))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            JAVA / "NoteDocument.java", probe], check=True)
            for args in fixtures:
                with self.subTest(args=args):
                    subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.NoteParagraphProbe",
                                    *args], check=True)

    def test_actual_memo_draw_styles_use_physical_alignment_after_edits_and_reopen(self):
        self.run_probe(())

    def test_pasted_non_lf_separators_follow_the_platform_direction_without_rewriting_text(self):
        self.run_probe(("CR", "true"), ("PS", "true"), ("CR", "false"), ("PS", "false"))

    def test_shared_native_editor_uses_one_start_direction(self):
        field = (JAVA / "NoteField.java").read_text()
        editor = (JAVA / "NoteEditor.java").read_text()
        self.assertIn("setTextAlignment(TEXT_ALIGNMENT_TEXT_START)", field)
        self.assertIn("setTextDirection(TEXT_DIRECTION_FIRST_STRONG_LTR)", field)
        self.assertIn("field = new NoteField(activity, saved);", editor)
        self.assertIn("field.document()", editor)
        actions = (JAVA / "NotebookActions.java").read_text()
        self.assertIn("new NoteEditor(activity, planner, item, folder, visit)", actions)
        for owner in ("NotebookPane", "PlannerActivity"):
            source = (JAVA / (owner + ".java")).read_text()
            self.assertIn("new NotebookActions(", source)
            self.assertIn("new NotebookView(actions,", source)
