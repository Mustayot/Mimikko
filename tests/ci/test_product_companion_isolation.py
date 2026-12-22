"""Ordinary Home must not attach a synthetic character while the original is unavailable."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
HOME = ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java"


def method(text, name):
    return re.search(r"(?ms)^    private (?:void|boolean) " + name + r"\([^\n]*\) \{.*?^    }", text)[0]


class ProductCompanionIsolation(unittest.TestCase):
    def test_build_profile_and_visible_fixture_entries(self):
        config = (ROOT / "app/build.gradle").read_text()
        self.assertIn("requested['companionFixture'] == 'true'", config)
        self.assertIn("release { buildConfigField 'boolean', 'COMPANION_FIXTURE', 'false' }", config)
        self.assertIn("debug { buildConfigField 'boolean', 'COMPANION_FIXTURE', companionFixture.toString()", config)
        setup = (HOME.parents[1] / "SetupActivity.java").read_text()
        self.assertRegex(setup, r"if \(BuildConfig\.COMPANION_FIXTURE\) \{\s*Button preview = findViewById\(R\.id\.fixture_open\)")
        cards = (HOME.parents[1] / "assistant/ServiceCards.java").read_text()
        self.assertIn("boolean development = BuildConfig.COMPANION_FIXTURE;", cards)
        self.assertLess(cards.index("if (!development)"), cards.index("deck = new CardDeck"))
        self.assertIn("-PcompanionFixture=true", (ROOT / "tests/parity/companion-fixture.sh").read_text())

    def test_real_binding_and_original_preparation(self):
        src = HOME.read_text()
        harness = """
class BuildConfig { static boolean DEBUG = true, COMPANION_FIXTURE; }
class HomeFigure {
    HomeFigure(Object context,Object home){} void setTouchEnabled(boolean touch){}
    void dispose(){} void setVisibility(int v){}
}
class PolicyProbe {
    boolean disposed, resumed=true, active=true;
    Object classic, bound;
    HomeFigure figure;
    int attached, removed;
    static int INVISIBLE=1;
    static final String OMIT="omit";
    static class Panel {void render(){}}
    static class Settings { boolean stale=true; boolean getBoolean(String k,boolean d){return stale;} }
    static class LayoutParams {static int MATCH_PARENT=1;}
    Panel panel=new Panel(); Settings settings=new Settings();
    boolean isAttachedToWindow(){return true;} Object getContext(){return this;}
    boolean touchCharacter(){return true;} void stop(){} void refreshFigureVoice(){}
    void addView(HomeFigure v,int w,int h){attached++;} void removeView(HomeFigure v){removed++;}
    METHODS
    static void require(boolean ok,String msg){if (!ok) throw new AssertionError(msg);}
    public static void main(String[] args){
        PolicyProbe p=new PolicyProbe();
        p.bindFigure(true);
        require(p.figure==null && p.attached==0,"unavailable original must not become a Finch");
        require(p.originalHomeOwner(),"stale fixture omit must not disable original in ordinary Home");
        BuildConfig.COMPANION_FIXTURE=true;
        require(!p.originalHomeOwner(),"diagnostic omission still blocks its test profile");
        p.settings.stale=false;
        p.bindFigure(true); p.bindFigure(true);
        require(p.figure!=null && p.attached==1 && p.originalHomeOwner(),"diagnostic Home attaches once");
        p.bindFigure(false);
        require(p.figure==null && p.removed==1,"diagnostic omission removes its view");
        p.bindFigure(true); require(p.attached==2,"diagnostic control can restore its view");
    }
}
""".replace("METHODS", method(src,"bindFigure") + "\n" + method(src,"originalHomeOwner"))
        with tempfile.TemporaryDirectory() as wd:
            path = Path(wd) / "PolicyProbe.java"
            path.write_text(harness)
            subprocess.run(["java","-m","jdk.compiler/com.sun.tools.javac.Main","-d",wd,str(path)],check=True)
            subprocess.run(["java","-cp",wd,"PolicyProbe"],check=True)
